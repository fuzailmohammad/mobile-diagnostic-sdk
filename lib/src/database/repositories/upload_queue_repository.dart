import 'package:drift/drift.dart';

import '../../models/diagnostic_incident.dart';
import '../../utils/timestamp_utils.dart';
import '../diagnostic_database.dart';

/// Repository managing persistent upload queue items and configuration cache rows.
class UploadQueueRepository {
  /// Creates an [UploadQueueRepository].
  UploadQueueRepository(this._db);

  final DiagnosticDatabase _db;

  /// Enqueues or refreshes an upload job for [incidentId].
  Future<void> enqueue({
    required String queueId,
    required String incidentId,
    required String bundlePath,
    required String idempotencyKey,
    required int maxRetries,
  }) async {
    final nowMs = TimestampUtils.toUtcMillis(TimestampUtils.nowUtc());
    await _db.transaction(() async {
      final existing = await (_db.select(
        _db.uploadQueue,
      )..where((t) => t.incidentId.equals(incidentId))).getSingleOrNull();
      if (existing != null) {
        await (_db.update(
          _db.uploadQueue,
        )..where((t) => t.queueId.equals(existing.queueId))).write(
          UploadQueueCompanion(
            bundlePath: Value(bundlePath),
            status: Value(IncidentUploadStatus.queued.name),
            maxRetries: Value(maxRetries),
            updatedAtMs: Value(nowMs),
            nextAttemptAtMs: Value(nowMs),
          ),
        );
        return;
      }

      await _db
          .into(_db.uploadQueue)
          .insert(
            UploadQueueCompanion.insert(
              queueId: queueId,
              incidentId: incidentId,
              bundlePath: bundlePath,
              idempotencyKey: idempotencyKey,
              status: IncidentUploadStatus.queued.name,
              maxRetries: Value(maxRetries),
              createdAtMs: nowMs,
              updatedAtMs: nowMs,
              nextAttemptAtMs: nowMs,
            ),
          );
    });
  }

  /// Lists queue entries eligible for upload at [now].
  Future<List<UploadQueueRow>> getDueJobs(
    DateTime now, {
    int limit = 10,
  }) async {
    final nowMs = TimestampUtils.toUtcMillis(now);
    return (_db.select(_db.uploadQueue)
          ..where(
            (t) =>
                t.status.isIn(<String>[
                  IncidentUploadStatus.queued.name,
                  IncidentUploadStatus.pending.name,
                ]) &
                t.nextAttemptAtMs.isSmallerOrEqualValue(nowMs),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.nextAttemptAtMs)])
          ..limit(limit))
        .get();
  }

  /// Resets any queue jobs and incidents left in `uploading` state after an
  /// unexpected process termination back to `queued` so they retry cleanly.
  Future<int> recoverStuckUploadingJobs() async {
    final nowMs = TimestampUtils.toUtcMillis(TimestampUtils.nowUtc());
    return _db.transaction(() async {
      final count =
          await (_db.update(_db.uploadQueue)..where(
                (t) => t.status.equals(IncidentUploadStatus.uploading.name),
              ))
              .write(
                UploadQueueCompanion(
                  status: Value(IncidentUploadStatus.queued.name),
                  updatedAtMs: Value(nowMs),
                  nextAttemptAtMs: Value(nowMs),
                ),
              );

      await (_db.update(_db.diagnosticIncidents)..where(
            (t) => t.uploadStatus.equals(IncidentUploadStatus.uploading.name),
          ))
          .write(
            DiagnosticIncidentsCompanion(
              uploadStatus: Value(IncidentUploadStatus.queued.name),
            ),
          );

      return count;
    });
  }

  /// Fetches the upload queue row for [incidentId], if any.
  Future<UploadQueueRow?> getByIncidentId(String incidentId) {
    return (_db.select(
      _db.uploadQueue,
    )..where((t) => t.incidentId.equals(incidentId))).getSingleOrNull();
  }

  /// Marks a queue entry as actively uploading.
  Future<void> markUploading(String queueId, int attemptCount) async {
    final nowMs = TimestampUtils.toUtcMillis(TimestampUtils.nowUtc());
    await (_db.update(
      _db.uploadQueue,
    )..where((t) => t.queueId.equals(queueId))).write(
      UploadQueueCompanion(
        status: Value(IncidentUploadStatus.uploading.name),
        attemptCount: Value(attemptCount),
        updatedAtMs: Value(nowMs),
      ),
    );
  }

  /// Marks a queue entry as successfully uploaded and acknowledged.
  Future<void> markSucceeded({
    required String queueId,
    required int attemptCount,
    int? httpStatus,
    String? remoteReferenceId,
  }) async {
    final nowMs = TimestampUtils.toUtcMillis(TimestampUtils.nowUtc());
    await (_db.update(
      _db.uploadQueue,
    )..where((t) => t.queueId.equals(queueId))).write(
      UploadQueueCompanion(
        status: Value(IncidentUploadStatus.uploaded.name),
        attemptCount: Value(attemptCount),
        updatedAtMs: Value(nowMs),
        lastError: const Value(null),
        lastHttpStatus: Value(httpStatus),
        remoteReferenceId: Value(remoteReferenceId),
      ),
    );
  }

  /// Marks a queue entry for retry or permanent failure.
  Future<void> markFailed({
    required String queueId,
    required int attemptCount,
    required bool willRetry,
    required DateTime nextAttemptAt,
    String? errorMessage,
    int? httpStatus,
  }) async {
    final nowMs = TimestampUtils.toUtcMillis(TimestampUtils.nowUtc());
    await (_db.update(
      _db.uploadQueue,
    )..where((t) => t.queueId.equals(queueId))).write(
      UploadQueueCompanion(
        status: Value(
          willRetry
              ? IncidentUploadStatus.queued.name
              : IncidentUploadStatus.failed.name,
        ),
        attemptCount: Value(attemptCount),
        updatedAtMs: Value(nowMs),
        nextAttemptAtMs: Value(TimestampUtils.toUtcMillis(nextAttemptAt)),
        lastError: Value(errorMessage),
        lastHttpStatus: Value(httpStatus),
      ),
    );
  }

  /// Persists a configuration JSON blob in `diagnostic_configurations`.
  Future<void> saveConfiguration({
    required String configKey,
    required String configJson,
    String source = 'local',
  }) async {
    await _db
        .into(_db.diagnosticConfigurations)
        .insertOnConflictUpdate(
          DiagnosticConfigurationsCompanion.insert(
            configKey: configKey,
            configJson: configJson,
            updatedAtMs: TimestampUtils.toUtcMillis(TimestampUtils.nowUtc()),
            source: Value(source),
          ),
        );
  }

  /// Reads a stored configuration JSON blob from `diagnostic_configurations`.
  Future<String?> loadConfiguration(String configKey) async {
    final row = await (_db.select(
      _db.diagnosticConfigurations,
    )..where((t) => t.configKey.equals(configKey))).getSingleOrNull();
    return row?.configJson;
  }
}
