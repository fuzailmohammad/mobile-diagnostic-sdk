import 'package:drift/drift.dart';

import 'diagnostic_incidents_table.dart';

/// Persistent upload queue entries tracking retry schedule and status.
@DataClassName('UploadQueueRow')
@TableIndex(
  name: 'idx_upload_queue_status_next',
  columns: {#status, #nextAttemptAtMs},
)
@TableIndex(name: 'idx_upload_queue_incident', columns: {#incidentId})
class UploadQueue extends Table {
  @override
  String get tableName => 'upload_queue';

  TextColumn get queueId => text()();
  TextColumn get incidentId => text().references(
    DiagnosticIncidents,
    #incidentId,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get bundlePath => text()();
  TextColumn get idempotencyKey => text()();
  TextColumn get status => text()();
  IntColumn get attemptCount => integer().withDefault(const Constant(0))();
  IntColumn get maxRetries => integer().withDefault(const Constant(5))();
  IntColumn get createdAtMs => integer()();
  IntColumn get updatedAtMs => integer()();
  IntColumn get nextAttemptAtMs => integer()();
  TextColumn get lastError => text().nullable()();
  IntColumn get lastHttpStatus => integer().nullable()();
  TextColumn get remoteReferenceId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {queueId};
}

/// Stores validated configuration snapshots and remote config cache metadata.
@DataClassName('DiagnosticConfigurationRow')
class DiagnosticConfigurations extends Table {
  @override
  String get tableName => 'diagnostic_configurations';

  TextColumn get configKey => text()();
  TextColumn get configJson => text()();
  IntColumn get updatedAtMs => integer()();
  TextColumn get source => text().withDefault(const Constant('local'))();

  @override
  Set<Column<Object>> get primaryKey => {configKey};
}
