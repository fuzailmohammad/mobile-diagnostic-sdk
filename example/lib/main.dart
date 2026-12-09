import 'dart:async';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';

import 'mock_diagnostic_server.dart';
import 'screens/configuration_tab.dart';
import 'screens/dashboard_tab.dart';
import 'screens/incident_detail_screen.dart';
import 'screens/incidents_tab.dart';

void main() {
  runApp(const DiagnosticExampleApp());
}

/// Complete example dashboard demonstrating all Mobile Diagnostic SDK features.
class DiagnosticExampleApp extends StatefulWidget {
  /// Creates a [DiagnosticExampleApp].
  const DiagnosticExampleApp({
    super.key,
    this.sdk,
    this.autoInitialize = true,
    this.enableMockServer = true,
  });

  /// Optional SDK instance override for widget tests.
  final MobileDiagnosticSdk? sdk;

  /// Whether to initialize the SDK automatically on mount.
  final bool autoInitialize;

  /// Whether to start the local loopback mock backend server.
  final bool enableMockServer;

  @override
  State<DiagnosticExampleApp> createState() => _DiagnosticExampleAppState();
}

class _DiagnosticExampleAppState extends State<DiagnosticExampleApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final MockDiagnosticServer _mockServer = MockDiagnosticServer();
  final Dio _appDio = Dio();

  late final MobileDiagnosticSdk _sdk;
  final List<NavigatorObserver> _observers = <NavigatorObserver>[];
  final List<StreamSubscription<dynamic>> _subs =
      <StreamSubscription<dynamic>>[];

  bool _isInitialized = false;
  bool _diagnosticsEnabled = true;
  bool _isRecording = false;
  bool _loadingIncidents = false;

  DeviceInfoModel? _deviceInfo;
  NetworkInfoModel? _networkInfo;
  Map<String, dynamic> _capabilities = const <String, dynamic>{};
  List<DiagnosticIncident> _incidents = const <DiagnosticIncident>[];
  DatabaseHealthReport? _dbHealth;
  String? _lastUploadStatus;
  final List<String> _signalFeed = <String>[];

  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _sdk = widget.sdk ?? MobileDiagnosticSdk.instance;
    if (widget.autoInitialize) {
      unawaited(_initializeSdk());
    }
  }

  Future<void> _initializeSdk() async {
    try {
      if (widget.enableMockServer) {
        await _mockServer.start();
      }
      final uploadUrl =
          _mockServer.uploadUrl ?? 'https://api.example.com/diagnostics';
      final remoteConfigUrl = _mockServer.remoteConfigUrl;

      await _sdk.initialize(
        DiagnosticConfig(
          applicationId: 'mobile_diagnostic_example',
          uploadEndpoint: uploadUrl,
          remoteConfigUrl: remoteConfigUrl,
          allowInsecureLocalhostUpload: widget.enableMockServer,
          automaticUpload: true,
          postEventSeconds: 2,
          mergeWindowSeconds: 5,
          enableConsoleLogs: true,
          authTokenProvider: () async => 'demo_example_token_not_for_prod',
        ),
      );

      await _sdk.setUserId('demo_user_1042');
      _sdk.attachDio(_appDio);

      _observers
        ..clear()
        ..add(_sdk.addNavigatorObserver());

      _cancelSubscriptions();
      _subs.addAll([
        _sdk.onScreenshotDetected.listen((event) {
          _appendSignal('SCREENSHOT_DETECTED (${event.eventId})');
          unawaited(_refreshIncidents());
        }),
        _sdk.onRecordingChanged.listen((rec) {
          if (!mounted) return;
          setState(() => _isRecording = _sdk.isScreenRecordingActive);
          _appendSignal(
            'RECORDING_${rec.eventType.name.toUpperCase()} (${rec.detectionMethod ?? 'native'})',
          );
          unawaited(_refreshIncidents());
        }),
        _sdk.onUploadStatusChanged.listen((res) {
          if (!mounted) return;
          setState(() {
            _lastUploadStatus =
                '${res.incidentId}: ${res.status.name}${res.remoteReferenceId != null ? ' (${res.remoteReferenceId})' : ''}';
          });
          _appendSignal('UPLOAD ${res.incidentId} -> ${res.status.name}');
          unawaited(_refreshIncidents());
        }),
        _sdk.onNetworkChanged.listen((net) {
          if (!mounted) return;
          setState(() => _networkInfo = net);
          _appendSignal(
            'NETWORK ${net.eventType} (${net.connectionType.name}, reachable=${net.hasInternetReachability})',
          );
        }),
      ]);

      final deviceInfo = await _sdk.getDeviceInfo();
      final networkInfo = await _sdk.getNetworkInfo();
      final capabilities = await _sdk.getCaptureCapabilities();
      final dbHealth = await _sdk.getDatabaseHealth();
      final incidents = await _sdk.getIncidents();

      if (!mounted) return;
      setState(() {
        _isInitialized = _sdk.isInitialized;
        _diagnosticsEnabled = _sdk.config.diagnosticsEnabled;
        _isRecording = _sdk.isScreenRecordingActive;
        _deviceInfo = deviceInfo;
        _networkInfo = networkInfo;
        _capabilities = capabilities;
        _dbHealth = dbHealth;
        _incidents = incidents;
      });
      _appendSignal(
        'SDK initialized (session: ${_sdk.currentSession?.sessionId})',
      );
    } catch (error) {
      _appendSignal('Initialization error: $error');
    }
  }

  Future<void> _refreshIncidents() async {
    if (!_sdk.isInitialized) return;
    setState(() => _loadingIncidents = true);
    final incidents = await _sdk.getIncidents();
    if (!mounted) return;
    setState(() {
      _incidents = incidents;
      _loadingIncidents = false;
    });
  }

  void _appendSignal(String message) {
    if (!mounted) return;
    final stamp = DateTime.now().toIso8601String().substring(11, 19);
    setState(() {
      _signalFeed.insert(0, '[$stamp] $message');
      if (_signalFeed.length > 50) {
        _signalFeed.removeLast();
      }
    });
  }

  Future<void> _sendSampleApiCall() async {
    final url = _mockServer.sampleApiUrl;
    if (url == null) return;
    try {
      await _appDio.get<dynamic>(
        url,
        queryParameters: const {
          'token': 'secret_query_value',
          'product': 'loan',
        },
        options: Options(headers: const {'Authorization': 'Bearer secret_jwt'}),
      );
      _appendSignal(
        'Dio 200 GET /api/loan-offer logged (sensitive data redacted)',
      );
    } catch (e) {
      _appendSignal('Dio call error: $e');
    }
  }

  Future<void> _sendFailingApiCall() async {
    final url = _mockServer.failingApiUrl;
    if (url == null) return;
    try {
      await _appDio.get<dynamic>(url);
    } on DioException catch (e) {
      _appendSignal('Dio error captured: HTTP ${e.response?.statusCode}');
    }
  }

  void _reportCustomEvent() {
    _sdk.reportEvent(
      eventName: 'CUSTOM_BUSINESS_EVENT',
      data: const {'screen': 'LoanDetails', 'step': 'offer_viewed'},
    );
    _appendSignal('Reported CUSTOM_BUSINESS_EVENT');
  }

  void _reportManualError() {
    try {
      throw StateError('Simulated loan eligibility exception (otp=123456)');
    } catch (error, stackTrace) {
      _sdk.reportError(
        error: error,
        stackTrace: stackTrace,
        source: 'loan_journey',
      );
      _appendSignal('Reported manual error to ErrorLogs');
    }
  }

  void _reportWebViewEvent() {
    _sdk.reportWebViewEvent(
      type: WebViewDiagnosticEventType.navigationCompleted,
      webViewId: 'kyc_webview',
      url: 'https://kyc.example.com/verify?otp=998877#session_frag',
      statusCode: 200,
    );
    _appendSignal('Reported sanitized WebView navigation event');
  }

  Future<void> _triggerManualIncident() async {
    final incident = await _sdk.triggerManualIncident(
      metadata: const {'reason': 'user_tap_example'},
      finalizeImmediately: true,
    );
    _appendSignal('Triggered incident ${incident.incidentId}');
    await _refreshIncidents();
  }

  void _pushSampleRoute() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: '/loan-details'),
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Loan Details Route')),
          body: Center(
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Back to Dashboard'),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _toggleShutdown() async {
    if (_sdk.isInitialized) {
      await _sdk.shutdown();
      _cancelSubscriptions();
      if (!mounted) return;
      setState(() {
        _isInitialized = false;
        _isRecording = false;
      });
      _appendSignal('SDK shutdown completed');
    } else {
      await _initializeSdk();
    }
  }

  void _cancelSubscriptions() {
    for (final s in _subs) {
      unawaited(s.cancel());
    }
    _subs.clear();
  }

  @override
  void dispose() {
    _cancelSubscriptions();
    unawaited(_mockServer.stop());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile Diagnostic SDK',
      navigatorKey: _navigatorKey,
      navigatorObservers: _observers,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: Scaffold(
        appBar: AppBar(title: const Text('Mobile Diagnostic Dashboard')),
        body: IndexedStack(
          index: _selectedTab,
          children: [
            DashboardTab(
              isInitialized: _isInitialized,
              diagnosticsEnabled: _diagnosticsEnabled,
              isRecording: _isRecording,
              deviceInfo: _deviceInfo,
              networkInfo: _networkInfo,
              capabilities: _capabilities,
              recentSignals: _signalFeed,
              lastUploadStatus: _lastUploadStatus,
              onToggleEnabled: (enabled) async {
                await _sdk.setDiagnosticsEnabled(enabled);
                if (!mounted) return;
                setState(() => _diagnosticsEnabled = enabled);
                _appendSignal('Diagnostics enabled=$enabled');
              },
              onSendSampleApiCall: () => unawaited(_sendSampleApiCall()),
              onSendFailingApiCall: () => unawaited(_sendFailingApiCall()),
              onReportCustomEvent: _reportCustomEvent,
              onReportManualError: _reportManualError,
              onReportWebViewEvent: _reportWebViewEvent,
              onTriggerManualIncident: () =>
                  unawaited(_triggerManualIncident()),
              onNavigateSampleRoute: _pushSampleRoute,
              onToggleShutdown: () => unawaited(_toggleShutdown()),
            ),
            IncidentsTab(
              incidents: _incidents,
              isLoading: _loadingIncidents,
              onRefresh: _refreshIncidents,
              onUploadIncident: (id) async {
                final res = await _sdk.uploadIncident(id);
                _appendSignal('Manual upload $id -> ${res.status.name}');
                await _refreshIncidents();
              },
              onOpenDetails: (incident) {
                _navigatorKey.currentState?.push(
                  MaterialPageRoute<void>(
                    settings: RouteSettings(
                      name: '/incidents/${incident.incidentId}',
                    ),
                    builder: (_) => IncidentDetailScreen(
                      sdk: _sdk,
                      incidentId: incident.incidentId,
                    ),
                  ),
                );
              },
            ),
            if (_isInitialized)
              ConfigurationTab(
                config: _sdk.config,
                databaseHealth: _dbHealth,
                onUpdateConfig: (updated) async {
                  await _sdk.updateConfig(updated);
                  if (!mounted) return;
                  setState(() {
                    _diagnosticsEnabled = _sdk.config.diagnosticsEnabled;
                  });
                  _appendSignal('Updated runtime configuration');
                },
                onRefreshRemoteConfig: () async {
                  await _sdk.refreshRemoteConfig();
                  if (!mounted) return;
                  setState(() {
                    _diagnosticsEnabled = _sdk.config.diagnosticsEnabled;
                  });
                  _appendSignal('Refreshed remote configuration');
                },
                onCheckDatabaseHealth: () async {
                  final report = await _sdk.getDatabaseHealth();
                  if (!mounted) return;
                  setState(() => _dbHealth = report);
                },
                onDeleteAllData: () async {
                  await _sdk.deleteAllDiagnosticData();
                  final incidents = await _sdk.getIncidents();
                  final health = await _sdk.getDatabaseHealth();
                  if (!mounted) return;
                  setState(() {
                    _incidents = incidents;
                    _dbHealth = health;
                  });
                  _appendSignal('Deleted all stored diagnostic data');
                },
              )
            else
              const Center(
                child: Text(
                  'Initialize the SDK to edit runtime configuration.',
                ),
              ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedTab,
          onDestinationSelected: (index) {
            setState(() => _selectedTab = index);
            if (index == 1) {
              unawaited(_refreshIncidents());
            }
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.history),
              label: 'Incidents',
            ),
            NavigationDestination(icon: Icon(Icons.tune), label: 'Config'),
          ],
        ),
      ),
    );
  }
}
