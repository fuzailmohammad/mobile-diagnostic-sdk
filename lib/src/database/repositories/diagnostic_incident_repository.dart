import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;

import '../../models/diagnostic_incident.dart';
import '../../models/incident_bundle_details.dart';
import '../../utils/timestamp_utils.dart';
import '../diagnostic_database.dart';
import 'diagnostic_event_repository.dart';
import 'diagnostic_telemetry_repository.dart';

/// Repository managing [DiagnosticIncident] lifecycle, querying, and
/// privacy-respecting retention cleanup.
class DiagnosticIncidentRepository {
  /// Creates a [DiagnosticIncidentRepository].
  DiagnosticIncidentRepository(this._db, this._eventRepo, this._telemetryRepo);

  final DiagnosticDatabase _db;
  final DiagnosticEventRepository _eventRepo;
  final DiagnosticTelemetryRepository _telemetryRepo;

  /// Inserts or updates [incident].
  Future<void> upsertIncident(DiagnosticIncident incident) async {
    await _db
        .into(_db.diagnosticIncidents)
        .insertOnConflictUpdate(
          DiagnosticIncidentsCompanion.insert(
            incidentId: incident.incidentId,
            sessionId: incident.sessionId,
            applicationId: incident.applicationId,
            triggerType: incident.triggerType.name,
            triggerTimestampMs: TimestampUtils.toUtcMillis(
              incident.triggerTimestamp,
            ),
            windowStartMs: TimestampUtils.toUtcMillis(incident.windowStart),
            windowEndMs: TimestampUtils.toUtcMillis(incident.windowEnd),
            status: incident.status.name,
            uploadStatus: incident.uploadStatus.name,
            correlationId: Value(incident.correlationId),
            route: Value(incident.route),
            deviceSnapshotId: Value(incident.deviceSnapshotId),
            networkSnapshotId: Value(incident.networkSnapshotId),
            bundlePath: Value(incident.bundlePath),
            bundleChecksumSha256: Value(incident.bundleChecksumSha256),
            bundleSizeBytes: Value(incident.bundleSizeBytes),
            uploadAttempts: Value(incident.uploadAttempts),
            lastUploadError: Value(incident.lastUploadError),
            uploadedAtMs: Value(
              incident.uploadedAt != null
                  ? TimestampUtils.toUtcMillis(incident.uploadedAt!)
                  : null,
            ),
            mergedTriggerCount: Value(incident.mergedTriggerCount),
            metadataJson: Value(jsonEncode(incident.metadata)),
          ),
        );
  }

  /// Fetches a single incident by ID.
  Future<DiagnosticIncident?> getIncident(String incidentId) async {
    final row = await (_db.select(
      _db.diagnosticIncidents,
    )..where((t) => t.incidentId.equals(incidentId))).getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }

  /// Lists incidents ordered newest-first, optionally filtered by status or session.
  Future<List<DiagnosticIncident>> listIncidents({
    String? sessionId,
    IncidentLifecycleStatus? status,
    IncidentUploadStatus? uploadStatus,
    int limit = 100,
    int offset = 0,
  }) async {
    final query = _db.select(_db.diagnosticIncidents);
    if (sessionId != null) {
      query.where((t) => t.sessionId.equals(sessionId));
    }
    if (status != null) {
      query.where((t) => t.status.equals(status.name));
    }
    if (uploadStatus != null) {
      query.where((t) => t.uploadStatus.equals(uploadStatus.name));
    }
    query
      ..orderBy([(t) => OrderingTerm.desc(t.triggerTimestampMs)])
      ..limit(limit, offset: offset);

    final rows = await query.get();
    return rows.map(_mapRow).toList(growable: false);
  }

  /// Returns incidents still in `collecting` status (e.g., interrupted by app kill).
  Future<List<DiagnosticIncident>> getCollectingIncidents() {
    return listIncidents(status: IncidentLifecycleStatus.collecting);
  }

  /// Returns incidents interrupted mid-lifecycle (`collecting`, `finalized`, or
  /// `bundleReady` without having been queued for upload yet).
  Future<List<DiagnosticIncident>> getInterruptedIncidents() async {
    final rows =
        await (_db.select(_db.diagnosticIncidents)
              ..where(
                (t) =>
                    t.status.isIn(<String>[
                      IncidentLifecycleStatus.collecting.name,
                      IncidentLifecycleStatus.finalized.name,
                    ]) |
                    (t.status.equals(IncidentLifecycleStatus.bundleReady.name) &
                        t.uploadStatus.equals(
                          IncidentUploadStatus.pending.name,
                        )),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.triggerTimestampMs)]))
            .get();
    return rows.map(_mapRow).toList(growable: false);
  }

  /// Assembles the full [IncidentBundleDetails] for [incidentId].
  Future<IncidentBundleDetails?> getIncidentDetails(String incidentId) async {
    final incident = await getIncident(incidentId);
    if (incident == null) {
      return null;
    }

    final linkedEvents = await _eventRepo.queryEvents(incidentId: incidentId);
    final windowEvents = linkedEvents.isNotEmpty
        ? linkedEvents
        : await _eventRepo.queryEvents(
            from: incident.windowStart,
            to: incident.windowEnd,
          );

    final deviceSnapshot = incident.deviceSnapshotId != null
        ? await _telemetryRepo.getDeviceSnapshot(incident.deviceSnapshotId!)
        : null;
    final apiLogs = await _telemetryRepo.getApiLogsInWindow(
      incident.windowStart,
      incident.windowEnd,
    );
    final networkLogs = await _telemetryRepo.getNetworkLogsInWindow(
      incident.windowStart,
      incident.windowEnd,
    );
    final errorLogs = await _telemetryRepo.getErrorLogsInWindow(
      incident.windowStart,
      incident.windowEnd,
    );
    final recordingEvents = await _telemetryRepo.getRecordingEventsForIncident(
      incidentId: incident.incidentId,
      from: incident.windowStart,
      to: incident.windowEnd,
    );

    return IncidentBundleDetails(
      incident: incident,
      deviceSnapshot: deviceSnapshot,
      events: windowEvents,
      apiLogs: apiLogs,
      networkLogs: networkLogs,
      errorLogs: errorLogs,
      recordingEvents: recordingEvents,
    );
  }

  /// Performs automatic retention cleanup while NEVER deleting unuploaded
  /// incidents or active collecting incidents.
  Future<int> cleanupRetention({
    required int retentionDays,
    required int maxStorageMb,
  }) async {
    final cutoff = TimestampUtils.nowUtc().subtract(
      Duration(days: retentionDays),
    );
    final cutoffMs = TimestampUtils.toUtcMillis(cutoff);

    return _db.transaction(() async {
      var deletedCount = 0;

      // 1. Delete uploaded, cancelled, and retry-exhausted failed incidents
      //    older than retentionDays. Queued/pending/uploading incidents are preserved.
      final staleIncidents =
          await (_db.select(_db.diagnosticIncidents)..where(
                (t) =>
                    t.triggerTimestampMs.isSmallerThanValue(cutoffMs) &
                    t.uploadStatus.isIn(<String>[
                      IncidentUploadStatus.uploaded.name,
                      IncidentUploadStatus.cancelled.name,
                      IncidentUploadStatus.failed.name,
                    ]),
              ))
              .get();

      for (final inc in staleIncidents) {
        if (inc.bundlePath != null) {
          final f = File(inc.bundlePath!);
          if (await f.exists()) {
            try {
              await f.delete();
            } catch (_) {}
          }
        }
        deletedCount += await (_db.delete(
          _db.diagnosticIncidents,
        )..where((t) => t.incidentId.equals(inc.incidentId))).go();
      }

      // 2. Clean old rolling events/logs older than retention cutoff that are
      //    not referenced by any unuploaded incident.
      final activeWindowBounds = await _db
          .customSelect(
            "SELECT MIN(window_start_ms) AS min_start FROM diagnostic_incidents WHERE upload_status NOT IN ('uploaded', 'cancelled');",
          )
          .getSingleOrNull();
      final protectedStartMs = (activeWindowBounds?.data['min_start'] as num?)
          ?.toInt();

      final safeCutoffMs =
          protectedStartMs != null && protectedStartMs < cutoffMs
          ? protectedStartMs
          : cutoffMs;

      deletedCount +=
          await (_db.delete(_db.diagnosticEvents)..where(
                (t) =>
                    t.timestampMs.isSmallerThanValue(safeCutoffMs) &
                    t.eventId.isNotInQuery(
                      _db.selectOnly(_db.incidentEventLinks)
                        ..addColumns([_db.incidentEventLinks.eventId]),
                    ),
              ))
              .go();

      deletedCount +=
          await (_db.delete(_db.apiLogs)..where(
                (t) => t.requestTimestampMs.isSmallerThanValue(safeCutoffMs),
              ))
              .go();

      deletedCount += await (_db.delete(
        _db.networkLogs,
      )..where((t) => t.timestampMs.isSmallerThanValue(safeCutoffMs))).go();

      deletedCount += await (_db.delete(
        _db.errorLogs,
      )..where((t) => t.timestampMs.isSmallerThanValue(safeCutoffMs))).go();

      // 3. Enforce maxStorageMb by purging oldest ALREADY-UPLOADED incidents if
      //    total disk usage exceeds budget. Unuploaded incidents are preserved.
      final maxBytes = maxStorageMb * 1024 * 1024;
      var currentBytes = await _db.calculateStorageSizeBytes();
      if (currentBytes > maxBytes) {
        final uploadedOldest =
            await (_db.select(_db.diagnosticIncidents)
                  ..where(
                    (t) => t.uploadStatus.equals(
                      IncidentUploadStatus.uploaded.name,
                    ),
                  )
                  ..orderBy([(t) => OrderingTerm.asc(t.triggerTimestampMs)]))
                .get();

        for (final inc in uploadedOldest) {
          if (currentBytes <= maxBytes) break;
          if (inc.bundlePath != null) {
            final f = File(inc.bundlePath!);
            if (await f.exists()) {
              try {
                final len = await f.length();
                await f.delete();
                currentBytes -= len;
              } catch (_) {}
            }
          }
          deletedCount += await (_db.delete(
            _db.diagnosticIncidents,
          )..where((t) => t.incidentId.equals(inc.incidentId))).go();
        }
      }

      // 4. Sweep orphaned temporary *.tmp.zip staging files left behind by
      //    abrupt process termination.
      if (_db.databasePath != null) {
        final bundlesDir = Directory(
          p.join(File(_db.databasePath!).parent.path, 'bundles'),
        );
        if (await bundlesDir.exists()) {
          final tempCutoff = TimestampUtils.nowUtc().subtract(
            const Duration(hours: 1),
          );
          await for (final entity in bundlesDir.list(followLinks: false)) {
            if (entity is File && entity.path.endsWith('.tmp.zip')) {
              try {
                final stat = await entity.stat();
                if (stat.modified.toUtc().isBefore(tempCutoff)) {
                  await entity.delete();
                  deletedCount++;
                }
              } catch (_) {}
            }
          }
        }
      }

      return deletedCount;
    });
  }

  /// Explicitly deletes all diagnostic data when requested by user/app
  /// privacy deletion API.
  Future<void> deleteAllData() async {
    final incidents = await _db.select(_db.diagnosticIncidents).get();
    for (final inc in incidents) {
      if (inc.bundlePath != null) {
        final f = File(inc.bundlePath!);
        if (await f.exists()) {
          try {
            await f.delete();
          } catch (_) {}
        }
      }
    }
    await _db.transaction(() async {
      await _db.delete(_db.uploadQueue).go();
      await _db.delete(_db.incidentEventLinks).go();
      await _db.delete(_db.recordingEvents).go();
      await _db.delete(_db.diagnosticIncidents).go();
      await _db.delete(_db.diagnosticEvents).go();
      await _db.delete(_db.apiLogs).go();
      await _db.delete(_db.networkLogs).go();
      await _db.delete(_db.errorLogs).go();
      await _db.delete(_db.deviceSnapshots).go();
      await _db.delete(_db.diagnosticSessions).go();
    });
  }

  DiagnosticIncident _mapRow(DiagnosticIncidentRow row) {
    Map<String, dynamic> meta = const <String, dynamic>{};
    if (row.metadataJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(row.metadataJson);
        if (decoded is Map) {
          meta = decoded.map((k, v) => MapEntry(k.toString(), v));
        }
      } catch (_) {}
    }

    return DiagnosticIncident(
      incidentId: row.incidentId,
      sessionId: row.sessionId,
      applicationId: row.applicationId,
      triggerType: IncidentTriggerType.values.firstWhere(
        (e) => e.name == row.triggerType,
        orElse: () => IncidentTriggerType.manual,
      ),
      triggerTimestamp: TimestampUtils.fromUtcMillis(row.triggerTimestampMs),
      windowStart: TimestampUtils.fromUtcMillis(row.windowStartMs),
      windowEnd: TimestampUtils.fromUtcMillis(row.windowEndMs),
      status: IncidentLifecycleStatus.values.firstWhere(
        (e) => e.name == row.status,
        orElse: () => IncidentLifecycleStatus.collecting,
      ),
      uploadStatus: IncidentUploadStatus.values.firstWhere(
        (e) => e.name == row.uploadStatus,
        orElse: () => IncidentUploadStatus.pending,
      ),
      correlationId: row.correlationId,
      route: row.route,
      deviceSnapshotId: row.deviceSnapshotId,
      networkSnapshotId: row.networkSnapshotId,
      bundlePath: row.bundlePath,
      bundleChecksumSha256: row.bundleChecksumSha256,
      bundleSizeBytes: row.bundleSizeBytes,
      uploadAttempts: row.uploadAttempts,
      lastUploadError: row.lastUploadError,
      uploadedAt: row.uploadedAtMs != null
          ? TimestampUtils.fromUtcMillis(row.uploadedAtMs!)
          : null,
      mergedTriggerCount: row.mergedTriggerCount,
      metadata: meta,
    );
  }
}
