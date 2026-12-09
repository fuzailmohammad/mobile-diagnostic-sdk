import 'dart:convert';

import '../utils/timestamp_utils.dart';

/// Represents a discrete diagnostic event recorded by the SDK.
class DiagnosticEvent {
  /// Creates a [DiagnosticEvent].
  const DiagnosticEvent({
    required this.eventId,
    required this.sessionId,
    required this.eventType,
    required this.timestamp,
    this.platform,
    this.route,
    this.isRecording = false,
    this.incidentCorrelationId,
    this.attributes = const <String, dynamic>{},
  });

  /// Unique event identifier.
  final String eventId;

  /// Session identifier active when the event occurred.
  final String sessionId;

  /// Standardized event type (see `DiagnosticEventTypes`).
  final String eventType;

  /// UTC timestamp when the event occurred.
  final DateTime timestamp;

  /// Operating system platform (`android`, `ios`, etc.).
  final String? platform;

  /// Active Flutter route name at the time of the event, if known.
  final String? route;

  /// Whether screen recording was active at the time of the event.
  final bool isRecording;

  /// Optional incident correlation ID associated with this event.
  final String? incidentCorrelationId;

  /// Redacted structured event payload.
  final Map<String, dynamic> attributes;

  /// Creates a copy with updated fields.
  DiagnosticEvent copyWith({
    String? eventId,
    String? sessionId,
    String? eventType,
    DateTime? timestamp,
    String? platform,
    String? route,
    bool? isRecording,
    String? incidentCorrelationId,
    Map<String, dynamic>? attributes,
  }) {
    return DiagnosticEvent(
      eventId: eventId ?? this.eventId,
      sessionId: sessionId ?? this.sessionId,
      eventType: eventType ?? this.eventType,
      timestamp: timestamp ?? this.timestamp,
      platform: platform ?? this.platform,
      route: route ?? this.route,
      isRecording: isRecording ?? this.isRecording,
      incidentCorrelationId:
          incidentCorrelationId ?? this.incidentCorrelationId,
      attributes: attributes ?? this.attributes,
    );
  }

  /// Serializes this event to a JSON map.
  Map<String, dynamic> toJson() => {
    'event_id': eventId,
    'session_id': sessionId,
    'event_type': eventType,
    'timestamp': TimestampUtils.toUtcIso8601(timestamp),
    if (platform != null) 'platform': platform,
    if (route != null) 'route': route,
    'is_recording': isRecording,
    if (incidentCorrelationId != null)
      'incident_correlation_id': incidentCorrelationId,
    if (attributes.isNotEmpty) 'attributes': attributes,
  };

  /// Deserializes a [DiagnosticEvent] from a JSON map.
  factory DiagnosticEvent.fromJson(Map<String, dynamic> json) {
    final rawAttrs = json['attributes'];
    Map<String, dynamic> parsedAttrs = const <String, dynamic>{};
    if (rawAttrs is Map<String, dynamic>) {
      parsedAttrs = rawAttrs;
    } else if (rawAttrs is Map) {
      parsedAttrs = rawAttrs.map((k, v) => MapEntry(k.toString(), v));
    } else if (rawAttrs is String && rawAttrs.isNotEmpty) {
      final decoded = jsonDecode(rawAttrs);
      if (decoded is Map) {
        parsedAttrs = decoded.map((k, v) => MapEntry(k.toString(), v));
      }
    }
    return DiagnosticEvent(
      eventId: json['event_id']?.toString() ?? '',
      sessionId: json['session_id']?.toString() ?? '',
      eventType: json['event_type']?.toString() ?? '',
      timestamp:
          TimestampUtils.tryParseUtc(json['timestamp']?.toString()) ??
          TimestampUtils.nowUtc(),
      platform: json['platform']?.toString(),
      route: json['route']?.toString(),
      isRecording: json['is_recording'] == true,
      incidentCorrelationId: json['incident_correlation_id']?.toString(),
      attributes: parsedAttrs,
    );
  }
}
