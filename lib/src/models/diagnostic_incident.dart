import '../utils/timestamp_utils.dart';

/// Trigger source that initiated a diagnostic incident.
enum IncidentTriggerType { screenshot, screenRecording, manual, error }

/// Lifecycle state of an incident's collection window.
enum IncidentLifecycleStatus {
  collecting,
  finalized,
  bundleReady,
  uploaded,
  failed,
}

/// Upload delivery state of an incident bundle.
enum IncidentUploadStatus {
  pending,
  queued,
  uploading,
  uploaded,
  failed,
  cancelled,
}

/// Represents a captured diagnostic incident covering a pre- and post-trigger
/// time window.
class DiagnosticIncident {
  /// Creates a [DiagnosticIncident].
  const DiagnosticIncident({
    required this.incidentId,
    required this.sessionId,
    required this.applicationId,
    required this.triggerType,
    required this.triggerTimestamp,
    required this.windowStart,
    required this.windowEnd,
    required this.status,
    required this.uploadStatus,
    this.correlationId,
    this.route,
    this.deviceSnapshotId,
    this.networkSnapshotId,
    this.bundlePath,
    this.bundleChecksumSha256,
    this.bundleSizeBytes,
    this.uploadAttempts = 0,
    this.lastUploadError,
    this.uploadedAt,
    this.mergedTriggerCount = 1,
    this.metadata = const <String, dynamic>{},
  });

  /// Unique incident identifier.
  final String incidentId;

  /// Session ID during which the incident was triggered.
  final String sessionId;

  /// Application identifier configured on the SDK.
  final String applicationId;

  /// Trigger type (`screenshot`, `screenRecording`, `manual`, `error`).
  final IncidentTriggerType triggerType;

  /// UTC timestamp of the trigger event.
  final DateTime triggerTimestamp;

  /// Start of the diagnostic collection window (UTC).
  final DateTime windowStart;

  /// End of the diagnostic collection window (UTC).
  final DateTime windowEnd;

  /// Lifecycle status of incident collection and bundling.
  final IncidentLifecycleStatus status;

  /// Upload status of the incident ZIP bundle.
  final IncidentUploadStatus uploadStatus;

  /// Correlation ID linking related triggers or recording windows.
  final String? correlationId;

  /// Active Flutter route when the incident was triggered.
  final String? route;

  /// ID of the device snapshot captured for this incident.
  final String? deviceSnapshotId;

  /// ID of the network snapshot captured for this incident.
  final String? networkSnapshotId;

  /// Local path to the generated ZIP bundle, if available.
  final String? bundlePath;

  /// SHA-256 hex digest of the generated ZIP bundle.
  final String? bundleChecksumSha256;

  /// Size of the generated ZIP bundle in bytes.
  final int? bundleSizeBytes;

  /// Number of upload attempts performed so far.
  final int uploadAttempts;

  /// Last upload error message, if an attempt failed.
  final String? lastUploadError;

  /// UTC timestamp when upload succeeded and was acknowledged.
  final DateTime? uploadedAt;

  /// Number of merged trigger events consolidated into this incident.
  final int mergedTriggerCount;

  /// Additional redacted metadata associated with the incident.
  final Map<String, dynamic> metadata;

  /// Returns a copy with updated fields.
  DiagnosticIncident copyWith({
    String? incidentId,
    String? sessionId,
    String? applicationId,
    IncidentTriggerType? triggerType,
    DateTime? triggerTimestamp,
    DateTime? windowStart,
    DateTime? windowEnd,
    IncidentLifecycleStatus? status,
    IncidentUploadStatus? uploadStatus,
    String? correlationId,
    String? route,
    String? deviceSnapshotId,
    String? networkSnapshotId,
    String? bundlePath,
    String? bundleChecksumSha256,
    int? bundleSizeBytes,
    int? uploadAttempts,
    String? lastUploadError,
    DateTime? uploadedAt,
    int? mergedTriggerCount,
    Map<String, dynamic>? metadata,
  }) {
    return DiagnosticIncident(
      incidentId: incidentId ?? this.incidentId,
      sessionId: sessionId ?? this.sessionId,
      applicationId: applicationId ?? this.applicationId,
      triggerType: triggerType ?? this.triggerType,
      triggerTimestamp: triggerTimestamp ?? this.triggerTimestamp,
      windowStart: windowStart ?? this.windowStart,
      windowEnd: windowEnd ?? this.windowEnd,
      status: status ?? this.status,
      uploadStatus: uploadStatus ?? this.uploadStatus,
      correlationId: correlationId ?? this.correlationId,
      route: route ?? this.route,
      deviceSnapshotId: deviceSnapshotId ?? this.deviceSnapshotId,
      networkSnapshotId: networkSnapshotId ?? this.networkSnapshotId,
      bundlePath: bundlePath ?? this.bundlePath,
      bundleChecksumSha256: bundleChecksumSha256 ?? this.bundleChecksumSha256,
      bundleSizeBytes: bundleSizeBytes ?? this.bundleSizeBytes,
      uploadAttempts: uploadAttempts ?? this.uploadAttempts,
      lastUploadError: lastUploadError ?? this.lastUploadError,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      mergedTriggerCount: mergedTriggerCount ?? this.mergedTriggerCount,
      metadata: metadata ?? this.metadata,
    );
  }

  /// Serializes this incident to a JSON map.
  Map<String, dynamic> toJson() => {
    'incident_id': incidentId,
    'session_id': sessionId,
    'application_id': applicationId,
    'trigger_type': triggerType.name,
    'trigger_timestamp': TimestampUtils.toUtcIso8601(triggerTimestamp),
    'window_start': TimestampUtils.toUtcIso8601(windowStart),
    'window_end': TimestampUtils.toUtcIso8601(windowEnd),
    'status': status.name,
    'upload_status': uploadStatus.name,
    if (correlationId != null) 'correlation_id': correlationId,
    if (route != null) 'route': route,
    if (deviceSnapshotId != null) 'device_snapshot_id': deviceSnapshotId,
    if (networkSnapshotId != null) 'network_snapshot_id': networkSnapshotId,
    if (bundlePath != null) 'bundle_path': bundlePath,
    if (bundleChecksumSha256 != null)
      'bundle_checksum_sha256': bundleChecksumSha256,
    if (bundleSizeBytes != null) 'bundle_size_bytes': bundleSizeBytes,
    'upload_attempts': uploadAttempts,
    if (lastUploadError != null) 'last_upload_error': lastUploadError,
    if (uploadedAt != null)
      'uploaded_at': TimestampUtils.toUtcIso8601(uploadedAt!),
    'merged_trigger_count': mergedTriggerCount,
    if (metadata.isNotEmpty) 'metadata': metadata,
  };

  /// Deserializes a [DiagnosticIncident] from a JSON map.
  factory DiagnosticIncident.fromJson(Map<String, dynamic> json) {
    return DiagnosticIncident(
      incidentId: json['incident_id']?.toString() ?? '',
      sessionId: json['session_id']?.toString() ?? '',
      applicationId: json['application_id']?.toString() ?? '',
      triggerType: IncidentTriggerType.values.firstWhere(
        (e) => e.name == json['trigger_type'],
        orElse: () => IncidentTriggerType.manual,
      ),
      triggerTimestamp:
          TimestampUtils.tryParseUtc(json['trigger_timestamp']?.toString()) ??
          TimestampUtils.nowUtc(),
      windowStart:
          TimestampUtils.tryParseUtc(json['window_start']?.toString()) ??
          TimestampUtils.nowUtc(),
      windowEnd:
          TimestampUtils.tryParseUtc(json['window_end']?.toString()) ??
          TimestampUtils.nowUtc(),
      status: IncidentLifecycleStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => IncidentLifecycleStatus.collecting,
      ),
      uploadStatus: IncidentUploadStatus.values.firstWhere(
        (e) => e.name == json['upload_status'],
        orElse: () => IncidentUploadStatus.pending,
      ),
      correlationId: json['correlation_id']?.toString(),
      route: json['route']?.toString(),
      deviceSnapshotId: json['device_snapshot_id']?.toString(),
      networkSnapshotId: json['network_snapshot_id']?.toString(),
      bundlePath: json['bundle_path']?.toString(),
      bundleChecksumSha256: json['bundle_checksum_sha256']?.toString(),
      bundleSizeBytes: (json['bundle_size_bytes'] as num?)?.toInt(),
      uploadAttempts: (json['upload_attempts'] as num?)?.toInt() ?? 0,
      lastUploadError: json['last_upload_error']?.toString(),
      uploadedAt: TimestampUtils.tryParseUtc(json['uploaded_at']?.toString()),
      mergedTriggerCount: (json['merged_trigger_count'] as num?)?.toInt() ?? 1,
      metadata: json['metadata'] is Map
          ? Map<String, dynamic>.from(json['metadata'] as Map)
          : const <String, dynamic>{},
    );
  }
}
