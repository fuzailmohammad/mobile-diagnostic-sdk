import 'package:drift/drift.dart';

/// Stores host application execution sessions.
@DataClassName('DiagnosticSessionRow')
@TableIndex(name: 'idx_sessions_started_at', columns: {#startedAtMs})
class DiagnosticSessions extends Table {
  @override
  String get tableName => 'diagnostic_sessions';

  TextColumn get sessionId => text()();
  TextColumn get applicationId => text()();
  TextColumn get installationId => text()();
  IntColumn get startedAtMs => integer()();
  IntColumn get endedAtMs => integer().nullable()();
  TextColumn get userId => text().nullable()();
  TextColumn get appVersion => text().nullable()();
  TextColumn get buildNumber => text().nullable()();
  TextColumn get platform => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {sessionId};
}
