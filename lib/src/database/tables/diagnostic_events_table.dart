import 'package:drift/drift.dart';

import 'diagnostic_sessions_table.dart';

/// Stores rolling diagnostic events associated with sessions and incidents.
@DataClassName('DiagnosticEventRow')
@TableIndex(name: 'idx_events_session_ts', columns: {#sessionId, #timestampMs})
@TableIndex(name: 'idx_events_type_ts', columns: {#eventType, #timestampMs})
@TableIndex(name: 'idx_events_ts', columns: {#timestampMs})
class DiagnosticEvents extends Table {
  @override
  String get tableName => 'diagnostic_events';

  TextColumn get eventId => text()();
  TextColumn get sessionId => text().references(
    DiagnosticSessions,
    #sessionId,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get eventType => text()();
  IntColumn get timestampMs => integer()();
  TextColumn get platform => text().nullable()();
  TextColumn get route => text().nullable()();
  BoolColumn get isRecording => boolean().withDefault(const Constant(false))();
  TextColumn get incidentCorrelationId => text().nullable()();
  TextColumn get attributesJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>> get primaryKey => {eventId};
}
