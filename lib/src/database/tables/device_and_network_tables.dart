import 'package:drift/drift.dart';

import 'diagnostic_sessions_table.dart';

/// Stores device hardware/OS telemetry snapshots.
@DataClassName('DeviceSnapshotRow')
@TableIndex(name: 'idx_device_snapshots_captured', columns: {#capturedAtMs})
class DeviceSnapshots extends Table {
  @override
  String get tableName => 'device_snapshots';

  TextColumn get snapshotId => text()();
  IntColumn get capturedAtMs => integer()();
  TextColumn get installationId => text()();
  TextColumn get platform => text()();
  TextColumn get osName => text()();
  TextColumn get osVersion => text()();
  TextColumn get manufacturer => text()();
  TextColumn get model => text()();
  TextColumn get modelIdentifier => text().nullable()();
  TextColumn get deviceName => text().nullable()();
  IntColumn get sdkVersion => integer().nullable()();
  TextColumn get appVersion => text().nullable()();
  TextColumn get buildNumber => text().nullable()();
  TextColumn get packageIdentifier => text().nullable()();
  TextColumn get architecture => text().nullable()();
  IntColumn get screenWidthPx => integer().nullable()();
  IntColumn get screenHeightPx => integer().nullable()();
  RealColumn get screenDensity => real().nullable()();
  TextColumn get locale => text().nullable()();
  TextColumn get timeZone => text().nullable()();
  BoolColumn get isPhysicalDevice =>
      boolean().withDefault(const Constant(true))();
  IntColumn get batteryLevel => integer().nullable()();
  IntColumn get availableStorageBytes => integer().nullable()();
  IntColumn get availableMemoryBytes => integer().nullable()();
  IntColumn get totalMemoryBytes => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {snapshotId};
}

/// Stores network connectivity and internet reachability transitions.
@DataClassName('NetworkLogRow')
@TableIndex(name: 'idx_network_session_ts', columns: {#sessionId, #timestampMs})
@TableIndex(name: 'idx_network_ts', columns: {#timestampMs})
class NetworkLogs extends Table {
  @override
  String get tableName => 'network_logs';

  TextColumn get logId => text()();
  TextColumn get sessionId => text().references(
    DiagnosticSessions,
    #sessionId,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get timestampMs => integer()();
  TextColumn get eventType => text()();
  TextColumn get connectionType => text()();
  BoolColumn get isConnected => boolean()();
  BoolColumn get hasInternetReachability => boolean()();
  TextColumn get availableTransportsJson =>
      text().withDefault(const Constant('[]'))();
  IntColumn get reachabilityLatencyMs => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {logId};
}
