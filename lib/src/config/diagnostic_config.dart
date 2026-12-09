import 'dart:io';

import '../core/diagnostic_constants.dart';
import '../core/diagnostic_logger.dart';
import '../models/diagnostic_incident.dart';
import '../models/upload_result.dart';

/// Asynchronous provider that supplies a bearer token for upload requests.
typedef DiagnosticTokenProvider = Future<String?> Function();

/// Custom upload callback for applications that manage bundle delivery
/// through their own networking layer or cloud storage SDK.
typedef DiagnosticCustomUploadHandler =
    Future<UploadResult> Function(DiagnosticIncident incident, File bundleFile);

/// Asynchronous callback to fetch raw remote configuration JSON.
typedef DiagnosticRemoteConfigFetcher =
    Future<Map<String, dynamic>?> Function();

/// Per-endpoint override rules for [DiagnosticDioInterceptor].
class EndpointCaptureRule {
  /// Creates an [EndpointCaptureRule].
  const EndpointCaptureRule({
    this.enabled = true,
    this.captureRequestBody,
    this.captureResponseBody,
    this.captureHeaders,
    this.captureQueryParameters,
    this.maxPayloadBytes,
    this.additionalSensitiveFields = const <String>{},
  });

  /// Whether requests matching this endpoint rule are logged at all.
  final bool enabled;

  /// Optional override for request body capture on this endpoint.
  final bool? captureRequestBody;

  /// Optional override for response body capture on this endpoint.
  final bool? captureResponseBody;

  /// Optional override for sanitized header capture on this endpoint.
  final bool? captureHeaders;

  /// Optional override for non-sensitive query parameter capture.
  final bool? captureQueryParameters;

  /// Optional payload truncation limit in bytes for this endpoint.
  final int? maxPayloadBytes;

  /// Extra field keys redacted specifically for this endpoint.
  final Set<String> additionalSensitiveFields;
}

/// Primary configuration for initializing and controlling [MobileDiagnosticSdk].
class DiagnosticConfig {
  /// Creates a [DiagnosticConfig].
  const DiagnosticConfig({
    required this.applicationId,
    this.uploadEndpoint,
    this.uploadBaseUrl,
    this.uploadHeaders = const <String, String>{},
    this.authTokenProvider,
    this.customUploadHandler,
    this.remoteConfigUrl,
    this.remoteConfigFetcher,
    this.diagnosticsEnabled = true,
    this.hasUserConsent = true,
    this.automaticUpload = true,
    this.wifiOnlyUpload = false,
    this.allowInsecureLocalhostUpload = false,
    this.enableScreenshotDetection = true,
    this.enableScreenRecordingDetection = true,
    this.enableApiMonitoring = true,
    this.enableNetworkMonitoring = true,
    this.enableNavigationTracking = true,
    this.enableErrorTracking = true,
    this.preEventSeconds = DiagnosticConstants.defaultPreEventSeconds,
    this.postEventSeconds = DiagnosticConstants.defaultPostEventSeconds,
    this.mergeWindowSeconds = DiagnosticConstants.defaultMergeWindowSeconds,
    this.maxRecordingWindowSeconds =
        DiagnosticConstants.defaultMaxRecordingWindowSeconds,
    this.maxStorageMb = DiagnosticConstants.defaultMaxStorageMb,
    this.retentionDays = DiagnosticConstants.defaultRetentionDays,
    this.maxUploadRetries = DiagnosticConstants.defaultMaxRetries,
    this.maxBundleSizeBytes = DiagnosticConstants.defaultMaxBundleSizeBytes,
    this.maxPayloadSizeBytes = DiagnosticConstants.defaultMaxPayloadSizeBytes,
    this.maxStackTraceLength = DiagnosticConstants.defaultMaxStackTraceLength,
    this.connectTimeout = DiagnosticConstants.defaultConnectTimeout,
    this.receiveTimeout = DiagnosticConstants.defaultReceiveTimeout,
    this.sendTimeout = DiagnosticConstants.defaultSendTimeout,
    this.captureRequestBodies = false,
    this.captureResponseBodies = false,
    this.captureHeaders = false,
    this.captureQueryParameters = false,
    this.collectDeviceName = false,
    this.sensitiveFieldNames = const <String>{},
    this.sensitiveHeaderNames = const <String>{},
    this.endpointCaptureRules = const <String, EndpointCaptureRule>{},
    this.enableDatabaseEncryption = false,
    this.allowUnencryptedDatabaseFallback = false,
    this.reachabilityProbeHost = 'dns.google',
    this.enableReachabilityProbe = true,
    this.logLevel = DiagnosticLogLevel.info,
    this.enableConsoleLogs = false,
  });

  /// Logical application identifier included in incidents and bundle manifests.
  final String applicationId;

  /// Full upload URL or path relative to [uploadBaseUrl].
  final String? uploadEndpoint;

  /// Optional base URL combined with relative [uploadEndpoint].
  final String? uploadBaseUrl;

  /// Static HTTP headers sent with diagnostic bundle uploads.
  final Map<String, String> uploadHeaders;

  /// Callback returning a bearer token for upload authorization.
  final DiagnosticTokenProvider? authTokenProvider;

  /// Optional custom uploader replacing the built-in Dio multipart uploader.
  final DiagnosticCustomUploadHandler? customUploadHandler;

  /// Optional HTTPS endpoint returning a remote configuration JSON payload.
  final String? remoteConfigUrl;

  /// Optional programmatic remote config fetcher callback.
  final DiagnosticRemoteConfigFetcher? remoteConfigFetcher;

  /// Master switch for diagnostic collection. Pending uploads continue even
  /// when collection is paused.
  final bool diagnosticsEnabled;

  /// Application-level user consent flag. Remote config can never override
  /// `false` back to `true`.
  final bool hasUserConsent;

  /// Whether finalized incident bundles are uploaded automatically.
  final bool automaticUpload;

  /// Whether uploads are restricted to Wi-Fi / Ethernet connections.
  final bool wifiOnlyUpload;

  /// Allows plain HTTP only for `localhost` / `127.0.0.1` mock testing.
  final bool allowInsecureLocalhostUpload;

  /// Enables native screenshot detection callbacks.
  final bool enableScreenshotDetection;

  /// Enables native screen recording state detection callbacks.
  final bool enableScreenRecordingDetection;

  /// Enables [DiagnosticDioInterceptor] API monitoring.
  final bool enableApiMonitoring;

  /// Enables network connectivity and reachability monitoring.
  final bool enableNetworkMonitoring;

  /// Enables [DiagnosticNavigatorObserver] route tracking.
  final bool enableNavigationTracking;

  /// Enables [FlutterError.onError] and [PlatformDispatcher.onError] capture.
  final bool enableErrorTracking;

  /// Seconds of historical events associated with an incident prior to trigger.
  final int preEventSeconds;

  /// Seconds of post-trigger collection before finalizing an incident.
  final int postEventSeconds;

  /// Window in seconds within which nearby triggers merge into an open incident.
  final int mergeWindowSeconds;

  /// Maximum recording duration in seconds before an active recording incident
  /// is finalized automatically.
  final int maxRecordingWindowSeconds;

  /// Maximum local storage budget in megabytes for diagnostic DB and bundles.
  final int maxStorageMb;

  /// Retention age in days for uploaded or stale records.
  final int retentionDays;

  /// Maximum upload retry attempts before marking an upload failed.
  final int maxUploadRetries;

  /// Maximum permitted ZIP bundle size in bytes.
  final int maxBundleSizeBytes;

  /// Maximum serialized payload size in bytes for optional body capture.
  final int maxPayloadSizeBytes;

  /// Maximum character length for stored stack traces.
  final int maxStackTraceLength;

  /// HTTP connection timeout for uploads and remote config fetches.
  final Duration connectTimeout;

  /// HTTP receive timeout for uploads and remote config fetches.
  final Duration receiveTimeout;

  /// HTTP send timeout for multipart ZIP uploads.
  final Duration sendTimeout;

  /// Whether sanitized HTTP request bodies may be captured. Defaults to `false`.
  final bool captureRequestBodies;

  /// Whether sanitized HTTP response bodies may be captured. Defaults to `false`.
  final bool captureResponseBodies;

  /// Whether sanitized HTTP headers may be captured. Defaults to `false`.
  final bool captureHeaders;

  /// Whether non-sensitive query parameter values may be retained. Defaults to `false`.
  final bool captureQueryParameters;

  /// Whether user-assigned device name may be collected. Defaults to `false`.
  final bool collectDeviceName;

  /// Additional JSON field names redacted by [DataRedactor].
  final Set<String> sensitiveFieldNames;

  /// Additional HTTP header names redacted by [DataRedactor].
  final Set<String> sensitiveHeaderNames;

  /// Endpoint pattern (`contains` or regex-like prefix) mapped to capture rules.
  final Map<String, EndpointCaptureRule> endpointCaptureRules;

  /// Enables SQLite database encryption via SQLite3MultipleCiphers / SQLCipher
  /// with key storage in Android Keystore / iOS Keychain.
  final bool enableDatabaseEncryption;

  /// If `true` and [enableDatabaseEncryption] is `true` but cipher support is
  /// unavailable in the loaded SQLite binary, falls back to unencrypted SQLite
  /// and reports `isEncrypted: false` in [DatabaseHealthReport].
  final bool allowUnencryptedDatabaseFallback;

  /// Hostname used for lightweight TCP/DNS internet reachability checks.
  final String reachabilityProbeHost;

  /// Whether to run an active reachability check on connectivity transitions.
  final bool enableReachabilityProbe;

  /// Minimum internal SDK log level.
  final DiagnosticLogLevel logLevel;

  /// Whether internal SDK logs are written to `dart:developer` console.
  final bool enableConsoleLogs;

  /// Resolves the effective upload URI if configured, or returns `null`.
  String? get resolvedUploadUrl {
    final endpoint = uploadEndpoint?.trim();
    final base = uploadBaseUrl?.trim();
    if (endpoint == null || endpoint.isEmpty) {
      return null;
    }
    if (endpoint.startsWith('http://') || endpoint.startsWith('https://')) {
      return endpoint;
    }
    if (base == null || base.isEmpty) {
      return endpoint;
    }
    final normalizedBase = base.endsWith('/')
        ? base.substring(0, base.length - 1)
        : base;
    final normalizedPath = endpoint.startsWith('/') ? endpoint : '/$endpoint';
    return '$normalizedBase$normalizedPath';
  }

  /// Creates a copy of this configuration with modified properties.
  DiagnosticConfig copyWith({
    String? applicationId,
    String? uploadEndpoint,
    String? uploadBaseUrl,
    Map<String, String>? uploadHeaders,
    DiagnosticTokenProvider? authTokenProvider,
    DiagnosticCustomUploadHandler? customUploadHandler,
    String? remoteConfigUrl,
    DiagnosticRemoteConfigFetcher? remoteConfigFetcher,
    bool? diagnosticsEnabled,
    bool? hasUserConsent,
    bool? automaticUpload,
    bool? wifiOnlyUpload,
    bool? allowInsecureLocalhostUpload,
    bool? enableScreenshotDetection,
    bool? enableScreenRecordingDetection,
    bool? enableApiMonitoring,
    bool? enableNetworkMonitoring,
    bool? enableNavigationTracking,
    bool? enableErrorTracking,
    int? preEventSeconds,
    int? postEventSeconds,
    int? mergeWindowSeconds,
    int? maxRecordingWindowSeconds,
    int? maxStorageMb,
    int? retentionDays,
    int? maxUploadRetries,
    int? maxBundleSizeBytes,
    int? maxPayloadSizeBytes,
    int? maxStackTraceLength,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    Duration? sendTimeout,
    bool? captureRequestBodies,
    bool? captureResponseBodies,
    bool? captureHeaders,
    bool? captureQueryParameters,
    bool? collectDeviceName,
    Set<String>? sensitiveFieldNames,
    Set<String>? sensitiveHeaderNames,
    Map<String, EndpointCaptureRule>? endpointCaptureRules,
    bool? enableDatabaseEncryption,
    bool? allowUnencryptedDatabaseFallback,
    String? reachabilityProbeHost,
    bool? enableReachabilityProbe,
    DiagnosticLogLevel? logLevel,
    bool? enableConsoleLogs,
  }) {
    return DiagnosticConfig(
      applicationId: applicationId ?? this.applicationId,
      uploadEndpoint: uploadEndpoint ?? this.uploadEndpoint,
      uploadBaseUrl: uploadBaseUrl ?? this.uploadBaseUrl,
      uploadHeaders: uploadHeaders ?? this.uploadHeaders,
      authTokenProvider: authTokenProvider ?? this.authTokenProvider,
      customUploadHandler: customUploadHandler ?? this.customUploadHandler,
      remoteConfigUrl: remoteConfigUrl ?? this.remoteConfigUrl,
      remoteConfigFetcher: remoteConfigFetcher ?? this.remoteConfigFetcher,
      diagnosticsEnabled: diagnosticsEnabled ?? this.diagnosticsEnabled,
      hasUserConsent: hasUserConsent ?? this.hasUserConsent,
      automaticUpload: automaticUpload ?? this.automaticUpload,
      wifiOnlyUpload: wifiOnlyUpload ?? this.wifiOnlyUpload,
      allowInsecureLocalhostUpload:
          allowInsecureLocalhostUpload ?? this.allowInsecureLocalhostUpload,
      enableScreenshotDetection:
          enableScreenshotDetection ?? this.enableScreenshotDetection,
      enableScreenRecordingDetection:
          enableScreenRecordingDetection ?? this.enableScreenRecordingDetection,
      enableApiMonitoring: enableApiMonitoring ?? this.enableApiMonitoring,
      enableNetworkMonitoring:
          enableNetworkMonitoring ?? this.enableNetworkMonitoring,
      enableNavigationTracking:
          enableNavigationTracking ?? this.enableNavigationTracking,
      enableErrorTracking: enableErrorTracking ?? this.enableErrorTracking,
      preEventSeconds: preEventSeconds ?? this.preEventSeconds,
      postEventSeconds: postEventSeconds ?? this.postEventSeconds,
      mergeWindowSeconds: mergeWindowSeconds ?? this.mergeWindowSeconds,
      maxRecordingWindowSeconds:
          maxRecordingWindowSeconds ?? this.maxRecordingWindowSeconds,
      maxStorageMb: maxStorageMb ?? this.maxStorageMb,
      retentionDays: retentionDays ?? this.retentionDays,
      maxUploadRetries: maxUploadRetries ?? this.maxUploadRetries,
      maxBundleSizeBytes: maxBundleSizeBytes ?? this.maxBundleSizeBytes,
      maxPayloadSizeBytes: maxPayloadSizeBytes ?? this.maxPayloadSizeBytes,
      maxStackTraceLength: maxStackTraceLength ?? this.maxStackTraceLength,
      connectTimeout: connectTimeout ?? this.connectTimeout,
      receiveTimeout: receiveTimeout ?? this.receiveTimeout,
      sendTimeout: sendTimeout ?? this.sendTimeout,
      captureRequestBodies: captureRequestBodies ?? this.captureRequestBodies,
      captureResponseBodies:
          captureResponseBodies ?? this.captureResponseBodies,
      captureHeaders: captureHeaders ?? this.captureHeaders,
      captureQueryParameters:
          captureQueryParameters ?? this.captureQueryParameters,
      collectDeviceName: collectDeviceName ?? this.collectDeviceName,
      sensitiveFieldNames: sensitiveFieldNames ?? this.sensitiveFieldNames,
      sensitiveHeaderNames: sensitiveHeaderNames ?? this.sensitiveHeaderNames,
      endpointCaptureRules: endpointCaptureRules ?? this.endpointCaptureRules,
      enableDatabaseEncryption:
          enableDatabaseEncryption ?? this.enableDatabaseEncryption,
      allowUnencryptedDatabaseFallback:
          allowUnencryptedDatabaseFallback ??
          this.allowUnencryptedDatabaseFallback,
      reachabilityProbeHost:
          reachabilityProbeHost ?? this.reachabilityProbeHost,
      enableReachabilityProbe:
          enableReachabilityProbe ?? this.enableReachabilityProbe,
      logLevel: logLevel ?? this.logLevel,
      enableConsoleLogs: enableConsoleLogs ?? this.enableConsoleLogs,
    );
  }
}
