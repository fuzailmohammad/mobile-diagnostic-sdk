import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';
import 'package:mobile_diagnostic_sdk/src/database/diagnostic_database.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_event_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_incident_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_session_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_telemetry_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/upload_queue_repository.dart';

void main() {
  late DiagnosticDatabase db;
  late DiagnosticSessionRepository sessionRepo;
  late DiagnosticEventRepository eventRepo;
  late DiagnosticTelemetryRepository telemetryRepo;
  late DiagnosticIncidentRepository incidentRepo;
  late UploadQueueRepository queueRepo;

  setUp(() {
    db = DiagnosticDatabase.inMemory();
    sessionRepo = DiagnosticSessionRepository(db);
    eventRepo = DiagnosticEventRepository(db);
    telemetryRepo = DiagnosticTelemetryRepository(db);
    incidentRepo = DiagnosticIncidentRepository(db, eventRepo, telemetryRepo);
    queueRepo = UploadQueueRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'persists sessions, deduplicates events, and shares events across incidents',
    () async {
      final now = DateTime.now().toUtc();
      await sessionRepo.upsertSession(
        DiagnosticSession(
          sessionId: 'ses_1',
          applicationId: 'app_1',
          installationId: 'inst_1',
          startedAt: now,
        ),
      );
      await sessionRepo.updateUserId('ses_1', 'user_42');
      final fetchedSession = await sessionRepo.getSession('ses_1');
      expect(fetchedSession?.userId, 'user_42');

      final e1 = DiagnosticEvent(
        eventId: 'evt_1',
        sessionId: 'ses_1',
        eventType: DiagnosticEventTypes.navigationTransition,
        timestamp: now.subtract(const Duration(seconds: 20)),
        route: '/home',
      );
      final e2 = DiagnosticEvent(
        eventId: 'evt_2',
        sessionId: 'ses_1',
        eventType: DiagnosticEventTypes.customEvent,
        timestamp: now.subtract(const Duration(seconds: 5)),
        route: '/loan',
      );

      // Insert twice including duplicate e1 to ensure insertOrIgnore deduplication
      await eventRepo.insertEventsBatch([e1, e2, e1]);
      final allEvents = await eventRepo.queryEvents(sessionId: 'ses_1');
      expect(allEvents.length, 2);

      final inc1 = DiagnosticIncident(
        incidentId: 'inc_1',
        sessionId: 'ses_1',
        applicationId: 'app_1',
        triggerType: IncidentTriggerType.screenshot,
        triggerTimestamp: now,
        windowStart: now.subtract(const Duration(seconds: 60)),
        windowEnd: now.add(const Duration(seconds: 10)),
        status: IncidentLifecycleStatus.finalized,
        uploadStatus: IncidentUploadStatus.pending,
      );
      final inc2 = inc1.copyWith(
        incidentId: 'inc_2',
        triggerType: IncidentTriggerType.manual,
      );
      await incidentRepo.upsertIncident(inc1);
      await incidentRepo.upsertIncident(inc2);

      // Link same events to both incidents without duplicating diagnostic_events
      await eventRepo.linkEventsInWindow(
        incidentId: 'inc_1',
        windowStart: inc1.windowStart,
        windowEnd: inc1.windowEnd,
      );
      await eventRepo.linkEventsInWindow(
        incidentId: 'inc_2',
        windowStart: inc2.windowStart,
        windowEnd: inc2.windowEnd,
      );

      final inc1Events = await eventRepo.queryEvents(incidentId: 'inc_1');
      final inc2Events = await eventRepo.queryEvents(incidentId: 'inc_2');
      final totalDbEvents = await eventRepo.queryEvents();
      expect(inc1Events.length, 2);
      expect(inc2Events.length, 2);
      expect(totalDbEvents.length, 2);
    },
  );

  test(
    'retention cleanup preserves unuploaded incidents and reports DB health',
    () async {
      final oldTime = DateTime.now().toUtc().subtract(const Duration(days: 30));
      await sessionRepo.upsertSession(
        DiagnosticSession(
          sessionId: 'ses_old',
          applicationId: 'app_1',
          installationId: 'inst_1',
          startedAt: oldTime,
        ),
      );

      // One uploaded old incident (eligible for deletion) and one failed/queued old incident (must NOT be discarded)
      await incidentRepo.upsertIncident(
        DiagnosticIncident(
          incidentId: 'inc_uploaded_old',
          sessionId: 'ses_old',
          applicationId: 'app_1',
          triggerType: IncidentTriggerType.screenshot,
          triggerTimestamp: oldTime,
          windowStart: oldTime.subtract(const Duration(seconds: 60)),
          windowEnd: oldTime,
          status: IncidentLifecycleStatus.uploaded,
          uploadStatus: IncidentUploadStatus.uploaded,
        ),
      );
      await incidentRepo.upsertIncident(
        DiagnosticIncident(
          incidentId: 'inc_pending_old',
          sessionId: 'ses_old',
          applicationId: 'app_1',
          triggerType: IncidentTriggerType.screenshot,
          triggerTimestamp: oldTime,
          windowStart: oldTime.subtract(const Duration(seconds: 60)),
          windowEnd: oldTime,
          status: IncidentLifecycleStatus.bundleReady,
          uploadStatus: IncidentUploadStatus.queued,
        ),
      );
      await queueRepo.enqueue(
        queueId: 'upl_1',
        incidentId: 'inc_pending_old',
        bundlePath: '/tmp/nonexistent.zip',
        idempotencyKey: 'inc_pending_old',
        maxRetries: 5,
      );

      await incidentRepo.cleanupRetention(retentionDays: 7, maxStorageMb: 50);

      expect(await incidentRepo.getIncident('inc_uploaded_old'), isNull);
      expect(await incidentRepo.getIncident('inc_pending_old'), isNotNull);

      final health = await db.checkHealth();
      expect(health.isHealthy, isTrue);
      expect(health.isOpen, isTrue);
      expect(health.isEncrypted, isFalse);
      expect(health.incidentCount, 1);
      expect(health.pendingUploadCount, 1);
    },
  );
}
