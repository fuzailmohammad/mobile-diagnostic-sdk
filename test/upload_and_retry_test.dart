import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';
import 'package:mobile_diagnostic_sdk/src/collectors/network_info_collector.dart';
import 'package:mobile_diagnostic_sdk/src/database/diagnostic_database.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_event_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_incident_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_session_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_telemetry_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/upload_queue_repository.dart';
import 'package:mobile_diagnostic_sdk/src/incident/incident_builder.dart';
import 'package:mobile_diagnostic_sdk/src/upload/bundle_compressor.dart';
import 'package:mobile_diagnostic_sdk/src/upload/diagnostic_upload_service.dart';
import 'package:mobile_diagnostic_sdk/src/upload/retry_manager.dart';
import 'package:mobile_diagnostic_sdk/src/upload/upload_queue_manager.dart';
import 'package:mobile_diagnostic_sdk/src/utils/diagnostic_id_generator.dart';
import 'package:mocktail/mocktail.dart';

class _MockConnectivity extends Mock implements Connectivity {}

void main() {
  group('RetryManager', () {
    test('computes bounded exponential backoff with jitter', () {
      final retry = RetryManager(
        initialDelay: const Duration(seconds: 2),
        maxDelay: const Duration(seconds: 30),
      );
      final d1 = retry.computeBackoffDelay(1);
      final d3 = retry.computeBackoffDelay(3);
      final d10 = retry.computeBackoffDelay(10);

      expect(d1.inMilliseconds, inInclusiveRange(1000, 2000));
      expect(d3.inMilliseconds, inInclusiveRange(4000, 8000));
      expect(d10.inMilliseconds, lessThanOrEqualTo(30000));
    });

    test('classifies retryable vs non-retryable status codes', () {
      final retry = RetryManager();
      expect(retry.isRetryableStatusCode(503), isTrue);
      expect(retry.isRetryableStatusCode(429), isTrue);
      expect(retry.isRetryableStatusCode(408), isTrue);
      expect(retry.isRetryableStatusCode(400), isFalse);
      expect(retry.isRetryableStatusCode(401), isFalse);
      expect(retry.isRetryableStatusCode(403), isFalse);
    });
  });

  group('UploadQueueManager & DiagnosticUploadService', () {
    late Directory tempDir;
    late HttpServer server;
    late DiagnosticDatabase db;
    late _MockConnectivity mockConnectivity;
    late int serverResponseCode;
    late int uploadCalls;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('mds_upload_test_');
      serverResponseCode = 200;
      uploadCalls = 0;
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((req) async {
        await req.drain<void>();
        uploadCalls++;
        req.response.statusCode = serverResponseCode;
        req.response.headers.contentType = ContentType.json;
        req.response.write('{"reference_id":"ack_$uploadCalls"}');
        await req.response.close();
      });

      db = DiagnosticDatabase.inMemory();
      mockConnectivity = _MockConnectivity();
      when(
        () => mockConnectivity.onConnectivityChanged,
      ).thenAnswer((_) => const Stream.empty());
      when(
        () => mockConnectivity.checkConnectivity(),
      ).thenAnswer((_) async => [ConnectivityResult.wifi]);
    });

    tearDown(() async {
      await db.close();
      await server.close(force: true);
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    Future<
      (DiagnosticIncident, DiagnosticIncidentRepository, UploadQueueManager)
    >
    setupQueue({bool wifiOnly = false}) async {
      final now = DateTime.now().toUtc();
      final sessionRepo = DiagnosticSessionRepository(db);
      await sessionRepo.upsertSession(
        DiagnosticSession(
          sessionId: 'ses_1',
          applicationId: 'app_1',
          installationId: 'inst_1',
          startedAt: now,
        ),
      );
      final eventRepo = DiagnosticEventRepository(db);
      final telemetryRepo = DiagnosticTelemetryRepository(db);
      final incidentRepo = DiagnosticIncidentRepository(
        db,
        eventRepo,
        telemetryRepo,
      );
      final queueRepo = UploadQueueRepository(db);

      final inc = DiagnosticIncident(
        incidentId: 'inc_upl_1',
        sessionId: 'ses_1',
        applicationId: 'app_1',
        triggerType: IncidentTriggerType.manual,
        triggerTimestamp: now,
        windowStart: now.subtract(const Duration(seconds: 60)),
        windowEnd: now,
        status: IncidentLifecycleStatus.finalized,
        uploadStatus: IncidentUploadStatus.pending,
      );
      await incidentRepo.upsertIncident(inc);
      final details = await IncidentBuilder(incidentRepo).build(inc.incidentId);
      final compressed = await BundleCompressor().createBundle(
        details: details!,
        outputDirectory: tempDir,
        maxBundleSizeBytes: 5 * 1024 * 1024,
      );
      final ready = inc.copyWith(
        status: IncidentLifecycleStatus.bundleReady,
        bundlePath: compressed.bundleFile.path,
        bundleChecksumSha256: compressed.checksumSha256,
        bundleSizeBytes: compressed.sizeBytes,
      );
      await incidentRepo.upsertIncident(ready);

      final config = DiagnosticConfig(
        applicationId: 'app_1',
        uploadEndpoint: 'http://127.0.0.1:${server.port}/upload',
        allowInsecureLocalhostUpload: true,
        wifiOnlyUpload: wifiOnly,
        authTokenProvider: () async => 'test_token',
      );
      final netCollector = NetworkInfoCollector(
        connectivity: mockConnectivity,
        reachabilityProbe: () async => (true, 5),
      );
      await netCollector.start(sessionId: 'ses_1');

      final queueManager = UploadQueueManager(
        config: config,
        queueRepository: queueRepo,
        incidentRepository: incidentRepo,
        uploadService: DiagnosticUploadService(config: config),
        networkCollector: netCollector,
        idGenerator: DiagnosticIdGenerator(),
        logger: DiagnosticLogger(),
        retryManager: RetryManager(
          initialDelay: const Duration(milliseconds: 50),
        ),
      );

      return (ready, incidentRepo, queueManager);
    }

    test(
      'uploads bundle via multipart HTTP and updates incident status to uploaded',
      () async {
        final (incident, incidentRepo, queueManager) = await setupQueue();
        await queueManager.enqueueIncident(incident, processImmediately: false);
        await queueManager.processQueue();

        final updated = await incidentRepo.getIncident(incident.incidentId);
        expect(updated?.uploadStatus, IncidentUploadStatus.uploaded);
        expect(updated?.status, IncidentLifecycleStatus.uploaded);
        expect(uploadCalls, 1);
        await queueManager.dispose();
      },
    );

    test(
      'preserves local incident and schedules retry on 500 server failure',
      () async {
        serverResponseCode = 500;
        final (incident, incidentRepo, queueManager) = await setupQueue();
        await queueManager.enqueueIncident(incident, processImmediately: false);
        await queueManager.processQueue();

        final afterFail = await incidentRepo.getIncident(incident.incidentId);
        expect(afterFail?.uploadStatus, IncidentUploadStatus.queued);
        expect(afterFail?.uploadAttempts, 1);
        expect(await File(incident.bundlePath!).exists(), isTrue);
        await queueManager.dispose();
      },
    );

    test(
      'skips upload when wifiOnlyUpload is true and device is on mobile data',
      () async {
        when(
          () => mockConnectivity.checkConnectivity(),
        ).thenAnswer((_) async => [ConnectivityResult.mobile]);
        final (incident, incidentRepo, queueManager) = await setupQueue(
          wifiOnly: true,
        );
        await queueManager.enqueueIncident(incident, processImmediately: false);
        await queueManager.processQueue();

        expect(uploadCalls, 0);
        final stillQueued = await incidentRepo.getIncident(incident.incidentId);
        expect(stillQueued?.uploadStatus, IncidentUploadStatus.queued);
        await queueManager.dispose();
      },
    );
  });
}
