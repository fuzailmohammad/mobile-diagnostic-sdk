import '../core/diagnostic_constants.dart';
import 'diagnostic_config.dart';

/// Feature-level capture toggles parsed from remote configuration.
class RemoteCaptureFlags {
  /// Creates [RemoteCaptureFlags].
  const RemoteCaptureFlags({
    this.screenshots = true,
    this.recordings = true,
    this.apiLogs = true,
    this.navigation = true,
    this.network = true,
    this.errors = true,
  });

  final bool screenshots;
  final bool recordings;
  final bool apiLogs;
  final bool navigation;
  final bool network;
  final bool errors;

  Map<String, dynamic> toJson() => {
    'screenshots': screenshots,
    'recordings': recordings,
    'api_logs': apiLogs,
    'navigation': navigation,
    'network': network,
    'errors': errors,
  };

  factory RemoteCaptureFlags.fromJson(Map<String, dynamic> json) {
    return RemoteCaptureFlags(
      screenshots: json['screenshots'] != false,
      recordings: json['recordings'] != false,
      apiLogs: json['api_logs'] != false,
      navigation: json['navigation'] != false,
      network: json['network'] != false,
      errors: json['errors'] != false,
    );
  }
}

/// Incident window settings parsed from remote configuration.
class RemoteIncidentSettings {
  /// Creates [RemoteIncidentSettings].
  const RemoteIncidentSettings({
    this.preEventSeconds = DiagnosticConstants.defaultPreEventSeconds,
    this.postEventSeconds = DiagnosticConstants.defaultPostEventSeconds,
    this.mergeWindowSeconds = DiagnosticConstants.defaultMergeWindowSeconds,
  });

  final int preEventSeconds;
  final int postEventSeconds;
  final int mergeWindowSeconds;

  Map<String, dynamic> toJson() => {
    'pre_event_seconds': preEventSeconds,
    'post_event_seconds': postEventSeconds,
    'merge_window_seconds': mergeWindowSeconds,
  };

  factory RemoteIncidentSettings.fromJson(Map<String, dynamic> json) {
    return RemoteIncidentSettings(
      preEventSeconds:
          (json['pre_event_seconds'] as num?)?.toInt() ??
          DiagnosticConstants.defaultPreEventSeconds,
      postEventSeconds:
          (json['post_event_seconds'] as num?)?.toInt() ??
          DiagnosticConstants.defaultPostEventSeconds,
      mergeWindowSeconds:
          (json['merge_window_seconds'] as num?)?.toInt() ??
          DiagnosticConstants.defaultMergeWindowSeconds,
    );
  }
}

/// Upload settings parsed from remote configuration.
class RemoteUploadSettings {
  /// Creates [RemoteUploadSettings].
  const RemoteUploadSettings({
    this.mode = 'automatic',
    this.wifiOnly = false,
    this.maxRetries = DiagnosticConstants.defaultMaxRetries,
  });

  /// Upload mode: `automatic` or `manual`.
  final String mode;
  final bool wifiOnly;
  final int maxRetries;

  bool get isAutomatic => mode.toLowerCase() == 'automatic';

  Map<String, dynamic> toJson() => {
    'mode': mode,
    'wifi_only': wifiOnly,
    'max_retries': maxRetries,
  };

  factory RemoteUploadSettings.fromJson(Map<String, dynamic> json) {
    return RemoteUploadSettings(
      mode: json['mode']?.toString() ?? 'automatic',
      wifiOnly: json['wifi_only'] == true,
      maxRetries:
          (json['max_retries'] as num?)?.toInt() ??
          DiagnosticConstants.defaultMaxRetries,
    );
  }
}

/// Storage limits parsed from remote configuration.
class RemoteStorageSettings {
  /// Creates [RemoteStorageSettings].
  const RemoteStorageSettings({
    this.maxStorageMb = DiagnosticConstants.defaultMaxStorageMb,
    this.retentionDays = DiagnosticConstants.defaultRetentionDays,
  });

  final int maxStorageMb;
  final int retentionDays;

  Map<String, dynamic> toJson() => {
    'max_storage_mb': maxStorageMb,
    'retention_days': retentionDays,
  };

  factory RemoteStorageSettings.fromJson(Map<String, dynamic> json) {
    return RemoteStorageSettings(
      maxStorageMb:
          (json['max_storage_mb'] as num?)?.toInt() ??
          DiagnosticConstants.defaultMaxStorageMb,
      retentionDays:
          (json['retention_days'] as num?)?.toInt() ??
          DiagnosticConstants.defaultRetentionDays,
    );
  }
}

/// Privacy flags parsed from remote configuration.
///
/// Note: Remote configuration can only tighten privacy (disable body/header
/// capture) and NEVER elevate privacy permissions beyond the host app's
/// local [DiagnosticConfig] or bypass [DiagnosticConfig.hasUserConsent].
class RemotePrivacySettings {
  /// Creates [RemotePrivacySettings].
  const RemotePrivacySettings({
    this.captureRequestBodies = false,
    this.captureResponseBodies = false,
    this.captureHeaders = false,
  });

  final bool captureRequestBodies;
  final bool captureResponseBodies;
  final bool captureHeaders;

  Map<String, dynamic> toJson() => {
    'capture_request_bodies': captureRequestBodies,
    'capture_response_bodies': captureResponseBodies,
    'capture_headers': captureHeaders,
  };

  factory RemotePrivacySettings.fromJson(Map<String, dynamic> json) {
    return RemotePrivacySettings(
      captureRequestBodies: json['capture_request_bodies'] == true,
      captureResponseBodies: json['capture_response_bodies'] == true,
      captureHeaders: json['capture_headers'] == true,
    );
  }
}

/// Remote configuration payload controlling runtime SDK behavior.
class DiagnosticRemoteConfig {
  /// Creates a [DiagnosticRemoteConfig].
  const DiagnosticRemoteConfig({
    this.diagnosticsEnabled = true,
    this.capture = const RemoteCaptureFlags(),
    this.incident = const RemoteIncidentSettings(),
    this.upload = const RemoteUploadSettings(),
    this.storage = const RemoteStorageSettings(),
    this.privacy = const RemotePrivacySettings(),
  });

  final bool diagnosticsEnabled;
  final RemoteCaptureFlags capture;
  final RemoteIncidentSettings incident;
  final RemoteUploadSettings upload;
  final RemoteStorageSettings storage;
  final RemotePrivacySettings privacy;

  /// Applies this remote configuration onto [base] safely.
  ///
  /// Privacy restrictions and user consent in [base] are strictly preserved:
  /// remote configuration cannot enable body/header capture if [base] disabled
  /// it, and cannot enable diagnostics if [base.hasUserConsent] is `false`.
  DiagnosticConfig applyTo(DiagnosticConfig base) {
    return base.copyWith(
      diagnosticsEnabled: base.hasUserConsent
          ? (base.diagnosticsEnabled && diagnosticsEnabled)
          : false,
      enableScreenshotDetection:
          base.enableScreenshotDetection && capture.screenshots,
      enableScreenRecordingDetection:
          base.enableScreenRecordingDetection && capture.recordings,
      enableApiMonitoring: base.enableApiMonitoring && capture.apiLogs,
      enableNavigationTracking:
          base.enableNavigationTracking && capture.navigation,
      enableNetworkMonitoring: base.enableNetworkMonitoring && capture.network,
      enableErrorTracking: base.enableErrorTracking && capture.errors,
      preEventSeconds: incident.preEventSeconds,
      postEventSeconds: incident.postEventSeconds,
      mergeWindowSeconds: incident.mergeWindowSeconds,
      automaticUpload: base.automaticUpload && upload.isAutomatic,
      wifiOnlyUpload: base.wifiOnlyUpload || upload.wifiOnly,
      maxUploadRetries: upload.maxRetries,
      maxStorageMb: storage.maxStorageMb,
      retentionDays: storage.retentionDays,
      // Remote config can only restrict privacy, never loosen it.
      captureRequestBodies:
          base.captureRequestBodies && privacy.captureRequestBodies,
      captureResponseBodies:
          base.captureResponseBodies && privacy.captureResponseBodies,
      captureHeaders: base.captureHeaders && privacy.captureHeaders,
    );
  }

  /// Serializes this remote config to JSON.
  Map<String, dynamic> toJson() => {
    'diagnostics_enabled': diagnosticsEnabled,
    'capture': capture.toJson(),
    'incident': incident.toJson(),
    'upload': upload.toJson(),
    'storage': storage.toJson(),
    'privacy': privacy.toJson(),
  };

  /// Parses a [DiagnosticRemoteConfig] from a JSON map.
  factory DiagnosticRemoteConfig.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> asMap(Object? raw) {
      if (raw is Map<String, dynamic>) {
        return raw;
      }
      if (raw is Map) {
        return raw.map((k, v) => MapEntry(k.toString(), v));
      }
      return const <String, dynamic>{};
    }

    return DiagnosticRemoteConfig(
      diagnosticsEnabled: json['diagnostics_enabled'] != false,
      capture: RemoteCaptureFlags.fromJson(asMap(json['capture'])),
      incident: RemoteIncidentSettings.fromJson(asMap(json['incident'])),
      upload: RemoteUploadSettings.fromJson(asMap(json['upload'])),
      storage: RemoteStorageSettings.fromJson(asMap(json['storage'])),
      privacy: RemotePrivacySettings.fromJson(asMap(json['privacy'])),
    );
  }
}
