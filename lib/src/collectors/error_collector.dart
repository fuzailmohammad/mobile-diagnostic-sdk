import 'dart:ui' show ErrorCallback;

import 'package:flutter/foundation.dart';

import '../core/diagnostic_constants.dart';
import '../core/diagnostic_logger.dart';
import '../models/error_log_model.dart';
import '../security/data_redactor.dart';
import '../utils/diagnostic_id_generator.dart';
import '../utils/timestamp_utils.dart';

/// Callback invoked whenever a sanitized [ErrorLogModel] is captured.
typedef ErrorCapturedCallback = void Function(ErrorLogModel errorLog);

/// Hooks into [FlutterError.onError] and [PlatformDispatcher.instance.onError]
/// while strictly preserving and restoring any pre-existing host handlers.
class ErrorCollector {
  /// Creates an [ErrorCollector].
  ErrorCollector({
    required ErrorCapturedCallback onErrorCaptured,
    DataRedactor? redactor,
    DiagnosticIdGenerator? idGenerator,
    DiagnosticLogger? logger,
    String? Function()? sessionIdProvider,
    String? Function()? routeProvider,
    int maxStackTraceLength = DiagnosticConstants.defaultMaxStackTraceLength,
  }) : _onErrorCaptured = onErrorCaptured,
       _redactor = redactor ?? DataRedactor(),
       _idGenerator = idGenerator ?? DiagnosticIdGenerator(),
       _logger = logger ?? DiagnosticLogger(),
       _sessionIdProvider = sessionIdProvider,
       _routeProvider = routeProvider,
       _maxStackTraceLength = maxStackTraceLength;

  final ErrorCapturedCallback _onErrorCaptured;
  DataRedactor _redactor;
  final DiagnosticIdGenerator _idGenerator;
  final DiagnosticLogger _logger;
  String? Function()? _sessionIdProvider;
  String? Function()? _routeProvider;
  int _maxStackTraceLength;

  FlutterExceptionHandler? _previousFlutterOnError;
  ErrorCallback? _previousPlatformOnError;
  FlutterExceptionHandler? _installedFlutterHandler;
  ErrorCallback? _installedPlatformHandler;
  bool _isAttached = false;

  String? _lastSignature;
  DateTime? _lastSignatureTime;

  /// Whether error hooks are currently attached.
  bool get isAttached => _isAttached;

  /// Updates runtime configuration values.
  void updateConfig({
    DataRedactor? redactor,
    int? maxStackTraceLength,
    String? Function()? sessionIdProvider,
    String? Function()? routeProvider,
  }) {
    if (redactor != null) _redactor = redactor;
    if (maxStackTraceLength != null) {
      _maxStackTraceLength = maxStackTraceLength;
    }
    if (sessionIdProvider != null) _sessionIdProvider = sessionIdProvider;
    if (routeProvider != null) _routeProvider = routeProvider;
  }

  /// Installs global Flutter and PlatformDispatcher error handlers,
  /// chaining to any previously registered handlers.
  void start() {
    if (_isAttached) {
      return;
    }
    _previousFlutterOnError = FlutterError.onError;
    _previousPlatformOnError = PlatformDispatcher.instance.onError;

    _installedFlutterHandler = _handleFlutterError;
    _installedPlatformHandler = _handlePlatformError;
    FlutterError.onError = _installedFlutterHandler;
    PlatformDispatcher.instance.onError = _installedPlatformHandler;
    _isAttached = true;
  }

  /// Restores the original [FlutterError.onError] and
  /// [PlatformDispatcher.instance.onError] handlers.
  void stop() {
    if (!_isAttached) {
      return;
    }
    if (FlutterError.onError == _installedFlutterHandler) {
      FlutterError.onError = _previousFlutterOnError;
    }
    if (PlatformDispatcher.instance.onError == _installedPlatformHandler) {
      PlatformDispatcher.instance.onError = _previousPlatformOnError;
    }
    _previousFlutterOnError = null;
    _previousPlatformOnError = null;
    _installedFlutterHandler = null;
    _installedPlatformHandler = null;
    _isAttached = false;
  }

  /// Manually records a sanitized error reported by the host application or SDK.
  ErrorLogModel? recordError({
    required Object error,
    StackTrace? stackTrace,
    DiagnosticErrorSourceType sourceType =
        DiagnosticErrorSourceType.applicationManual,
    String? source,
    bool isFatal = false,
    Map<String, dynamic> metadata = const <String, dynamic>{},
  }) {
    try {
      final errorType = error.runtimeType.toString();
      final message = _redactor.redactText(error.toString());
      final sanitizedStack = _redactor.sanitizeStackTrace(
        stackTrace,
        maxLength: _maxStackTraceLength,
      );
      final now = TimestampUtils.nowUtc();

      final signature = '$errorType|$message';
      if (_lastSignature == signature &&
          _lastSignatureTime != null &&
          now.difference(_lastSignatureTime!).abs() <
              const Duration(seconds: 1)) {
        return null;
      }
      _lastSignature = signature;
      _lastSignatureTime = now;

      final model = ErrorLogModel(
        errorId: _idGenerator.generatePrefixedId('err'),
        sessionId: _sessionIdProvider?.call() ?? 'unknown_session',
        timestamp: now,
        sourceType: sourceType,
        errorType: errorType,
        message: message,
        stackTrace: sanitizedStack,
        source: source,
        route: _routeProvider?.call(),
        isFatal: isFatal,
        metadata: metadata.isEmpty
            ? const <String, dynamic>{}
            : _redactor.redactMap(metadata),
      );
      _onErrorCaptured(model);
      return model;
    } catch (internalErr) {
      _logger.warning(
        'ErrorCollector',
        'Failed to capture error record.',
        error: internalErr,
      );
      return null;
    }
  }

  void _handleFlutterError(FlutterErrorDetails details) {
    recordError(
      error: details.exception,
      stackTrace: details.stack,
      sourceType: DiagnosticErrorSourceType.flutterFramework,
      source: details.library,
      isFatal: false,
      metadata: <String, dynamic>{
        if (details.context != null) 'context': details.context.toString(),
        'silent': details.silent,
      },
    );

    final previous = _previousFlutterOnError;
    if (previous != null) {
      previous(details);
    } else {
      FlutterError.presentError(details);
    }
  }

  bool _handlePlatformError(Object error, StackTrace stack) {
    recordError(
      error: error,
      stackTrace: stack,
      sourceType: DiagnosticErrorSourceType.platformDispatcher,
      isFatal: true,
    );

    final previous = _previousPlatformOnError;
    if (previous != null) {
      return previous(error, stack);
    }
    return false;
  }
}
