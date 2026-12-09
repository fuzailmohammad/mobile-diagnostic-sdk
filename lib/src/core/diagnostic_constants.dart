/// Constants used across the Mobile Diagnostic SDK.
abstract final class DiagnosticConstants {
  /// SDK semantic version.
  static const String sdkVersion = '1.0.0';

  /// Incident bundle archive schema version.
  static const String bundleSchemaVersion = '1.0.0';

  /// Method channel used for native platform commands and device telemetry.
  static const String methodChannelName =
      'dev.mobilediagnostic.mobile_diagnostic_sdk/methods';

  /// Event channel used for native screenshot and recording callbacks.
  static const String eventChannelName =
      'dev.mobilediagnostic.mobile_diagnostic_sdk/events';

  /// Isolated database file name.
  static const String databaseFileName = 'mobile_diagnostic_sdk.sqlite';

  /// Secure storage key for the cryptographically random installation ID.
  static const String installationIdStorageKey =
      'mobile_diagnostic_sdk.installation_id';

  /// Secure storage key for the SQLite database encryption key.
  static const String databaseKeyStorageKey =
      'mobile_diagnostic_sdk.database_encryption_key';

  /// Secure storage key for cached remote configuration JSON.
  static const String remoteConfigCacheKey =
      'mobile_diagnostic_sdk.remote_config_cache';

  // Default rolling buffer & storage limits
  static const int defaultPreEventSeconds = 300;
  static const int defaultPostEventSeconds = 60;
  static const int defaultMergeWindowSeconds = 30;
  static const int defaultMaxRecordingWindowSeconds = 1800;
  static const int defaultMaxStorageMb = 50;
  static const int defaultRetentionDays = 7;
  static const int defaultMaxRetries = 5;
  static const int defaultMaxBundleSizeBytes = 15 * 1024 * 1024;
  static const int defaultMaxPayloadSizeBytes = 32 * 1024;
  static const int defaultMaxStackTraceLength = 16 * 1024;
  static const Duration defaultConnectTimeout = Duration(seconds: 15);
  static const Duration defaultReceiveTimeout = Duration(seconds: 30);
  static const Duration defaultSendTimeout = Duration(seconds: 30);
  static const Duration defaultInitialRetryDelay = Duration(seconds: 5);
  static const Duration defaultMaxRetryDelay = Duration(minutes: 15);

  /// Standard placeholder used when redacting sensitive values.
  static const String redactedValue = '[REDACTED]';
}

/// Standardized diagnostic event names emitted by the SDK.
abstract final class DiagnosticEventTypes {
  static const String screenshotDetected = 'SCREENSHOT_DETECTED';
  static const String screenRecordingStarted = 'SCREEN_RECORDING_STARTED';
  static const String screenRecordingStopped = 'SCREEN_RECORDING_STOPPED';
  static const String networkConnected = 'NETWORK_CONNECTED';
  static const String networkDisconnected = 'NETWORK_DISCONNECTED';
  static const String networkTypeChanged = 'NETWORK_TYPE_CHANGED';
  static const String appStarted = 'APP_STARTED';
  static const String appResumed = 'APP_RESUMED';
  static const String appPaused = 'APP_PAUSED';
  static const String appInactive = 'APP_INACTIVE';
  static const String appDetached = 'APP_DETACHED';
  static const String appHidden = 'APP_HIDDEN';
  static const String navigationTransition = 'NAVIGATION_TRANSITION';
  static const String apiRequest = 'API_REQUEST';
  static const String apiError = 'API_ERROR';
  static const String errorCaptured = 'ERROR_CAPTURED';
  static const String webViewOpened = 'WEBVIEW_OPENED';
  static const String webViewNavigationStarted = 'WEBVIEW_NAVIGATION_STARTED';
  static const String webViewNavigationCompleted =
      'WEBVIEW_NAVIGATION_COMPLETED';
  static const String webViewHttpError = 'WEBVIEW_HTTP_ERROR';
  static const String webViewJsError = 'WEBVIEW_JS_ERROR';
  static const String webViewJsBridgeEvent = 'WEBVIEW_JS_BRIDGE_EVENT';
  static const String webViewClosed = 'WEBVIEW_CLOSED';
  static const String customEvent = 'CUSTOM_EVENT';
  static const String sessionStarted = 'SESSION_STARTED';
  static const String sessionEnded = 'SESSION_ENDED';
}
