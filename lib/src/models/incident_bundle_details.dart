import 'api_log_model.dart';
import 'device_info_model.dart';
import 'diagnostic_event.dart';
import 'diagnostic_incident.dart';
import 'error_log_model.dart';
import 'network_info_model.dart';
import 'recording_event_model.dart';

/// Complete diagnostic record set associated with a [DiagnosticIncident].
class IncidentBundleDetails {
  /// Creates an [IncidentBundleDetails].
  const IncidentBundleDetails({
    required this.incident,
    this.deviceSnapshot,
    this.events = const <DiagnosticEvent>[],
    this.apiLogs = const <ApiLogModel>[],
    this.networkLogs = const <NetworkInfoModel>[],
    this.errorLogs = const <ErrorLogModel>[],
    this.recordingEvents = const <RecordingEventModel>[],
  });

  /// Incident summary metadata.
  final DiagnosticIncident incident;

  /// Device snapshot captured when the incident was opened.
  final DeviceInfoModel? deviceSnapshot;

  /// Correlated diagnostic events in chronological order.
  final List<DiagnosticEvent> events;

  /// Correlated sanitized API call logs.
  final List<ApiLogModel> apiLogs;

  /// Correlated network connectivity logs.
  final List<NetworkInfoModel> networkLogs;

  /// Correlated error logs.
  final List<ErrorLogModel> errorLogs;

  /// Correlated recording state events.
  final List<RecordingEventModel> recordingEvents;

  /// Serializes the full incident details to JSON.
  Map<String, dynamic> toJson() => {
    'incident': incident.toJson(),
    if (deviceSnapshot != null) 'device_snapshot': deviceSnapshot!.toJson(),
    'events': events.map((e) => e.toJson()).toList(growable: false),
    'api_logs': apiLogs.map((e) => e.toJson()).toList(growable: false),
    'network_logs': networkLogs.map((e) => e.toJson()).toList(growable: false),
    'error_logs': errorLogs.map((e) => e.toJson()).toList(growable: false),
    'recording_events': recordingEvents
        .map((e) => e.toJson())
        .toList(growable: false),
  };
}
