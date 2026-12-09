import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';
import 'package:mobile_diagnostic_sdk/src/models/capture_event.dart';
import 'package:mobile_diagnostic_sdk/src/utils/diagnostic_id_generator.dart';

void main() {
  group('DiagnosticConfigValidator', () {
    test('accepts valid HTTPS configuration', () {
      const config = DiagnosticConfig(
        applicationId: 'fintech_app',
        uploadEndpoint: 'https://diagnostics.example.com/v1/incidents',
      );
      final result = DiagnosticConfigValidator.validate(config);
      expect(result.isValid, isTrue);
      expect(result.errors, isEmpty);
    });

    test('rejects empty applicationId and plain HTTP remote endpoints', () {
      const config = DiagnosticConfig(
        applicationId: '  ',
        uploadEndpoint: 'http://insecure.example.com/upload',
        preEventSeconds: -1,
        maxStorageMb: 1,
      );
      final result = DiagnosticConfigValidator.validate(config);
      expect(result.isValid, isFalse);
      expect(result.errors.length, greaterThanOrEqualTo(4));
    });

    test(
      'allows localhost HTTP only when allowInsecureLocalhostUpload is true',
      () {
        const blocked = DiagnosticConfig(
          applicationId: 'demo',
          uploadEndpoint: 'http://127.0.0.1:8080/upload',
        );
        expect(DiagnosticConfigValidator.validate(blocked).isValid, isFalse);

        const allowed = DiagnosticConfig(
          applicationId: 'demo',
          uploadEndpoint: 'http://127.0.0.1:8080/upload',
          allowInsecureLocalhostUpload: true,
        );
        expect(DiagnosticConfigValidator.validate(allowed).isValid, isTrue);
      },
    );

    test('combines uploadBaseUrl and relative uploadEndpoint', () {
      const config = DiagnosticConfig(
        applicationId: 'demo',
        uploadBaseUrl: 'https://api.example.com/',
        uploadEndpoint: '/diagnostics/upload',
      );
      expect(
        config.resolvedUploadUrl,
        equals('https://api.example.com/diagnostics/upload'),
      );
      expect(DiagnosticConfigValidator.validate(config).isValid, isTrue);
    });
  });

  group('DiagnosticRemoteConfig', () {
    test('parses JSON and enforces privacy and consent boundaries', () {
      final remote = DiagnosticRemoteConfig.fromJson({
        'diagnostics_enabled': true,
        'capture': {
          'screenshots': false,
          'recordings': true,
          'api_logs': true,
          'navigation': false,
          'network': true,
          'errors': true,
        },
        'incident': {
          'pre_event_seconds': 180,
          'post_event_seconds': 30,
          'merge_window_seconds': 10,
        },
        'upload': {'mode': 'manual', 'wifi_only': true, 'max_retries': 3},
        'storage': {'max_storage_mb': 25, 'retention_days': 5},
        'privacy': {
          'capture_request_bodies': true,
          'capture_response_bodies': true,
          'capture_headers': true,
        },
      });

      expect(DiagnosticConfigValidator.validateRemote(remote).isValid, isTrue);

      // Local config has consent=false and body capture=false.
      const baseWithoutConsent = DiagnosticConfig(
        applicationId: 'app',
        hasUserConsent: false,
        captureRequestBodies: false,
        captureResponseBodies: false,
        captureHeaders: false,
      );

      final applied = remote.applyTo(baseWithoutConsent);
      expect(applied.diagnosticsEnabled, isFalse);
      expect(applied.captureRequestBodies, isFalse);
      expect(applied.captureResponseBodies, isFalse);
      expect(applied.captureHeaders, isFalse);
      expect(applied.enableScreenshotDetection, isFalse);
      expect(applied.enableNavigationTracking, isFalse);
      expect(applied.automaticUpload, isFalse);
      expect(applied.wifiOnlyUpload, isTrue);
      expect(applied.preEventSeconds, 180);
      expect(applied.maxUploadRetries, 3);
    });
  });

  group('Model Serialization & ID Generator', () {
    test('round-trips core models through JSON', () {
      final now = DateTime.utc(2026, 12, 9, 10, 0, 0);

      final event = DiagnosticEvent(
        eventId: 'evt_1',
        sessionId: 'ses_1',
        eventType: DiagnosticEventTypes.screenshotDetected,
        timestamp: now,
        platform: 'android',
        route: '/home',
        isRecording: true,
        incidentCorrelationId: 'corr_1',
        attributes: const {'k': 'v'},
      );
      expect(DiagnosticEvent.fromJson(event.toJson()).eventId, 'evt_1');
      expect(DiagnosticEvent.fromJson(event.toJson()).isRecording, isTrue);

      final incident = DiagnosticIncident(
        incidentId: 'inc_1',
        sessionId: 'ses_1',
        applicationId: 'app_1',
        triggerType: IncidentTriggerType.screenshot,
        triggerTimestamp: now,
        windowStart: now.subtract(const Duration(seconds: 300)),
        windowEnd: now.add(const Duration(seconds: 60)),
        status: IncidentLifecycleStatus.bundleReady,
        uploadStatus: IncidentUploadStatus.queued,
        bundleSizeBytes: 2048,
      );
      final parsedInc = DiagnosticIncident.fromJson(incident.toJson());
      expect(parsedInc.triggerType, IncidentTriggerType.screenshot);
      expect(parsedInc.bundleSizeBytes, 2048);

      final device = DeviceInfoModel(
        snapshotId: 'dev_1',
        capturedAt: now,
        installationId: 'inst_1',
        platform: 'ios',
        osName: 'iOS',
        osVersion: '18.1',
        manufacturer: 'Apple',
        model: 'iPhone 16 Pro',
        isPhysicalDevice: true,
      );
      expect(DeviceInfoModel.fromJson(device.toJson()).model, 'iPhone 16 Pro');

      final net = NetworkInfoModel(
        logId: 'net_1',
        sessionId: 'ses_1',
        timestamp: now,
        eventType: DiagnosticEventTypes.networkConnected,
        connectionType: DiagnosticNetworkType.wifi,
        isConnected: true,
        hasInternetReachability: true,
        availableTransports: const [DiagnosticNetworkType.wifi],
      );
      expect(
        NetworkInfoModel.fromJson(net.toJson()).connectionType,
        DiagnosticNetworkType.wifi,
      );

      final capture = NativeCaptureEvent.fromPlatformMap({
        'type': 'SCREEN_RECORDING_STARTED',
        'timestampMillis': now.millisecondsSinceEpoch,
        'platform': 'ios',
        'detectionMethod': 'UIScreen',
      });
      expect(capture.kind, NativeCaptureEventKind.recordingStarted);
    });

    test('generates unique prefixed IDs and 256-bit hex keys', () {
      final gen = DiagnosticIdGenerator();
      final ids = List.generate(100, (_) => gen.generateEventId()).toSet();
      expect(ids.length, 100);
      expect(ids.first.startsWith('evt_'), isTrue);

      final key = gen.generateSecureHexKey(byteLength: 32);
      expect(key.length, 64);
      expect(RegExp(r'^[0-9a-f]{64}$').hasMatch(key), isTrue);
    });
  });
}
