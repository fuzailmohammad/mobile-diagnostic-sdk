import 'package:drift/drift.dart';

import '../../models/diagnostic_session.dart';
import '../../utils/timestamp_utils.dart';
import '../diagnostic_database.dart';

/// Repository for managing [DiagnosticSession] persistence.
class DiagnosticSessionRepository {
  /// Creates a [DiagnosticSessionRepository].
  DiagnosticSessionRepository(this._db);

  final DiagnosticDatabase _db;

  /// Inserts or updates a session record.
  Future<void> upsertSession(DiagnosticSession session) async {
    await _db
        .into(_db.diagnosticSessions)
        .insertOnConflictUpdate(
          DiagnosticSessionsCompanion.insert(
            sessionId: session.sessionId,
            applicationId: session.applicationId,
            installationId: session.installationId,
            startedAtMs: TimestampUtils.toUtcMillis(session.startedAt),
            endedAtMs: Value(
              session.endedAt != null
                  ? TimestampUtils.toUtcMillis(session.endedAt!)
                  : null,
            ),
            userId: Value(session.userId),
            appVersion: Value(session.appVersion),
            buildNumber: Value(session.buildNumber),
            platform: Value(session.platform),
            isActive: Value(session.isActive),
          ),
        );
  }

  /// Updates the authenticated user ID on [sessionId].
  Future<void> updateUserId(String sessionId, String? userId) async {
    await (_db.update(_db.diagnosticSessions)
          ..where((t) => t.sessionId.equals(sessionId)))
        .write(DiagnosticSessionsCompanion(userId: Value(userId)));
  }

  /// Marks [sessionId] as ended at [endedAt].
  Future<void> endSession(String sessionId, DateTime endedAt) async {
    await (_db.update(
      _db.diagnosticSessions,
    )..where((t) => t.sessionId.equals(sessionId))).write(
      DiagnosticSessionsCompanion(
        endedAtMs: Value(TimestampUtils.toUtcMillis(endedAt)),
        isActive: const Value(false),
      ),
    );
  }

  /// Marks any stale active sessions from previous process launches as ended.
  Future<void> closeDanglingSessions(DateTime endedAt) async {
    await (_db.update(
      _db.diagnosticSessions,
    )..where((t) => t.isActive.equals(true))).write(
      DiagnosticSessionsCompanion(
        endedAtMs: Value(TimestampUtils.toUtcMillis(endedAt)),
        isActive: const Value(false),
      ),
    );
  }

  /// Fetches a session by ID.
  Future<DiagnosticSession?> getSession(String sessionId) async {
    final row = await (_db.select(
      _db.diagnosticSessions,
    )..where((t) => t.sessionId.equals(sessionId))).getSingleOrNull();
    return row == null ? null : _mapRow(row);
  }

  /// Lists recent sessions ordered by start time descending.
  Future<List<DiagnosticSession>> listSessions({int limit = 50}) async {
    final rows =
        await (_db.select(_db.diagnosticSessions)
              ..orderBy([(t) => OrderingTerm.desc(t.startedAtMs)])
              ..limit(limit))
            .get();
    return rows.map(_mapRow).toList(growable: false);
  }

  DiagnosticSession _mapRow(DiagnosticSessionRow row) {
    return DiagnosticSession(
      sessionId: row.sessionId,
      applicationId: row.applicationId,
      installationId: row.installationId,
      startedAt: TimestampUtils.fromUtcMillis(row.startedAtMs),
      endedAt: row.endedAtMs != null
          ? TimestampUtils.fromUtcMillis(row.endedAtMs!)
          : null,
      userId: row.userId,
      appVersion: row.appVersion,
      buildNumber: row.buildNumber,
      platform: row.platform,
      isActive: row.isActive,
    );
  }
}
