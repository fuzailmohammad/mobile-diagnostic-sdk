import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_diagnostic_sdk/src/core/diagnostic_constants.dart';
import 'package:mobile_diagnostic_sdk/src/detectors/capture_detection_platform.dart';
import 'package:mobile_diagnostic_sdk/src/models/capture_event.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _FakeCaptureDetectionPlatform extends CaptureDetectionPlatform
    with MockPlatformInterfaceMixin {
  final StreamController<NativeCaptureEvent> _controller =
      StreamController<NativeCaptureEvent>.broadcast();

  bool started = false;
  bool recording = false;

  @override
  Stream<NativeCaptureEvent> get captureEvents => _controller.stream;

  @override
  Future<Map<String, dynamic>> startCaptureDetection({
    required bool enableScreenshots,
    required bool enableRecording,
  }) async {
    started = true;
    return {'started': true, 'isRecording': recording};
  }

  @override
  Future<void> stopCaptureDetection() async {
    started = false;
  }

  @override
  Future<bool> isScreenBeingRecorded() async => recording;

  @override
  Future<Map<String, dynamic>> getCapabilities() async => {
    'platform': 'android',
    'supportsOfficialScreenshotDetection': true,
  };

  @override
  Future<Map<String, dynamic>> getPlatformTelemetry() async => {
    'platform': 'android',
    'batteryLevel': 88,
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final initialPlatform = CaptureDetectionPlatform.instance;

  tearDown(() {
    CaptureDetectionPlatform.instance = initialPlatform;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel(DiagnosticConstants.methodChannelName),
          null,
        );
  });

  test('MethodChannelCaptureDetectionPlatform is the default instance', () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelCaptureDetectionPlatform>(),
    );
  });

  test('invokes native MethodChannel methods cleanly', () async {
    final recordedCalls = <String>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel(DiagnosticConstants.methodChannelName),
          (MethodCall call) async {
            recordedCalls.add(call.method);
            switch (call.method) {
              case 'startCaptureDetection':
                return <String, dynamic>{'started': true, 'isRecording': false};
              case 'isScreenBeingRecorded':
                return true;
              case 'getCapabilities':
                return <String, dynamic>{'platform': 'ios'};
              case 'getPlatformTelemetry':
                return <String, dynamic>{'batteryLevel': 95};
              case 'stopCaptureDetection':
                return true;
              default:
                return null;
            }
          },
        );

    final platform = MethodChannelCaptureDetectionPlatform();
    final startRes = await platform.startCaptureDetection(
      enableScreenshots: true,
      enableRecording: true,
    );
    expect(startRes['started'], isTrue);
    expect(await platform.isScreenBeingRecorded(), isTrue);
    expect((await platform.getCapabilities())['platform'], 'ios');
    expect((await platform.getPlatformTelemetry())['batteryLevel'], 95);
    await platform.stopCaptureDetection();

    expect(recordedCalls, [
      'startCaptureDetection',
      'isScreenBeingRecorded',
      'getCapabilities',
      'getPlatformTelemetry',
      'stopCaptureDetection',
    ]);
  });

  test('allows swapping CaptureDetectionPlatform.instance for tests', () async {
    final fake = _FakeCaptureDetectionPlatform();
    CaptureDetectionPlatform.instance = fake;
    final res = await CaptureDetectionPlatform.instance.startCaptureDetection(
      enableScreenshots: true,
      enableRecording: true,
    );
    expect(res['started'], isTrue);
    expect(fake.started, isTrue);
  });
}
