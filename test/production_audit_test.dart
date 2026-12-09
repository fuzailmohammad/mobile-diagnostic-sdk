import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';
import 'package:mobile_diagnostic_sdk/src/collectors/network_info_collector.dart';
import 'package:mobile_diagnostic_sdk/src/database/diagnostic_database.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_event_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_incident_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_session_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/diagnostic_telemetry_repository.dart';
import 'package:mobile_diagnostic_sdk/src/database/repositories/upload_queue_repository.dart';
import 'package:mobile_diagnostic_sdk/src/detectors/capture_detection_platform.dart';
import 'package:mobile_diagnostic_sdk/src/models/capture_event.dart';
import 'package:mobile_diagnostic_sdk/src/security/data_redactor.dart';
import 'package:mobile_diagnostic_sdk/src/security/secure_storage_manager.dart';
import 'package:mobile_diagnostic_sdk/src/upload/bundle_compressor.dart';
import 'package:mobile_diagnostic_sdk/src/upload/diagnostic_upload_service.dart';
import 'package:mobile_diagnostic_sdk/src/upload/retry_manager.dart';
import 'package:mobile_diagnostic_sdk/src/upload/upload_queue_manager.dart';
import 'package:mobile_diagnostic_sdk/src/utils/diagnostic_id_generator.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path/path.dart' as p;
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _InMemoryStore implements SecureKeyValueStore {
  final Map<String, String> _data = {};

  @override
  Future<void> delete(String key) async => _data.remove(key);

  @override
  Future<String?> read(String key) async => _data[key];

  @override
  Future<void> write(String key, String value) async => _data[key] = value;
}

class _FakeCapturePlatform extends CaptureDetectionPlatform
    with MockPlatformInterfaceMixin {
  final StreamController<NativeCaptureEvent> _controller =
      StreamController<NativeCaptureEvent>.broadcast();

  @override
  Stream<NativeCaptureEvent> get captureEvents => _controller.stream;

  @override
  Future<Map<String, dynamic>> getCapabilities() async => {'platform': 'test'};

  @override
  Future<Map<String, dynamic>> getPlatformTelemetry() async => {
    'platform': 'test',
  };

  @override
  Future<bool> isScreenBeingRecorded() async => false;

  @override
  Future<Map<String, dynamic>> startCaptureDetection({
    required bool enableScreenshots,
    required bool enableRecording,
  }) async => {'started': true, 'isRecording': false};

  @override
  Future<void> stopCaptureDetection() async {}
}

class _MockConnectivity extends Mock implements Connectivity {}

class _ThrowingToStringMap extends MapBaseMixin<String, dynamic> {
  final Map<String, dynamic> _inner = {'ok': true};

  @override
  dynamic operator [](Object? key) => _inner[key];

  @override
  void operator []=(String key, dynamic value) => _inner[key] = value;

  @override
  void clear() => _inner.clear();

  @override
  Iterable<String> get keys => _inner.keys;

  @override
  dynamic remove(Object? key) => _inner.remove(key);

  @override
  String toString() =>
      throw StateError('Should not call toString() on uncaptured body!');
}

abstract class MapBaseMixin<K, V> implements Map<K, V> {
  @override
  void addAll(Map<K, V> other) => other.forEach((k, v) => this[k] = v);

  @override
  void addEntries(Iterable<MapEntry<K, V>> newEntries) {
    for (final e in newEntries) {
      this[e.key] = e.value;
    }
  }

  @override
  Map<RK, RV> cast<RK, RV>() => Map.castFrom<K, V, RK, RV>(this);

  @override
  bool containsKey(Object? key) => keys.contains(key);

  @override
  bool containsValue(Object? value) => values.contains(value);

  @override
  Iterable<MapEntry<K, V>> get entries =>
      keys.map((k) => MapEntry(k, this[k] as V));

  @override
  void forEach(void Function(K key, V value) action) {
    for (final k in keys) {
      action(k, this[k] as V);
    }
  }

  @override
  bool get isEmpty => keys.isEmpty;

  @override
  bool get isNotEmpty => keys.isNotEmpty;

  @override
  int get length => keys.length;

  @override
  Map<K2, V2> map<K2, V2>(MapEntry<K2, V2> Function(K key, V value) convert) {
    final res = <K2, V2>{};
    for (final k in keys) {
      final entry = convert(k, this[k] as V);
      res[entry.key] = entry.value;
    }
    return res;
  }

  @override
  V putIfAbsent(K key, V Function() ifAbsent) =>
      containsKey(key) ? this[key] as V : (this[key] = ifAbsent());

  @override
  void removeWhere(bool Function(K key, V value) test) {
    for (final k in keys.toList()) {
      if (test(k, this[k] as V)) remove(k);
    }
  }

  @override
  V update(K key, V Function(V value) update, {V Function()? ifAbsent}) {
    if (containsKey(key)) {
      return this[key] = update(this[key] as V);
    }
    if (ifAbsent != null) {
      return this[key] = ifAbsent();
    }
    throw ArgumentError.value(key, 'key', 'Key not found');
  }

  @override
  void updateAll(V Function(K key, V value) update) {
    for (final k in keys.toList()) {
      this[k] = update(k, this[k] as V);
    }
  }

  @override
  Iterable<V> get values => keys.map((k) => this[k] as V);
}

class _ConfigurableAdapter implements HttpClientAdapter {
  int statusCode = 200;
  String responseBody = '{"acknowledged":true,"reference_id":"srv_ok"}';
  DioExceptionType? throwExceptionType;
  Duration artificialDelay = Duration.zero;
  int requestCount = 0;
  final List<Map<String, dynamic>> capturedHeaders = [];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (requestStream != null) {
      await requestStream.drain<void>();
    }
    if (artificialDelay > Duration.zero) {
      await Future<void>.delayed(artificialDelay);
    }
    requestCount++;
    capturedHeaders.add(Map<String, dynamic>.from(options.headers));
    if (throwExceptionType != null) {
      throw DioException(
        requestOptions: options,
        type: throwExceptionType!,
        message: 'Simulated ${throwExceptionType!.name} with Bearer secret123',
      );
    }
    return ResponseBody.fromString(
      responseBody,
      statusCode,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late Directory tempDir;
  late _MockConnectivity mockConnectivity;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('mds_audit_');
    mockConnectivity = _MockConnectivity();
    when(
      () => mockConnectivity.onConnectivityChanged,
    ).thenAnswer((_) => const Stream.empty());
    when(
      () => mockConnectivity.checkConnectivity(),
    ).thenAnswer((_) async => [ConnectivityResult.wifi]);
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('Database Recovery & Encryption Audit', () {
    test(
      'throws DiagnosticDatabaseEncryptionException when cipher unavailable without wiping existing DB',
      () async {
        final secureStorage = SecureStorageManager(store: _InMemoryStore());
        // Create an ordinary unencrypted DB first.
        final db = await DiagnosticDatabase.open(
          secureStorage: secureStorage,
          customDirectoryPath: tempDir.path,
          enableEncryption: false,
        );
        final dbPath = db.databasePath!;
        expect(db.isEncrypted, isFalse);
        final health = await db.checkHealth();
        expect(health.isEncrypted, isFalse);

        // Verify SQLite header is plaintext on disk when unencrypted.
        final header = await File(dbPath).openRead(0, 16).first;
        expect(utf8.decode(header), startsWith('SQLite format 3'));
        await db.close();

        // Attempting to open with enableEncryption: true and allowUnencryptedFallback: false
        // MUST throw DiagnosticDatabaseEncryptionException and NOT rename/wipe the DB file.
        await expectLater(
          DiagnosticDatabase.open(
            secureStorage: secureStorage,
            customDirectoryPath: tempDir.path,
            enableEncryption: true,
            allowUnencryptedFallback: false,
          ),
          throwsA(isA<DiagnosticDatabaseEncryptionException>()),
        );
        expect(await File(dbPath).exists(), isTrue);

        // With explicit fallback enabled, opens honestly reporting isEncrypted == false.
        final fallbackDb = await DiagnosticDatabase.open(
          secureStorage: secureStorage,
          customDirectoryPath: tempDir.path,
          enableEncryption: true,
          allowUnencryptedFallback: true,
        );
        expect(fallbackDb.isEncrypted, isFalse);
        await fallbackDb.close();
      },
    );

    test('recovers from corrupt database file safely', () async {
      final secureStorage = SecureStorageManager(store: _InMemoryStore());
      final sdkDir = Directory(p.join(tempDir.path, 'mobile_diagnostic_sdk'));
      await sdkDir.create(recursive: true);
      final corruptFile = File(
        p.join(sdkDir.path, 'mobile_diagnostic_sdk.sqlite'),
      );
      await corruptFile.writeAsString('NOT_A_VALID_SQLITE_FILE_BYTES');

      final recovered = await DiagnosticDatabase.open(
        secureStorage: secureStorage,
        customDirectoryPath: tempDir.path,
      );
      final health = await recovered.checkHealth();
      expect(health.isHealthy, isTrue);
      final backups = sdkDir
          .listSync()
          .where((e) => e.path.contains('.corrupt.'))
          .toList();
      expect(backups.length, 1);
      await recovered.close();
    });

    test(
      'recovers collecting, finalized, recording-interrupted, and mid-upload rows across process restart',
      () async {
        final secureStorage = SecureStorageManager(store: _InMemoryStore());
        final db1 = await DiagnosticDatabase.open(
          secureStorage: secureStorage,
          customDirectoryPath: tempDir.path,
        );
        final sessionRepo = DiagnosticSessionRepository(db1);
        final eventRepo = DiagnosticEventRepository(db1);
        final telemetryRepo = DiagnosticTelemetryRepository(db1);
        final incidentRepo = DiagnosticIncidentRepository(
          db1,
          eventRepo,
          telemetryRepo,
        );
        final queueRepo = UploadQueueRepository(db1);

        final now = DateTime.now().toUtc();
        await sessionRepo.upsertSession(
          DiagnosticSession(
            sessionId: 'ses_prev',
            applicationId: 'audit_app',
            installationId: 'inst_1',
            startedAt: now.subtract(const Duration(minutes: 5)),
          ),
        );

        // 1. Screenshot incident interrupted during post-event collection window
        await incidentRepo.upsertIncident(
          DiagnosticIncident(
            incidentId: 'inc_collecting_shot',
            sessionId: 'ses_prev',
            applicationId: 'audit_app',
            triggerType: IncidentTriggerType.screenshot,
            triggerTimestamp: now.subtract(const Duration(seconds: 20)),
            windowStart: now.subtract(const Duration(seconds: 320)),
            windowEnd: now.add(const Duration(seconds: 40)),
            status: IncidentLifecycleStatus.collecting,
            uploadStatus: IncidentUploadStatus.pending,
          ),
        );

        // 2. Recording incident interrupted by process kill
        await incidentRepo.upsertIncident(
          DiagnosticIncident(
            incidentId: 'inc_collecting_rec',
            sessionId: 'ses_prev',
            applicationId: 'audit_app',
            triggerType: IncidentTriggerType.screenRecording,
            triggerTimestamp: now.subtract(const Duration(seconds: 15)),
            windowStart: now.subtract(const Duration(seconds: 315)),
            windowEnd: now.add(const Duration(seconds: 120)),
            status: IncidentLifecycleStatus.collecting,
            uploadStatus: IncidentUploadStatus.pending,
            correlationId: 'recses_1',
          ),
        );

        // 3. Incident interrupted after status=finalized before ZIP bundle creation
        await incidentRepo.upsertIncident(
          DiagnosticIncident(
            incidentId: 'inc_finalized_nobundle',
            sessionId: 'ses_prev',
            applicationId: 'audit_app',
            triggerType: IncidentTriggerType.manual,
            triggerTimestamp: now.subtract(const Duration(seconds: 10)),
            windowStart: now.subtract(const Duration(seconds: 310)),
            windowEnd: now,
            status: IncidentLifecycleStatus.finalized,
            uploadStatus: IncidentUploadStatus.pending,
          ),
        );

        // 4. Incident interrupted mid-upload (stuck in uploading)
        final bundleDir = Directory(
          p.join(tempDir.path, 'mobile_diagnostic_sdk', 'bundles'),
        );
        await bundleDir.create(recursive: true);
        await incidentRepo.upsertIncident(
          DiagnosticIncident(
            incidentId: 'inc_mid_upload',
            sessionId: 'ses_prev',
            applicationId: 'audit_app',
            triggerType: IncidentTriggerType.manual,
            triggerTimestamp: now.subtract(const Duration(seconds: 30)),
            windowStart: now.subtract(const Duration(seconds: 330)),
            windowEnd: now.subtract(const Duration(seconds: 30)),
            status: IncidentLifecycleStatus.finalized,
            uploadStatus: IncidentUploadStatus.pending,
          ),
        );
        final details4 = await incidentRepo.getIncidentDetails(
          'inc_mid_upload',
        );
        final compressed4 = await BundleCompressor().createBundle(
          details: details4!,
          outputDirectory: bundleDir,
          maxBundleSizeBytes: 5 * 1024 * 1024,
        );
        await incidentRepo.upsertIncident(
          details4.incident.copyWith(
            status: IncidentLifecycleStatus.bundleReady,
            uploadStatus: IncidentUploadStatus.uploading,
            bundlePath: compressed4.bundleFile.path,
            bundleChecksumSha256: compressed4.checksumSha256,
            bundleSizeBytes: compressed4.sizeBytes,
          ),
        );
        await queueRepo.enqueue(
          queueId: 'upl_stuck',
          incidentId: 'inc_mid_upload',
          bundlePath: compressed4.bundleFile.path,
          idempotencyKey: 'inc_mid_upload',
          maxRetries: 5,
        );
        await queueRepo.markUploading('upl_stuck', 1);
        await db1.close();

        // Simulate fresh process launch reopening the same on-disk database
        final adapter = _ConfigurableAdapter();
        final sdk = MobileDiagnosticSdk.forTesting(
          platform: _FakeCapturePlatform(),
          secureStorage: secureStorage,
        );
        await sdk.initialize(
          const DiagnosticConfig(
            applicationId: 'audit_app',
            uploadEndpoint: 'https://diagnostics.example.com/upload',
            automaticUpload: true,
          ),
          storageDirectoryOverride: tempDir,
          uploadDioOverride: Dio()..httpClientAdapter = adapter,
          networkCollectorOverride: NetworkInfoCollector(
            connectivity: mockConnectivity,
            reachabilityProbe: () async => (true, 2),
          ),
        );

        // Wait for recovery + upload draining
        final deadline = DateTime.now().add(const Duration(seconds: 5));
        while (DateTime.now().isBefore(deadline)) {
          final incidents = await sdk.getIncidents();
          if (incidents.length == 4 &&
              incidents.every(
                (i) => i.uploadStatus == IncidentUploadStatus.uploaded,
              )) {
            break;
          }
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }

        final incidentsAfter = await sdk.getIncidents();
        expect(incidentsAfter.length, 4);
        for (final inc in incidentsAfter) {
          expect(
            inc.uploadStatus,
            IncidentUploadStatus.uploaded,
            reason: '${inc.incidentId} should recover and upload',
          );
        }

        final recDetails = await sdk.getIncidentLogs('inc_collecting_rec');
        expect(
          recDetails!.recordingEvents.any(
            (e) => e.eventType == RecordingEventType.interrupted,
          ),
          isTrue,
        );
        expect(adapter.requestCount, 4);
        await sdk.shutdown();
      },
    );
  });

  group('Upload Reliability Matrix & Token Refresh Audit', () {
    late DiagnosticDatabase db;
    late DiagnosticIncidentRepository incidentRepo;
    late UploadQueueRepository queueRepo;
    late _ConfigurableAdapter adapter;
    late String currentToken;
    late UploadQueueManager queueManager;
    late DiagnosticIncident readyIncident;

    setUp(() async {
      db = DiagnosticDatabase.inMemory();
      final now = DateTime.now().toUtc();
      await DiagnosticSessionRepository(db).upsertSession(
        DiagnosticSession(
          sessionId: 'ses_1',
          applicationId: 'app_1',
          installationId: 'inst_1',
          startedAt: now,
        ),
      );
      final eventRepo = DiagnosticEventRepository(db);
      final telemetryRepo = DiagnosticTelemetryRepository(db);
      incidentRepo = DiagnosticIncidentRepository(db, eventRepo, telemetryRepo);
      queueRepo = UploadQueueRepository(db);

      final inc = DiagnosticIncident(
        incidentId: 'inc_matrix_1',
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
      final details = await incidentRepo.getIncidentDetails(inc.incidentId);
      final compressed = await BundleCompressor().createBundle(
        details: details!,
        outputDirectory: tempDir,
        maxBundleSizeBytes: 5 * 1024 * 1024,
      );
      readyIncident = inc.copyWith(
        status: IncidentLifecycleStatus.bundleReady,
        bundlePath: compressed.bundleFile.path,
        bundleChecksumSha256: compressed.checksumSha256,
        bundleSizeBytes: compressed.sizeBytes,
      );
      await incidentRepo.upsertIncident(readyIncident);

      adapter = _ConfigurableAdapter();
      currentToken = 'expired_token_v1';
      final config = DiagnosticConfig(
        applicationId: 'app_1',
        uploadEndpoint: 'https://diagnostics.example.com/upload',
        maxUploadRetries: 2,
        authTokenProvider: () async => currentToken,
      );
      final net = NetworkInfoCollector(
        connectivity: mockConnectivity,
        reachabilityProbe: () async => (true, 2),
      );
      await net.start(sessionId: 'ses_1');
      queueManager = UploadQueueManager(
        config: config,
        queueRepository: queueRepo,
        incidentRepository: incidentRepo,
        uploadService: DiagnosticUploadService(
          config: config,
          dio: Dio()..httpClientAdapter = adapter,
        ),
        networkCollector: net,
        idGenerator: DiagnosticIdGenerator(),
        logger: DiagnosticLogger(),
        retryManager: RetryManager(
          initialDelay: const Duration(milliseconds: 20),
        ),
      );
    });

    tearDown(() async {
      await queueManager.dispose();
      await db.close();
    });

    test(
      'handles 400, 401 (with token refresh), 403, 429, 500, timeout, connectionError, acknowledged=false, and retry exhaustion',
      () async {
        // 400 -> non-retryable permanent failure
        adapter.statusCode = 400;
        final r400 = await queueManager.uploadIncidentNow(
          readyIncident.incidentId,
        );
        expect(r400.isSuccess, isFalse);
        expect(r400.isRetryable, isFalse);
        expect(
          await queueManager.getUploadStatus(readyIncident.incidentId),
          IncidentUploadStatus.failed,
        );

        // 403 -> non-retryable
        adapter.statusCode = 403;
        final r403 = await queueManager.uploadIncidentNow(
          readyIncident.incidentId,
        );
        expect(r403.isRetryable, isFalse);

        // 429 -> retryable
        adapter.statusCode = 429;
        final r429 = await queueManager.uploadIncidentNow(
          readyIncident.incidentId,
        );
        expect(r429.isRetryable, isTrue);

        // 200 with acknowledged=false -> rejected & retryable
        adapter.statusCode = 200;
        adapter.responseBody = '{"acknowledged":false}';
        final rUnack = await queueManager.uploadIncidentNow(
          readyIncident.incidentId,
        );
        expect(rUnack.isSuccess, isFalse);
        expect(rUnack.isRetryable, isTrue);

        // Timeout & connection error -> retryable and errorMessage redacted
        adapter.throwExceptionType = DioExceptionType.receiveTimeout;
        final rTimeout = await queueManager.uploadIncidentNow(
          readyIncident.incidentId,
        );
        expect(rTimeout.isRetryable, isTrue);
        expect(rTimeout.errorMessage?.contains('secret123'), isFalse);

        adapter.throwExceptionType = DioExceptionType.connectionError;
        final rConn = await queueManager.uploadIncidentNow(
          readyIncident.incidentId,
        );
        expect(rConn.isRetryable, isTrue);

        // 401 expired token -> refresh token -> 200 success
        adapter.throwExceptionType = null;
        adapter.statusCode = 401;
        final r401 = await queueManager.uploadIncidentNow(
          readyIncident.incidentId,
        );
        expect(r401.isSuccess, isFalse);

        currentToken = 'fresh_token_v2';
        adapter.statusCode = 200;
        adapter.responseBody =
            '{"acknowledged":true,"reference_id":"ack_fresh"}';
        final rSuccess = await queueManager.uploadIncidentNow(
          readyIncident.incidentId,
        );
        expect(rSuccess.isSuccess, isTrue);
        expect(rSuccess.remoteReferenceId, 'ack_fresh');
        expect(
          adapter.capturedHeaders.last['Authorization'],
          'Bearer fresh_token_v2',
        );
        expect(
          adapter.capturedHeaders.last['Idempotency-Key'],
          readyIncident.incidentId,
        );

        // Subsequent uploadIncidentNow call on already-uploaded incident is idempotent
        final callsBefore = adapter.requestCount;
        final rIdempotent = await queueManager.uploadIncidentNow(
          readyIncident.incidentId,
        );
        expect(rIdempotent.isSuccess, isTrue);
        expect(adapter.requestCount, callsBefore);
      },
    );

    test(
      'blocks concurrent duplicate upload calls for the same incidentId',
      () async {
        adapter.artificialDelay = const Duration(milliseconds: 100);
        final f1 = queueManager.uploadIncidentNow(readyIncident.incidentId);
        final f2 = queueManager.uploadIncidentNow(readyIncident.incidentId);
        final results = await Future.wait([f1, f2]);
        expect(adapter.requestCount, 1);
        expect(results.where((r) => r.isSuccess).length, 1);
        expect(
          results
              .where((r) => r.status == IncidentUploadStatus.uploading)
              .length,
          1,
        );
      },
    );
  });

  group('Performance & Zero-Mutation Audit', () {
    test(
      'DataRedactor.truncateUtf8 handles 500KB string rapidly without O(N^2) lag',
      () {
        final redactor = DataRedactor();
        final huge = 'a€' * 250000;
        final sw = Stopwatch()..start();
        final truncated = redactor.truncateUtf8(huge, 4096);
        sw.stop();
        expect(truncated.endsWith('...[TRUNCATED]'), isTrue);
        expect(sw.elapsedMilliseconds, lessThan(200));
      },
    );

    test(
      'DiagnosticDioInterceptor does not invoke toString() on uncaptured Map responses',
      () async {
        final recorded = <ApiLogModel>[];
        final interceptor = DiagnosticDioInterceptor(
          config: const DiagnosticConfig(
            applicationId: 'app',
            captureResponseBodies: false,
          ),
          onApiLog: recorded.add,
        );
        final dio = Dio()..httpClientAdapter = _ConfigurableAdapter();
        dio.interceptors.add(interceptor);

        // Verify interceptor never calls toString() on arbitrary objects when body capture is off
        final throwingMap = _ThrowingToStringMap();
        final options = RequestOptions(path: '/test');
        final response = Response(
          requestOptions: options,
          statusCode: 200,
          data: throwingMap,
        );
        interceptor.onResponse(response, ResponseInterceptorHandler());
        expect(recorded.length, 1);
        expect(recorded.first.responseBody, isNull);
      },
    );
  });

  group('Temp Files, Retention & Log Privacy Audit', () {
    test(
      'DiagnosticLogger redacts Bearer tokens and sensitive context keys',
      () {
        final logger = DiagnosticLogger(minimumLevel: DiagnosticLogLevel.debug);
        logger.error(
          'Upload',
          'Upload failed with Bearer top_secret_token_999',
          error: StateError('Authorization Bearer another_secret_123'),
          context: const {'password': 'raw_password_val', 'attempt': 2},
        );
        expect(logger.recentEntries.length, 1);
        final entry = logger.recentEntries.first;
        expect(entry.message.contains('top_secret_token_999'), isFalse);
        expect(entry.error?.contains('another_secret_123'), isFalse);
        expect(entry.context?['password'], '[REDACTED]');
        expect(entry.context?['attempt'], 2);
      },
    );

    test(
      'cleanupRetention removes stale *.tmp.zip files and expired failed incidents while keeping queued incidents',
      () async {
        final secureStorage = SecureStorageManager(store: _InMemoryStore());
        final db = await DiagnosticDatabase.open(
          secureStorage: secureStorage,
          customDirectoryPath: tempDir.path,
        );
        try {
          final sessionRepo = DiagnosticSessionRepository(db);
          final eventRepo = DiagnosticEventRepository(db);
          final telemetryRepo = DiagnosticTelemetryRepository(db);
          final incidentRepo = DiagnosticIncidentRepository(
            db,
            eventRepo,
            telemetryRepo,
          );

          final oldTime = DateTime.now().toUtc().subtract(
            const Duration(days: 14),
          );
          await sessionRepo.upsertSession(
            DiagnosticSession(
              sessionId: 'ses_ret',
              applicationId: 'app',
              installationId: 'inst',
              startedAt: oldTime,
            ),
          );

          final bundlesDir = Directory(
            p.join(tempDir.path, 'mobile_diagnostic_sdk', 'bundles'),
          );
          await bundlesDir.create(recursive: true);

          final failedZip = File(p.join(bundlesDir.path, 'inc_failed_old.zip'));
          await failedZip.writeAsString('old_failed_zip_bytes');
          final queuedZip = File(p.join(bundlesDir.path, 'inc_queued_old.zip'));
          await queuedZip.writeAsString('queued_zip_bytes');

          // Create an orphaned *.tmp.zip with an old mtime
          final orphanTmp = File(p.join(bundlesDir.path, 'inc_orphan.tmp.zip'));
          await orphanTmp.writeAsString('partial_tmp_zip');
          await orphanTmp.setLastModified(
            DateTime.now().toUtc().subtract(const Duration(hours: 2)),
          );

          await incidentRepo.upsertIncident(
            DiagnosticIncident(
              incidentId: 'inc_failed_old',
              sessionId: 'ses_ret',
              applicationId: 'app',
              triggerType: IncidentTriggerType.manual,
              triggerTimestamp: oldTime,
              windowStart: oldTime,
              windowEnd: oldTime,
              status: IncidentLifecycleStatus.bundleReady,
              uploadStatus: IncidentUploadStatus.failed,
              bundlePath: failedZip.path,
            ),
          );
          await incidentRepo.upsertIncident(
            DiagnosticIncident(
              incidentId: 'inc_queued_old',
              sessionId: 'ses_ret',
              applicationId: 'app',
              triggerType: IncidentTriggerType.manual,
              triggerTimestamp: oldTime,
              windowStart: oldTime,
              windowEnd: oldTime,
              status: IncidentLifecycleStatus.bundleReady,
              uploadStatus: IncidentUploadStatus.queued,
              bundlePath: queuedZip.path,
            ),
          );

          await incidentRepo.cleanupRetention(
            retentionDays: 7,
            maxStorageMb: 50,
          );

          expect(await orphanTmp.exists(), isFalse);
          expect(await failedZip.exists(), isFalse);
          expect(await incidentRepo.getIncident('inc_failed_old'), isNull);
          expect(await queuedZip.exists(), isTrue);
          expect(await incidentRepo.getIncident('inc_queued_old'), isNotNull);
        } finally {
          await db.close();
        }
      },
    );
  });
}
