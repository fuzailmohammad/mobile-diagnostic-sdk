import 'package:drift/drift.dart';

import 'diagnostic_incidents_table.dart';
import 'diagnostic_sessions_table.dart';

/// Stores sanitized HTTP API request/response logs captured via Dio.
@DataClassName('ApiLogRow')
@TableIndex(
  name: 'idx_api_logs_session_ts',
  columns: {#sessionId, #requestTimestampMs},
)
@TableIndex(name: 'idx_api_logs_ts', columns: {#requestTimestampMs})
class ApiLogs extends Table {
  @override
  String get tableName => 'api_logs';

  TextColumn get logId => text()();
  TextColumn get requestId => text()();
  TextColumn get sessionId => text().references(
    DiagnosticSessions,
    #sessionId,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get method => text()();
  TextColumn get endpoint => text()();
  IntColumn get requestTimestampMs => integer()();
  IntColumn get responseTimestampMs => integer().nullable()();
  IntColumn get durationMs => integer().nullable()();
  IntColumn get statusCode => integer().nullable()();
  TextColumn get requestHeadersJson => text().nullable()();
  TextColumn get responseHeadersJson => text().nullable()();
  TextColumn get requestBody => text().nullable()();
  TextColumn get responseBody => text().nullable()();
  IntColumn get requestSizeBytes => integer().nullable()();
  IntColumn get responseSizeBytes => integer().nullable()();
  TextColumn get errorType => text().nullable()();
  TextColumn get errorMessage => text().nullable()();
  BoolColumn get isCancelled => boolean().withDefault(const Constant(false))();
  BoolColumn get isTimeout => boolean().withDefault(const Constant(false))();
  BoolColumn get isNetworkError =>
      boolean().withDefault(const Constant(false))();
  TextColumn get route => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {logId};
}

/// Stores sanitized Flutter, Dart, and application-reported errors.
@DataClassName('ErrorLogRow')
@TableIndex(
  name: 'idx_error_logs_session_ts',
  columns: {#sessionId, #timestampMs},
)
@TableIndex(name: 'idx_error_logs_ts', columns: {#timestampMs})
class ErrorLogs extends Table {
  @override
  String get tableName => 'error_logs';

  TextColumn get errorId => text()();
  TextColumn get sessionId => text().references(
    DiagnosticSessions,
    #sessionId,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get timestampMs => integer()();
  TextColumn get sourceType => text()();
  TextColumn get errorType => text()();
  TextColumn get message => text()();
  TextColumn get stackTrace => text().nullable()();
  TextColumn get source => text().nullable()();
  TextColumn get route => text().nullable()();
  BoolColumn get isFatal => boolean().withDefault(const Constant(false))();
  TextColumn get metadataJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>> get primaryKey => {errorId};
}

/// Stores screen recording state transitions.
@DataClassName('RecordingEventRow')
@TableIndex(
  name: 'idx_recording_events_session_ts',
  columns: {#sessionId, #timestampMs},
)
@TableIndex(name: 'idx_recording_events_incident', columns: {#incidentId})
class RecordingEvents extends Table {
  @override
  String get tableName => 'recording_events';

  TextColumn get recordingEventId => text()();
  TextColumn get recordingSessionId => text()();
  TextColumn get sessionId => text().references(
    DiagnosticSessions,
    #sessionId,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get eventType => text()();
  IntColumn get timestampMs => integer()();
  TextColumn get platform => text()();
  TextColumn get route => text().nullable()();
  TextColumn get incidentId => text().nullable().references(
    DiagnosticIncidents,
    #incidentId,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get durationSeconds => integer().nullable()();
  TextColumn get detectionMethod => text().nullable()();
  TextColumn get metadataJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>> get primaryKey => {recordingEventId};
}
