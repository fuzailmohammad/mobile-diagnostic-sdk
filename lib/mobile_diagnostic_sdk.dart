import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

import 'src/collectors/navigation_collector.dart';
import 'src/collectors/network_info_collector.dart';
import 'src/collectors/webview_diagnostic_reporter.dart';
import 'src/config/diagnostic_config.dart';
import 'src/config/diagnostic_remote_config.dart';
import 'src/core/diagnostic_logger.dart';
import 'src/core/diagnostic_manager.dart';
import 'src/database/diagnostic_database.dart';
import 'src/detectors/capture_detection_platform.dart';
import 'src/interceptors/diagnostic_dio_interceptor.dart';
import 'src/models/database_health_report.dart';
import 'src/models/device_info_model.dart';
import 'src/models/diagnostic_event.dart';
import 'src/models/diagnostic_incident.dart';
import 'src/models/diagnostic_session.dart';
import 'src/models/incident_bundle_details.dart';
import 'src/models/network_info_model.dart';
import 'src/models/recording_event_model.dart';
import 'src/models/upload_result.dart';
import 'src/security/secure_storage_manager.dart';

export 'src/collectors/navigation_collector.dart'
    show DiagnosticNavigatorObserver;
export 'src/collectors/webview_diagnostic_reporter.dart'
    show WebViewDiagnosticEventType, WebViewDiagnosticReporter;
export 'src/config/diagnostic_config.dart'
    show
        DiagnosticConfig,
        DiagnosticCustomUploadHandler,
        DiagnosticRemoteConfigFetcher,
        DiagnosticTokenProvider,
        EndpointCaptureRule;
export 'src/config/diagnostic_config_validator.dart'
    show
        ConfigValidationResult,
        DiagnosticConfigValidationException,
        DiagnosticConfigValidator;
export 'src/config/diagnostic_remote_config.dart'
    show
        DiagnosticRemoteConfig,
        RemoteCaptureFlags,
        RemoteIncidentSettings,
        RemotePrivacySettings,
        RemoteStorageSettings,
        RemoteUploadSettings;
export 'src/core/diagnostic_constants.dart' show DiagnosticEventTypes;
export 'src/core/diagnostic_logger.dart'
    show
        DiagnosticLogEntry,
        DiagnosticLogLevel,
        DiagnosticLogListener,
        DiagnosticLogger;
export 'src/database/diagnostic_database.dart'
    show DiagnosticDatabaseEncryptionException;
export 'src/interceptors/diagnostic_dio_interceptor.dart'
    show DiagnosticDioInterceptor;
export 'src/models/api_log_model.dart' show ApiLogModel;
export 'src/models/database_health_report.dart' show DatabaseHealthReport;
export 'src/models/device_info_model.dart' show DeviceInfoModel;
export 'src/models/diagnostic_event.dart' show DiagnosticEvent;
export 'src/models/diagnostic_incident.dart'
    show
        DiagnosticIncident,
        IncidentLifecycleStatus,
        IncidentTriggerType,
        IncidentUploadStatus;
export 'src/models/diagnostic_session.dart' show DiagnosticSession;
export 'src/models/error_log_model.dart'
    show DiagnosticErrorSourceType, ErrorLogModel;
export 'src/models/incident_bundle_details.dart' show IncidentBundleDetails;
export 'src/models/network_info_model.dart'
    show DiagnosticNetworkType, NetworkInfoModel;
export 'src/models/recording_event_model.dart'
    show RecordingEventModel, RecordingEventType;
export 'src/models/upload_result.dart' show UploadResult;

/// Primary public entry point for the Mobile Diagnostic SDK.
///
/// Use [MobileDiagnosticSdk.instance] to initialize diagnostic collection,
/// attach [Dio] interceptors and [NavigatorObserver]s, listen to capture and
/// upload streams, inspect local incidents, and trigger uploads.
class MobileDiagnosticSdk {
  MobileDiagnosticSdk._internal([DiagnosticManager? manager])
    : _manager = manager ?? DiagnosticManager();

  static MobileDiagnosticSdk _instance = MobileDiagnosticSdk._internal();

  /// Returns the singleton [MobileDiagnosticSdk] instance.
  static MobileDiagnosticSdk get instance => _instance;

  /// Creates an isolated SDK instance for testing.
  @visibleForTesting
  factory MobileDiagnosticSdk.forTesting({
    CaptureDetectionPlatform? platform,
    SecureStorageManager? secureStorage,
    DiagnosticLogger? logger,
  }) {
    return MobileDiagnosticSdk._internal(
      DiagnosticManager(
        platform: platform,
        secureStorage: secureStorage,
        logger: logger,
      ),
    );
  }

  /// Replaces the singleton instance in tests if needed.
  @visibleForTesting
  static void resetTestInstance([MobileDiagnosticSdk? replacement]) {
    _instance = replacement ?? MobileDiagnosticSdk._internal();
  }

  final DiagnosticManager _manager;

  /// Whether the SDK is currently initialized.
  bool get isInitialized => _manager.isInitialized;

  /// Current effective [DiagnosticConfig] after any remote config merge.
  DiagnosticConfig get config => _manager.config;

  /// Current active diagnostic session, or `null` if not initialized.
  DiagnosticSession? get currentSession => _manager.currentSession;

  /// Whether native screen recording / capture is currently active.
  bool get isScreenRecordingActive => _manager.isScreenRecordingActive;

  /// Recent internal SDK log entries for troubleshooting.
  List<DiagnosticLogEntry> get internalLogs => _manager.internalLogs;

  /// Broadcast stream of `SCREENSHOT_DETECTED` events.
  Stream<DiagnosticEvent> get onScreenshotDetected =>
      _manager.onScreenshotDetected;

  /// Broadcast stream of screen recording state changes.
  Stream<RecordingEventModel> get onRecordingChanged =>
      _manager.onRecordingChanged;

  /// Broadcast stream of incident bundle upload status updates.
  Stream<UploadResult> get onUploadStatusChanged =>
      _manager.onUploadStatusChanged;

  /// Broadcast stream of network connectivity and reachability updates.
  Stream<NetworkInfoModel> get onNetworkChanged => _manager.onNetworkChanged;

  /// Optional WebView diagnostic reporting helper.
  WebViewDiagnosticReporter get webViewReporter => _manager.webViewReporter;

  /// Initializes the SDK idempotently with [config].
  ///
  /// Calling [initialize] again while active updates the runtime configuration
  /// without duplicating listeners or leaking database connections.
  Future<void> initialize(
    DiagnosticConfig config, {
    @visibleForTesting DiagnosticDatabase? databaseOverride,
    @visibleForTesting Directory? storageDirectoryOverride,
    @visibleForTesting Dio? uploadDioOverride,
    @visibleForTesting NetworkInfoCollector? networkCollectorOverride,
  }) {
    return _manager.initialize(
      config,
      databaseOverride: databaseOverride,
      storageDirectoryOverride: storageDirectoryOverride,
      uploadDioOverride: uploadDioOverride,
      networkCollectorOverride: networkCollectorOverride,
    );
  }

  /// Updates the runtime SDK configuration.
  Future<void> updateConfig(DiagnosticConfig config) {
    return _manager.updateConfig(config);
  }

  /// Enables or disables diagnostic collection at runtime without losing
  /// pending upload queue entries.
  Future<void> setDiagnosticsEnabled(bool enabled) {
    return _manager.setDiagnosticsEnabled(enabled);
  }

  /// Updates application-level user consent at runtime.
  Future<void> setUserConsent(bool hasConsent) {
    return _manager.setUserConsent(hasConsent);
  }

  /// Applies a validated [DiagnosticRemoteConfig] snapshot at runtime.
  Future<void> applyRemoteConfig(DiagnosticRemoteConfig remoteConfig) {
    return _manager.applyRemoteConfig(remoteConfig);
  }

  /// Refreshes remote configuration from the configured endpoint or fetcher.
  Future<DiagnosticConfig> refreshRemoteConfig() {
    return _manager.refreshRemoteConfig();
  }

  /// Associates an authenticated [userId] with the active diagnostic session.
  Future<void> setUserId(String? userId) {
    return _manager.setUserId(userId);
  }

  /// Attaches [DiagnosticDioInterceptor] to an existing [Dio] instance
  /// idempotently (safe to call multiple times on the same [Dio] client).
  DiagnosticDioInterceptor attachDio(Dio dio) {
    return _manager.attachDio(dio);
  }

  /// Returns a [NavigatorObserver] for tracking route transitions in standard
  /// [Navigator] or `GoRouter`.
  DiagnosticNavigatorObserver addNavigatorObserver() {
    return _manager.addNavigatorObserver();
  }

  /// Reports a WebView diagnostic event (URLs are automatically sanitized).
  void reportWebViewEvent({
    required WebViewDiagnosticEventType type,
    String? webViewId,
    String? url,
    int? statusCode,
    String? errorMessage,
    String? bridgeChannel,
    Map<String, dynamic> metadata = const <String, dynamic>{},
  }) {
    _manager.webViewReporter.report(
      type: type,
      webViewId: webViewId,
      url: url,
      statusCode: statusCode,
      errorMessage: errorMessage,
      bridgeChannel: bridgeChannel,
      metadata: metadata,
    );
  }

  /// Manually reports an application error with automatic sensitive-data
  /// redaction and stack-trace bounding.
  void reportError({
    required Object error,
    StackTrace? stackTrace,
    String? source,
    bool isFatal = false,
    Map<String, dynamic> metadata = const <String, dynamic>{},
  }) {
    _manager.reportError(
      error: error,
      stackTrace: stackTrace,
      source: source,
      isFatal: isFatal,
      metadata: metadata,
    );
  }

  /// Reports a custom business or application event with automatic redaction.
  void reportEvent({
    required String eventName,
    Map<String, dynamic> data = const <String, dynamic>{},
  }) {
    _manager.reportEvent(eventName: eventName, data: data);
  }

  /// Manually triggers a diagnostic incident and optional immediate ZIP bundle
  /// generation.
  Future<DiagnosticIncident> triggerManualIncident({
    Map<String, dynamic> metadata = const <String, dynamic>{},
    bool finalizeImmediately = false,
  }) {
    return _manager.triggerManualIncident(
      metadata: metadata,
      finalizeImmediately: finalizeImmediately,
    );
  }

  /// Returns locally stored diagnostic incidents ordered newest-first.
  Future<List<DiagnosticIncident>> getIncidents({
    String? sessionId,
    IncidentLifecycleStatus? status,
    IncidentUploadStatus? uploadStatus,
    int limit = 100,
    int offset = 0,
  }) {
    return _manager.getIncidents(
      sessionId: sessionId,
      status: status,
      uploadStatus: uploadStatus,
      limit: limit,
      offset: offset,
    );
  }

  /// Returns full diagnostic logs and snapshots correlated with [incidentId].
  Future<IncidentBundleDetails?> getIncidentLogs(String incidentId) {
    return _manager.getIncidentLogs(incidentId);
  }

  /// Returns the current upload status of [incidentId].
  Future<IncidentUploadStatus?> getUploadStatus(String incidentId) {
    return _manager.getUploadStatus(incidentId);
  }

  /// Manually uploads the bundle for [incidentId] immediately.
  Future<UploadResult> uploadIncident(String incidentId) {
    return _manager.uploadIncident(incidentId);
  }

  /// Triggers processing of due queued uploads if network constraints allow.
  Future<void> processPendingUploads() {
    return _manager.processPendingUploads();
  }

  /// Collects a privacy-safe snapshot of current device and app metadata.
  Future<DeviceInfoModel> getDeviceInfo() {
    return _manager.getDeviceInfo();
  }

  /// Collects a current network connectivity and reachability snapshot.
  Future<NetworkInfoModel> getNetworkInfo() {
    return _manager.getNetworkInfo();
  }

  /// Returns native screenshot and screen recording detection capabilities
  /// and OS-level limitations for this device.
  Future<Map<String, dynamic>> getCaptureCapabilities() {
    return _manager.getCaptureCapabilities();
  }

  /// Runs SQLite integrity checks and reports local database health metrics.
  Future<DatabaseHealthReport> getDatabaseHealth() {
    return _manager.getDatabaseHealth();
  }

  /// Deletes all locally stored diagnostic records and ZIP bundles.
  Future<void> deleteAllDiagnosticData() {
    return _manager.deleteAllDiagnosticData();
  }

  /// Gracefully shuts down the SDK, restores original error handlers,
  /// stops native listeners, flushes buffered events, and closes storage.
  Future<void> shutdown() {
    return _manager.shutdown();
  }
}
