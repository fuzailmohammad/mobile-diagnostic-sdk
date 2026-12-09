import 'package:drift/drift.dart';

import 'device_and_network_tables.dart';
import 'diagnostic_events_table.dart';
import 'diagnostic_sessions_table.dart';

/// Stores captured diagnostic incidents and bundle upload metadata.
@DataClassName('DiagnosticIncidentRow')
@TableIndex(
  name: 'idx_incidents_session_ts',
  columns: {#sessionId, #triggerTimestampMs},
)
@TableIndex(name: 'idx_incidents_upload_status', columns: {#uploadStatus})
@TableIndex(name: 'idx_incidents_trigger_ts', columns: {#triggerTimestampMs})
class DiagnosticIncidents extends Table {
  @override
  String get tableName => 'diagnostic_incidents';

  TextColumn get incidentId => text()();
  TextColumn get sessionId => text().references(
    DiagnosticSessions,
    #sessionId,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get applicationId => text()();
  TextColumn get triggerType => text()();
  IntColumn get triggerTimestampMs => integer()();
  IntColumn get windowStartMs => integer()();
  IntColumn get windowEndMs => integer()();
  TextColumn get status => text()();
  TextColumn get uploadStatus => text()();
  TextColumn get correlationId => text().nullable()();
  TextColumn get route => text().nullable()();
  TextColumn get deviceSnapshotId => text().nullable().references(
    DeviceSnapshots,
    #snapshotId,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get networkSnapshotId => text().nullable().references(
    NetworkLogs,
    #logId,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get bundlePath => text().nullable()();
  TextColumn get bundleChecksumSha256 => text().nullable()();
  IntColumn get bundleSizeBytes => integer().nullable()();
  IntColumn get uploadAttempts => integer().withDefault(const Constant(0))();
  TextColumn get lastUploadError => text().nullable()();
  IntColumn get uploadedAtMs => integer().nullable()();
  IntColumn get mergedTriggerCount =>
      integer().withDefault(const Constant(1))();
  TextColumn get metadataJson => text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>> get primaryKey => {incidentId};
}

/// Many-to-many link associating diagnostic events with one or more incidents
/// without duplicating rows in `diagnostic_events`.
@DataClassName('IncidentEventLinkRow')
@TableIndex(name: 'idx_incident_event_links_event', columns: {#eventId})
class IncidentEventLinks extends Table {
  @override
  String get tableName => 'incident_event_links';

  TextColumn get incidentId => text().references(
    DiagnosticIncidents,
    #incidentId,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get eventId => text().references(
    DiagnosticEvents,
    #eventId,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get linkedAtMs => integer()();

  @override
  Set<Column<Object>> get primaryKey => {incidentId, eventId};
}
