import '../utils/timestamp_utils.dart';

/// Recording event state emitted when screen capture starts or stops.
enum RecordingEventType { started, stopped, interrupted }

/// Represents a screen recording state transition event.
class RecordingEventModel {
  /// Creates a [RecordingEventModel].
  const RecordingEventModel({
    required this.recordingEventId,
    required this.recordingSessionId,
    required this.sessionId,
    required this.eventType,
    required this.timestamp,
    required this.platform,
    this.route,
    this.incidentId,
    this.durationSeconds,
    this.detectionMethod,
    this.metadata = const <String, dynamic>{},
  });

  /// Unique recording event identifier.
  final String recordingEventId;

  /// Identifier grouping a recording start and stop pair.
  final String recordingSessionId;

  /// Active diagnostic session identifier.
  final String sessionId;

  /// Transition type (`started`, `stopped`, `interrupted`).
  final RecordingEventType eventType;

  /// UTC timestamp of the recording transition.
  final DateTime timestamp;

  /// Operating system platform (`android`, `ios`).
  final String platform;

  /// Active Flutter route at the time of the transition.
  final String? route;

  /// Associated incident identifier, if assigned.
  final String? incidentId;

  /// Elapsed recording duration in seconds (for stop/interrupted events).
  final int? durationSeconds;

  /// Native platform API or mechanism used to detect the state change.
  final String? detectionMethod;

  /// Additional non-sensitive metadata (e.g. Android API level or iOS scene info).
  final Map<String, dynamic> metadata;

  /// Creates a copy with updated fields.
  RecordingEventModel copyWith({
    String? recordingEventId,
    String? recordingSessionId,
    String? sessionId,
    RecordingEventType? eventType,
    DateTime? timestamp,
    String? platform,
    String? route,
    String? incidentId,
    int? durationSeconds,
    String? detectionMethod,
    Map<String, dynamic>? metadata,
  }) {
    return RecordingEventModel(
      recordingEventId: recordingEventId ?? this.recordingEventId,
      recordingSessionId: recordingSessionId ?? this.recordingSessionId,
      sessionId: sessionId ?? this.sessionId,
      eventType: eventType ?? this.eventType,
      timestamp: timestamp ?? this.timestamp,
      platform: platform ?? this.platform,
      route: route ?? this.route,
      incidentId: incidentId ?? this.incidentId,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      detectionMethod: detectionMethod ?? this.detectionMethod,
      metadata: metadata ?? this.metadata,
    );
  }

  /// Serializes this recording event to JSON.
  Map<String, dynamic> toJson() => {
    'recording_event_id': recordingEventId,
    'recording_session_id': recordingSessionId,
    'session_id': sessionId,
    'event_type': eventType.name,
    'timestamp': TimestampUtils.toUtcIso8601(timestamp),
    'platform': platform,
    if (route != null) 'route': route,
    if (incidentId != null) 'incident_id': incidentId,
    if (durationSeconds != null) 'duration_seconds': durationSeconds,
    if (detectionMethod != null) 'detection_method': detectionMethod,
    if (metadata.isNotEmpty) 'metadata': metadata,
  };

  /// Deserializes a [RecordingEventModel] from JSON.
  factory RecordingEventModel.fromJson(Map<String, dynamic> json) {
    return RecordingEventModel(
      recordingEventId: json['recording_event_id']?.toString() ?? '',
      recordingSessionId: json['recording_session_id']?.toString() ?? '',
      sessionId: json['session_id']?.toString() ?? '',
      eventType: RecordingEventType.values.firstWhere(
        (e) => e.name == json['event_type'],
        orElse: () => RecordingEventType.started,
      ),
      timestamp:
          TimestampUtils.tryParseUtc(json['timestamp']?.toString()) ??
          TimestampUtils.nowUtc(),
      platform: json['platform']?.toString() ?? 'unknown',
      route: json['route']?.toString(),
      incidentId: json['incident_id']?.toString(),
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
      detectionMethod: json['detection_method']?.toString(),
      metadata: json['metadata'] is Map
          ? Map<String, dynamic>.from(json['metadata'] as Map)
          : const <String, dynamic>{},
    );
  }
}
