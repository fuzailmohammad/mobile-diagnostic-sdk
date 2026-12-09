import '../utils/network_utils.dart';
import 'diagnostic_config.dart';
import 'diagnostic_remote_config.dart';

/// Exception thrown when a [DiagnosticConfig] or [DiagnosticRemoteConfig] fails
/// validation.
class DiagnosticConfigValidationException implements Exception {
  /// Creates a [DiagnosticConfigValidationException].
  const DiagnosticConfigValidationException(this.errors);

  /// Human-readable validation failures.
  final List<String> errors;

  @override
  String toString() =>
      'DiagnosticConfigValidationException: ${errors.join('; ')}';
}

/// Result of validating a configuration object.
class ConfigValidationResult {
  /// Creates a [ConfigValidationResult].
  const ConfigValidationResult(this.errors);

  /// Validation error messages. Empty when valid.
  final List<String> errors;

  /// Whether the configuration is valid.
  bool get isValid => errors.isEmpty;
}

/// Validates [DiagnosticConfig] and [DiagnosticRemoteConfig] instances before
/// they are applied by the SDK.
abstract final class DiagnosticConfigValidator {
  /// Validates [config] and returns a [ConfigValidationResult].
  static ConfigValidationResult validate(DiagnosticConfig config) {
    final errors = <String>[];

    if (config.applicationId.trim().isEmpty) {
      errors.add('applicationId must not be empty.');
    }

    final resolvedUploadUrl = config.resolvedUploadUrl;
    if (resolvedUploadUrl != null &&
        !NetworkUtils.isValidUploadEndpoint(
          resolvedUploadUrl,
          allowInsecureLocalhost: config.allowInsecureLocalhostUpload,
        )) {
      errors.add(
        'uploadEndpoint must be a valid HTTPS URL '
        '(or localhost HTTP only when allowInsecureLocalhostUpload is true).',
      );
    }

    if (config.remoteConfigUrl != null &&
        config.remoteConfigUrl!.trim().isNotEmpty &&
        !NetworkUtils.isValidUploadEndpoint(
          config.remoteConfigUrl!,
          allowInsecureLocalhost: config.allowInsecureLocalhostUpload,
        )) {
      errors.add('remoteConfigUrl must be a valid HTTPS URL.');
    }

    if (config.preEventSeconds < 0 || config.preEventSeconds > 86400) {
      errors.add('preEventSeconds must be between 0 and 86400.');
    }
    if (config.postEventSeconds < 0 || config.postEventSeconds > 3600) {
      errors.add('postEventSeconds must be between 0 and 3600.');
    }
    if (config.mergeWindowSeconds < 0 || config.mergeWindowSeconds > 3600) {
      errors.add('mergeWindowSeconds must be between 0 and 3600.');
    }
    if (config.maxRecordingWindowSeconds < 10 ||
        config.maxRecordingWindowSeconds > 86400) {
      errors.add('maxRecordingWindowSeconds must be between 10 and 86400.');
    }
    if (config.maxStorageMb < 5 || config.maxStorageMb > 2048) {
      errors.add('maxStorageMb must be between 5 and 2048 MB.');
    }
    if (config.retentionDays < 1 || config.retentionDays > 365) {
      errors.add('retentionDays must be between 1 and 365.');
    }
    if (config.maxUploadRetries < 0 || config.maxUploadRetries > 20) {
      errors.add('maxUploadRetries must be between 0 and 20.');
    }
    if (config.maxBundleSizeBytes < 1024) {
      errors.add('maxBundleSizeBytes must be at least 1024 bytes.');
    }
    if (config.maxPayloadSizeBytes < 256) {
      errors.add('maxPayloadSizeBytes must be at least 256 bytes.');
    }
    if (config.maxStackTraceLength < 256) {
      errors.add('maxStackTraceLength must be at least 256 characters.');
    }
    if (config.connectTimeout <= Duration.zero ||
        config.receiveTimeout <= Duration.zero ||
        config.sendTimeout <= Duration.zero) {
      errors.add('HTTP timeouts must be positive durations.');
    }

    return ConfigValidationResult(errors);
  }

  /// Validates [config] and throws [DiagnosticConfigValidationException] if invalid.
  static void assertValid(DiagnosticConfig config) {
    final result = validate(config);
    if (!result.isValid) {
      throw DiagnosticConfigValidationException(result.errors);
    }
  }

  /// Validates [remote] before merging with local configuration.
  static ConfigValidationResult validateRemote(DiagnosticRemoteConfig remote) {
    final errors = <String>[];

    if (remote.incident.preEventSeconds < 0 ||
        remote.incident.preEventSeconds > 86400) {
      errors.add('remote.incident.pre_event_seconds must be 0..86400.');
    }
    if (remote.incident.postEventSeconds < 0 ||
        remote.incident.postEventSeconds > 3600) {
      errors.add('remote.incident.post_event_seconds must be 0..3600.');
    }
    if (remote.incident.mergeWindowSeconds < 0 ||
        remote.incident.mergeWindowSeconds > 3600) {
      errors.add('remote.incident.merge_window_seconds must be 0..3600.');
    }
    final mode = remote.upload.mode.toLowerCase();
    if (mode != 'automatic' && mode != 'manual') {
      errors.add('remote.upload.mode must be "automatic" or "manual".');
    }
    if (remote.upload.maxRetries < 0 || remote.upload.maxRetries > 20) {
      errors.add('remote.upload.max_retries must be 0..20.');
    }
    if (remote.storage.maxStorageMb < 5 || remote.storage.maxStorageMb > 2048) {
      errors.add('remote.storage.max_storage_mb must be 5..2048.');
    }
    if (remote.storage.retentionDays < 1 ||
        remote.storage.retentionDays > 365) {
      errors.add('remote.storage.retention_days must be 1..365.');
    }

    return ConfigValidationResult(errors);
  }
}
