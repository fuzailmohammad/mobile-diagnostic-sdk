import 'dart:convert';

import 'package:drift/drift.dart';

import '../../models/diagnostic_event.dart';
import '../../utils/timestamp_utils.dart';
import '../diagnostic_database.dart';

/// Repository for persisting, deduplicating, linking, and querying
/// [DiagnosticEvent] records.
class DiagnosticEventRepository {
  /// Creates a [DiagnosticEventRepository].
  DiagnosticEventRepository(this._db);

  final DiagnosticDatabase _db;

  /// Inserts a single event, ignoring duplicate primary keys (`event_id`).
  Future<void> insertEvent(DiagnosticEvent event) async {
    await insertEventsBatch(<DiagnosticEvent>[event]);
  }

  /// Efficiently bulk-inserts [events] inside a transaction, preventing
  /// duplicate event IDs via `InsertMode.insertOrIgnore`.
  Future<void> insertEventsBatch(List<DiagnosticEvent> events) async {
    if (events.isEmpty) {
      return;
    }
    await _db.transaction(() async {
      await _db.batch((batch) {
        batch.insertAll(
          _db.diagnosticEvents,
          events.map(_toCompanion).toList(growable: false),
          mode: InsertMode.insertOrIgnore,
        );
      });
    });
  }

  /// Associates all events within `[windowStart, windowEnd]` with [incidentId]
  /// in `incident_event_links` without duplicating event rows.
  Future<int> linkEventsInWindow({
    required String incidentId,
    required DateTime windowStart,
    required DateTime windowEnd,
  }) async {
    final startMs = TimestampUtils.toUtcMillis(windowStart);
    final endMs = TimestampUtils.toUtcMillis(windowEnd);
    final nowMs = TimestampUtils.toUtcMillis(TimestampUtils.nowUtc());

    return _db.transaction(() async {
      final matching =
          await (_db.select(_db.diagnosticEvents)
                ..where(
                  (t) =>
                      t.timestampMs.isBiggerOrEqualValue(startMs) &
                      t.timestampMs.isSmallerOrEqualValue(endMs),
                )
                ..orderBy([(t) => OrderingTerm.asc(t.timestampMs)]))
              .get();

      if (matching.isEmpty) {
        return 0;
      }

      await _db.batch((batch) {
        batch.insertAll(
          _db.incidentEventLinks,
          matching
              .map(
                (e) => IncidentEventLinksCompanion.insert(
                  incidentId: incidentId,
                  eventId: e.eventId,
                  linkedAtMs: nowMs,
                ),
              )
              .toList(growable: false),
          mode: InsertMode.insertOrIgnore,
        );
      });
      return matching.length;
    });
  }

  /// Explicitly links a single [eventId] to [incidentId].
  Future<void> linkEventToIncident({
    required String incidentId,
    required String eventId,
  }) async {
    await _db
        .into(_db.incidentEventLinks)
        .insert(
          IncidentEventLinksCompanion.insert(
            incidentId: incidentId,
            eventId: eventId,
            linkedAtMs: TimestampUtils.toUtcMillis(TimestampUtils.nowUtc()),
          ),
          mode: InsertMode.insertOrIgnore,
        );
  }

  /// Queries events filtered by optional [sessionId], [incidentId],
  /// [eventType], and UTC `[from, to]` date range.
  Future<List<DiagnosticEvent>> queryEvents({
    String? sessionId,
    String? incidentId,
    String? eventType,
    DateTime? from,
    DateTime? to,
    int limit = 1000,
  }) async {
    if (incidentId != null) {
      final query = _db.select(_db.diagnosticEvents).join([
        innerJoin(
          _db.incidentEventLinks,
          _db.incidentEventLinks.eventId.equalsExp(
            _db.diagnosticEvents.eventId,
          ),
        ),
      ])..where(_db.incidentEventLinks.incidentId.equals(incidentId));

      if (sessionId != null) {
        query.where(_db.diagnosticEvents.sessionId.equals(sessionId));
      }
      if (eventType != null) {
        query.where(_db.diagnosticEvents.eventType.equals(eventType));
      }
      if (from != null) {
        query.where(
          _db.diagnosticEvents.timestampMs.isBiggerOrEqualValue(
            TimestampUtils.toUtcMillis(from),
          ),
        );
      }
      if (to != null) {
        query.where(
          _db.diagnosticEvents.timestampMs.isSmallerOrEqualValue(
            TimestampUtils.toUtcMillis(to),
          ),
        );
      }
      query
        ..orderBy([OrderingTerm.asc(_db.diagnosticEvents.timestampMs)])
        ..limit(limit);

      final rows = await query.get();
      return rows
          .map((r) => _mapRow(r.readTable(_db.diagnosticEvents)))
          .toList(growable: false);
    }

    final select = _db.select(_db.diagnosticEvents);
    if (sessionId != null) {
      select.where((t) => t.sessionId.equals(sessionId));
    }
    if (eventType != null) {
      select.where((t) => t.eventType.equals(eventType));
    }
    if (from != null) {
      select.where(
        (t) => t.timestampMs.isBiggerOrEqualValue(
          TimestampUtils.toUtcMillis(from),
        ),
      );
    }
    if (to != null) {
      select.where(
        (t) =>
            t.timestampMs.isSmallerOrEqualValue(TimestampUtils.toUtcMillis(to)),
      );
    }
    select
      ..orderBy([(t) => OrderingTerm.asc(t.timestampMs)])
      ..limit(limit);

    final rows = await select.get();
    return rows.map(_mapRow).toList(growable: false);
  }

  DiagnosticEventsCompanion _toCompanion(DiagnosticEvent event) {
    return DiagnosticEventsCompanion.insert(
      eventId: event.eventId,
      sessionId: event.sessionId,
      eventType: event.eventType,
      timestampMs: TimestampUtils.toUtcMillis(event.timestamp),
      platform: Value(event.platform),
      route: Value(event.route),
      isRecording: Value(event.isRecording),
      incidentCorrelationId: Value(event.incidentCorrelationId),
      attributesJson: Value(jsonEncode(event.attributes)),
    );
  }

  DiagnosticEvent _mapRow(DiagnosticEventRow row) {
    Map<String, dynamic> attrs = const <String, dynamic>{};
    if (row.attributesJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(row.attributesJson);
        if (decoded is Map) {
          attrs = decoded.map((k, v) => MapEntry(k.toString(), v));
        }
      } catch (_) {}
    }
    return DiagnosticEvent(
      eventId: row.eventId,
      sessionId: row.sessionId,
      eventType: row.eventType,
      timestamp: TimestampUtils.fromUtcMillis(row.timestampMs),
      platform: row.platform,
      route: row.route,
      isRecording: row.isRecording,
      incidentCorrelationId: row.incidentCorrelationId,
      attributes: attrs,
    );
  }
}
