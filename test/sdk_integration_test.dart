import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';
import 'package:mobile_diagnostic_sdk/src/collectors/network_info_collector.dart';
import 'package:mobile_diagnostic_sdk/src/database/diagnostic_database.dart';
import 'package:mobile_diagnostic_sdk/src/detectors/capture_detection_platform.dart';
import 'package:mobile_diagnostic_sdk/src/models/capture_event.dart';
import 'package:mobile_diagnostic_sdk/src/security/secure_storage_manager.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _TestCapturePlatform extends CaptureDetectionPlatform
    with MockPlatformInterfaceMixin {
  final StreamController<NativeCaptureEvent> _controller =
      StreamController<NativeCaptureEvent>.broadcast();

  bool isStarted = false;
  bool currentRecording = false;

  void emit(NativeCaptureEvent event) {
    if (event.kind == NativeCaptureEventKind.recordingStarted) {
      currentRecording = true;
    } else if (event.kind == NativeCaptureEventKind.recordingStopped) {
      currentRecording = false;
    }
    _controller.add(event);
  }

  @override
  Stream<NativeCaptureEvent> get captureEvents => _controller.stream;

  @override
  Future<Map<String, dynamic>> startCaptureDetection({
    required bool enableScreenshots,
    required bool enableRecording,
  }) async {
    isStarted = true;
    return {'started': true, 'isRecording': currentRecording};
  }

  @override
  Future<void> stopCaptureDetection() async {
    isStarted = false;
  }

  @override
  Future<bool> isScreenBeingRecorded() async => currentRecording;

  @override
  Future<Map<String, dynamic>> getCapabilities() async => {
    'platform': 'android',
    'supportsOfficialScreenshotDetection': true,
    'supportsOfficialScreenRecordingDetection': true,
  };

  @override
  Future<Map<String, dynamic>> getPlatformTelemetry() async => {
    'platform': 'android',
    'batteryLevel': 91,
  };
}

class _InMemoryStore implements SecureKeyValueStore {
  final Map<String, String> _data = {};

  @override
  Future<void> delete(String key) async => _data.remove(key);

  @override
  Future<String?> read(String key) async => _data[key];

  @override
  Future<void> write(String key, String value) async => _data[key] = value;
}

class _MockConnectivity extends Mock implements Connectivity {}

class _FakeBackendAdapter implements HttpClientAdapter {
  int statusCode = 200;
  int uploadCalls = 0;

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
    if (options.uri.path == '/diagnostics') {
      uploadCalls++;
      return ResponseBody.fromString(
        '{"reference_id":"srv_$uploadCalls"}',
        statusCode,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      );
    }
    if (options.uri.path == '/api/loan') {
      return ResponseBody.fromString(
        '{"eligible":true}',
        200,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      );
    }
    return ResponseBody.fromString('{}', 404);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late Directory tempDir;
  late _FakeBackendAdapter backendAdapter;
  late _TestCapturePlatform capturePlatform;
  late _MockConnectivity mockConnectivity;
  late StreamController<List<ConnectivityResult>> connectivityStream;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('mds_sdk_integ_');
    backendAdapter = _FakeBackendAdapter();
    capturePlatform = _TestCapturePlatform();
    mockConnectivity = _MockConnectivity();
    connectivityStream = StreamController<List<ConnectivityResult>>.broadcast();
    when(
      () => mockConnectivity.onConnectivityChanged,
    ).thenAnswer((_) => connectivityStream.stream);
    when(
      () => mockConnectivity.checkConnectivity(),
    ).thenAnswer((_) async => [ConnectivityResult.wifi]);
  });

  tearDown(() async {
    await connectivityStream.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  MobileDiagnosticSdk createTestSdk() {
    return MobileDiagnosticSdk.forTesting(
      platform: capturePlatform,
      secureStorage: SecureStorageManager(store: _InMemoryStore()),
    );
  }

  Future<void> initSdk(
    MobileDiagnosticSdk sdk, {
    DiagnosticDatabase? db,
    bool automaticUpload = true,
  }) {
    final netCollector = NetworkInfoCollector(
      connectivity: mockConnectivity,
      reachabilityProbe: () async => (true, 4),
    );
    final uploadDio = Dio()..httpClientAdapter = backendAdapter;
    return sdk.initialize(
      DiagnosticConfig(
        applicationId: 'test_app',
        uploadEndpoint: 'https://diagnostics.example.com/diagnostics',
        automaticUpload: automaticUpload,
        preEventSeconds: 300,
        postEventSeconds: 0,
        mergeWindowSeconds: 0,
      ),
      databaseOverride: db ?? DiagnosticDatabase.inMemory(),
      storageDirectoryOverride: tempDir,
      uploadDioOverride: uploadDio,
      networkCollectorOverride: netCollector,
    );
  }

  test(
    'idempotent initialization, Dio deduplication, screenshot -> bundle -> upload, and clean shutdown/reinit',
    () async {
      final originalErrorHandler = FlutterError.onError;
      final sdk = createTestSdk();
      final db = DiagnosticDatabase.inMemory();

      await initSdk(sdk, db: db);
      // Second initialize call must be idempotent.
      await initSdk(sdk, db: db);
      expect(sdk.isInitialized, isTrue);

      final dio = Dio()..httpClientAdapter = backendAdapter;
      sdk.attachDio(dio);
      sdk.attachDio(dio); // Duplicate attach prevented
      expect(dio.interceptors.whereType<DiagnosticDioInterceptor>().length, 1);

      await dio.get<String>('https://api.example.com/api/loan');
      sdk.reportEvent(eventName: 'STEP_COMPLETED', data: {'step': 1});

      final uploadedFuture = sdk.onUploadStatusChanged.firstWhere(
        (r) => r.status == IncidentUploadStatus.uploaded,
      );

      // Emit native screenshot event
      capturePlatform.emit(
        NativeCaptureEvent(
          kind: NativeCaptureEventKind.screenshot,
          timestamp: DateTime.now().toUtc(),
          platform: 'android',
          detectionMethod: 'Activity.ScreenCaptureCallback',
        ),
      );

      final uploadResult = await uploadedFuture.timeout(
        const Duration(seconds: 5),
      );
      expect(uploadResult.isSuccess, isTrue);
      expect(backendAdapter.uploadCalls, 1);

      final incidents = await sdk.getIncidents();
      expect(incidents.length, 1);
      final details = await sdk.getIncidentLogs(incidents.first.incidentId);
      expect(details, isNotNull);
      expect(
        details!.events.any(
          (e) => e.eventType == DiagnosticEventTypes.screenshotDetected,
        ),
        isTrue,
      );
      expect(details.apiLogs.length, 1);

      await sdk.shutdown();
      expect(sdk.isInitialized, isFalse);
      expect(FlutterError.onError == originalErrorHandler, isTrue);

      // Reinitialize cleanly after shutdown
      final db2 = DiagnosticDatabase.inMemory();
      await initSdk(sdk, db: db2);
      expect(sdk.isInitialized, isTrue);
      await sdk.shutdown();
      await db.close();
      await db2.close();
    },
  );

  test(
    'recording start/stop generates incident and suppresses duplicate starts',
    () async {
      final sdk = createTestSdk();
      final db = DiagnosticDatabase.inMemory();
      await initSdk(sdk, db: db, automaticUpload: false);

      final recordingEvents = <RecordingEventModel>[];
      final sub = sdk.onRecordingChanged.listen(recordingEvents.add);
      final queuedFuture = sdk.onUploadStatusChanged.firstWhere(
        (r) => r.status == IncidentUploadStatus.queued,
      );

      final t0 = DateTime.now().toUtc();
      capturePlatform.emit(
        NativeCaptureEvent(
          kind: NativeCaptureEventKind.recordingStarted,
          timestamp: t0,
          platform: 'ios',
          detectionMethod: 'UIWindowScene.sceneCaptureState',
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 80));

      // Duplicate start while active must be ignored
      capturePlatform.emit(
        NativeCaptureEvent(
          kind: NativeCaptureEventKind.recordingStarted,
          timestamp: t0.add(const Duration(milliseconds: 20)),
          platform: 'ios',
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 80));
      expect(sdk.isScreenRecordingActive, isTrue);

      capturePlatform.emit(
        NativeCaptureEvent(
          kind: NativeCaptureEventKind.recordingStopped,
          timestamp: t0.add(const Duration(seconds: 3)),
          platform: 'ios',
        ),
      );

      await queuedFuture.timeout(const Duration(seconds: 5));

      expect(sdk.isScreenRecordingActive, isFalse);
      expect(recordingEvents.length, 2);
      expect(recordingEvents.first.eventType, RecordingEventType.started);
      expect(recordingEvents.last.eventType, RecordingEventType.stopped);

      final incidents = await sdk.getIncidents();
      expect(incidents.length, 1);
      expect(incidents.first.triggerType, IncidentTriggerType.screenRecording);
      expect(incidents.first.status, IncidentLifecycleStatus.bundleReady);

      await sub.cancel();
      await sdk.shutdown();
      await db.close();
    },
  );

  test(
    'queues uploads while offline and drains automatically when reconnected',
    () async {
      when(
        () => mockConnectivity.checkConnectivity(),
      ).thenAnswer((_) async => [ConnectivityResult.none]);

      final sdk = createTestSdk();
      final db = DiagnosticDatabase.inMemory();
      await initSdk(sdk, db: db, automaticUpload: true);

      final incident = await sdk.triggerManualIncident(
        finalizeImmediately: true,
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(backendAdapter.uploadCalls, 0);
      expect(
        await sdk.getUploadStatus(incident.incidentId),
        IncidentUploadStatus.queued,
      );

      final uploadedFuture = sdk.onUploadStatusChanged.firstWhere(
        (r) => r.incidentId == incident.incidentId && r.isSuccess,
      );

      // Restore connectivity -> queue drains automatically
      when(
        () => mockConnectivity.checkConnectivity(),
      ).thenAnswer((_) async => [ConnectivityResult.wifi]);
      connectivityStream.add([ConnectivityResult.wifi]);

      final res = await uploadedFuture.timeout(const Duration(seconds: 5));
      expect(res.isSuccess, isTrue);
      expect(backendAdapter.uploadCalls, 1);

      await sdk.shutdown();
      await db.close();
    },
  );

  test(
    'failed upload preserves incident locally and succeeds on manual retry',
    () async {
      backendAdapter.statusCode = 500;
      final sdk = createTestSdk();
      final db = DiagnosticDatabase.inMemory();
      await initSdk(sdk, db: db, automaticUpload: false);

      final incident = await sdk.triggerManualIncident(
        finalizeImmediately: true,
      );
      final failedRes = await sdk.uploadIncident(incident.incidentId);
      expect(failedRes.isSuccess, isFalse);
      expect(failedRes.httpStatusCode, 500);

      // Server recovers -> manual upload succeeds
      backendAdapter.statusCode = 200;
      final retryRes = await sdk.uploadIncident(incident.incidentId);
      expect(retryRes.isSuccess, isTrue);
      expect(
        await sdk.getUploadStatus(incident.incidentId),
        IncidentUploadStatus.uploaded,
      );

      await sdk.shutdown();
      await db.close();
    },
  );
}
