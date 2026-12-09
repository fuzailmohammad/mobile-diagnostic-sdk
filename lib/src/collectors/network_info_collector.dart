import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';

import '../core/diagnostic_constants.dart';
import '../core/diagnostic_logger.dart';
import '../models/network_info_model.dart';
import '../utils/diagnostic_id_generator.dart';
import '../utils/timestamp_utils.dart';

/// Asynchronous internet reachability probe returning `(reachable, latencyMs)`.
typedef InternetReachabilityProbe = Future<(bool, int?)> Function();

/// Callback invoked whenever a network transition or snapshot is recorded.
typedef NetworkStateCallback = void Function(NetworkInfoModel info);

/// Monitors connectivity transitions and distinguishes transport availability
/// from actual internet reachability without collecting SSID, BSSID, MAC, or IP.
class NetworkInfoCollector {
  /// Creates a [NetworkInfoCollector].
  NetworkInfoCollector({
    Connectivity? connectivity,
    DiagnosticIdGenerator? idGenerator,
    DiagnosticLogger? logger,
    InternetReachabilityProbe? reachabilityProbe,
    String reachabilityProbeHost = 'dns.google',
    bool enableReachabilityProbe = true,
  }) : _connectivity = connectivity ?? Connectivity(),
       _idGenerator = idGenerator ?? DiagnosticIdGenerator(),
       _logger = logger ?? DiagnosticLogger(),
       _reachabilityProbe = reachabilityProbe,
       _reachabilityProbeHost = reachabilityProbeHost,
       _enableReachabilityProbe = enableReachabilityProbe;

  final Connectivity _connectivity;
  final DiagnosticIdGenerator _idGenerator;
  final DiagnosticLogger _logger;
  final InternetReachabilityProbe? _reachabilityProbe;
  String _reachabilityProbeHost;
  bool _enableReachabilityProbe;

  final StreamController<NetworkInfoModel> _controller =
      StreamController<NetworkInfoModel>.broadcast();

  StreamSubscription<List<ConnectivityResult>>? _subscription;
  NetworkInfoModel? _latest;
  bool _isRunning = false;
  String? _currentSessionId;

  /// Stream of network state changes.
  Stream<NetworkInfoModel> get onNetworkChanged => _controller.stream;

  /// Latest observed network snapshot, if available.
  NetworkInfoModel? get latest => _latest;

  /// Whether network monitoring is currently running.
  bool get isRunning => _isRunning;

  /// Updates the active session ID tagged on emitted network logs.
  void updateSessionId(String sessionId) {
    _currentSessionId = sessionId;
  }

  /// Updates reachability probe configuration at runtime.
  void updateProbeSettings({
    String? reachabilityProbeHost,
    bool? enableReachabilityProbe,
  }) {
    if (reachabilityProbeHost != null) {
      _reachabilityProbeHost = reachabilityProbeHost;
    }
    if (enableReachabilityProbe != null) {
      _enableReachabilityProbe = enableReachabilityProbe;
    }
  }

  /// Starts observing connectivity changes and captures an initial snapshot.
  Future<NetworkInfoModel> start({required String sessionId}) async {
    _currentSessionId = sessionId;
    if (!_isRunning) {
      _isRunning = true;
      try {
        _subscription = _connectivity.onConnectivityChanged.listen(
          (results) {
            unawaited(_handleResults(results));
          },
          onError: (Object error, StackTrace stackTrace) {
            _logger.warning(
              'NetworkInfoCollector',
              'Connectivity stream error.',
              error: error,
            );
          },
        );
      } on MissingPluginException {
        // Test environment without connectivity_plus platform channel.
      }
    }
    return captureSnapshot(sessionId: sessionId);
  }

  /// Captures a fresh connectivity and reachability snapshot immediately.
  Future<NetworkInfoModel> captureSnapshot({String? sessionId}) async {
    final activeSessionId = sessionId ?? _currentSessionId ?? 'unknown_session';
    List<ConnectivityResult> results;
    try {
      results = await _connectivity.checkConnectivity();
    } on MissingPluginException {
      results = const <ConnectivityResult>[ConnectivityResult.none];
    } catch (error) {
      _logger.warning(
        'NetworkInfoCollector',
        'checkConnectivity failed.',
        error: error,
      );
      results = const <ConnectivityResult>[ConnectivityResult.none];
    }
    return _buildAndRecordSnapshot(
      results,
      sessionId: activeSessionId,
      emitOnStream: _latest == null,
    );
  }

  Future<void> _handleResults(List<ConnectivityResult> results) async {
    if (!_isRunning) {
      return;
    }
    await _buildAndRecordSnapshot(
      results,
      sessionId: _currentSessionId ?? 'unknown_session',
      emitOnStream: true,
    );
  }

  Future<NetworkInfoModel> _buildAndRecordSnapshot(
    List<ConnectivityResult> results, {
    required String sessionId,
    required bool emitOnStream,
  }) async {
    final transports = _mapResults(results);
    final isConnected = transports.any((t) => t != DiagnosticNetworkType.none);
    final primaryType = _selectPrimaryType(transports);

    var reachable = false;
    int? latencyMs;
    if (isConnected) {
      if (_enableReachabilityProbe) {
        final probeResult = await _runReachabilityProbe();
        reachable = probeResult.$1;
        latencyMs = probeResult.$2;
      } else {
        reachable = true;
      }
    }

    final previous = _latest;
    final eventType = _classifyTransition(
      previous: previous,
      isConnected: isConnected,
      primaryType: primaryType,
    );

    final model = NetworkInfoModel(
      logId: _idGenerator.generatePrefixedId('net'),
      sessionId: sessionId,
      timestamp: TimestampUtils.nowUtc(),
      eventType: eventType,
      connectionType: primaryType,
      isConnected: isConnected,
      hasInternetReachability: reachable,
      availableTransports: transports,
      reachabilityLatencyMs: latencyMs,
    );

    final stateChanged =
        previous == null ||
        previous.isConnected != model.isConnected ||
        previous.connectionType != model.connectionType ||
        previous.hasInternetReachability != model.hasInternetReachability;

    _latest = model;
    if ((emitOnStream || stateChanged) && !_controller.isClosed) {
      _controller.add(model);
    }
    return model;
  }

  Future<(bool, int?)> _runReachabilityProbe() async {
    if (_reachabilityProbe != null) {
      try {
        return await _reachabilityProbe();
      } catch (_) {
        return (false, null);
      }
    }

    final stopwatch = Stopwatch()..start();
    try {
      final socket = await Socket.connect(
        _reachabilityProbeHost,
        443,
        timeout: const Duration(seconds: 3),
      );
      await socket.close();
      stopwatch.stop();
      return (true, stopwatch.elapsedMilliseconds);
    } catch (_) {
      stopwatch.stop();
      return (false, null);
    }
  }

  String _classifyTransition({
    required NetworkInfoModel? previous,
    required bool isConnected,
    required DiagnosticNetworkType primaryType,
  }) {
    if (!isConnected) {
      return DiagnosticEventTypes.networkDisconnected;
    }
    if (previous == null || !previous.isConnected) {
      return DiagnosticEventTypes.networkConnected;
    }
    if (previous.connectionType != primaryType) {
      return DiagnosticEventTypes.networkTypeChanged;
    }
    return DiagnosticEventTypes.networkConnected;
  }

  List<DiagnosticNetworkType> _mapResults(List<ConnectivityResult> results) {
    if (results.isEmpty) {
      return const <DiagnosticNetworkType>[DiagnosticNetworkType.none];
    }
    final mapped = <DiagnosticNetworkType>[];
    for (final result in results) {
      final type = switch (result) {
        ConnectivityResult.wifi => DiagnosticNetworkType.wifi,
        ConnectivityResult.mobile => DiagnosticNetworkType.mobile,
        ConnectivityResult.ethernet => DiagnosticNetworkType.ethernet,
        ConnectivityResult.vpn => DiagnosticNetworkType.vpn,
        ConnectivityResult.bluetooth ||
        ConnectivityResult.satellite ||
        ConnectivityResult.other => DiagnosticNetworkType.other,
        ConnectivityResult.none => DiagnosticNetworkType.none,
      };
      if (!mapped.contains(type)) {
        mapped.add(type);
      }
    }
    return mapped.isEmpty
        ? const <DiagnosticNetworkType>[DiagnosticNetworkType.none]
        : mapped;
  }

  DiagnosticNetworkType _selectPrimaryType(
    List<DiagnosticNetworkType> transports,
  ) {
    if (transports.contains(DiagnosticNetworkType.ethernet)) {
      return DiagnosticNetworkType.ethernet;
    }
    if (transports.contains(DiagnosticNetworkType.wifi)) {
      return DiagnosticNetworkType.wifi;
    }
    if (transports.contains(DiagnosticNetworkType.mobile)) {
      return DiagnosticNetworkType.mobile;
    }
    if (transports.contains(DiagnosticNetworkType.vpn)) {
      return DiagnosticNetworkType.vpn;
    }
    if (transports.contains(DiagnosticNetworkType.other)) {
      return DiagnosticNetworkType.other;
    }
    return DiagnosticNetworkType.none;
  }

  /// Stops monitoring connectivity changes.
  Future<void> stop() async {
    _isRunning = false;
    await _subscription?.cancel();
    _subscription = null;
  }

  /// Releases streams and listeners.
  Future<void> dispose() async {
    await stop();
    if (!_controller.isClosed) {
      await _controller.close();
    }
  }
}
