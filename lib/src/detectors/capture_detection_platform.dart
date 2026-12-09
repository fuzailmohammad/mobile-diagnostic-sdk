import 'dart:async';

import 'package:flutter/services.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import '../core/diagnostic_constants.dart';
import '../models/capture_event.dart';

/// Platform interface for native screenshot detection, screen recording
/// monitoring, and privacy-safe device telemetry.
abstract class CaptureDetectionPlatform extends PlatformInterface {
  /// Constructs a [CaptureDetectionPlatform].
  CaptureDetectionPlatform() : super(token: _token);

  static final Object _token = Object();

  static CaptureDetectionPlatform _instance =
      MethodChannelCaptureDetectionPlatform();

  /// The default instance of [CaptureDetectionPlatform] to use.
  static CaptureDetectionPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [CaptureDetectionPlatform].
  static set instance(CaptureDetectionPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Broadcast stream of native capture signals (`SCREENSHOT_DETECTED`,
  /// `SCREEN_RECORDING_STARTED`, `SCREEN_RECORDING_STOPPED`).
  Stream<NativeCaptureEvent> get captureEvents;

  /// Starts native screenshot and/or screen recording detection.
  Future<Map<String, dynamic>> startCaptureDetection({
    required bool enableScreenshots,
    required bool enableRecording,
  });

  /// Stops native capture listeners and unregisters OS observers.
  Future<void> stopCaptureDetection();

  /// Queries whether the screen is currently reported as captured/recorded.
  Future<bool> isScreenBeingRecorded();

  /// Queries native capture detection capabilities and OS limitations.
  Future<Map<String, dynamic>> getCapabilities();

  /// Collects native hardware/OS telemetry (battery, storage, memory, arch).
  Future<Map<String, dynamic>> getPlatformTelemetry();
}

/// Default [MethodChannel] / [EventChannel] implementation of
/// [CaptureDetectionPlatform].
class MethodChannelCaptureDetectionPlatform extends CaptureDetectionPlatform {
  /// Creates a [MethodChannelCaptureDetectionPlatform].
  MethodChannelCaptureDetectionPlatform({
    MethodChannel? methodChannel,
    EventChannel? eventChannel,
  }) : _methodChannel =
           methodChannel ??
           const MethodChannel(DiagnosticConstants.methodChannelName),
       _eventChannel =
           eventChannel ??
           const EventChannel(DiagnosticConstants.eventChannelName);

  final MethodChannel _methodChannel;
  final EventChannel _eventChannel;

  Stream<NativeCaptureEvent>? _cachedStream;

  @override
  Stream<NativeCaptureEvent> get captureEvents {
    return _cachedStream ??= _eventChannel
        .receiveBroadcastStream()
        .where((event) => event is Map)
        .map((event) => NativeCaptureEvent.fromPlatformMap(event as Map));
  }

  @override
  Future<Map<String, dynamic>> startCaptureDetection({
    required bool enableScreenshots,
    required bool enableRecording,
  }) async {
    try {
      final raw = await _methodChannel.invokeMapMethod<String, dynamic>(
        'startCaptureDetection',
        <String, dynamic>{
          'enableScreenshots': enableScreenshots,
          'enableRecording': enableRecording,
        },
      );
      return raw ?? const <String, dynamic>{};
    } on MissingPluginException {
      return const <String, dynamic>{'started': false, 'unsupported': true};
    }
  }

  @override
  Future<void> stopCaptureDetection() async {
    try {
      await _methodChannel.invokeMethod<void>('stopCaptureDetection');
    } on MissingPluginException {
      // No-op on unsupported platforms or test hosts without channel mocks.
    }
  }

  @override
  Future<bool> isScreenBeingRecorded() async {
    try {
      final result = await _methodChannel.invokeMethod<bool>(
        'isScreenBeingRecorded',
      );
      return result ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<Map<String, dynamic>> getCapabilities() async {
    try {
      final raw = await _methodChannel.invokeMapMethod<String, dynamic>(
        'getCapabilities',
      );
      return raw ?? const <String, dynamic>{};
    } on MissingPluginException {
      return const <String, dynamic>{};
    }
  }

  @override
  Future<Map<String, dynamic>> getPlatformTelemetry() async {
    try {
      final raw = await _methodChannel.invokeMapMethod<String, dynamic>(
        'getPlatformTelemetry',
      );
      return raw ?? const <String, dynamic>{};
    } on MissingPluginException {
      return const <String, dynamic>{};
    }
  }
}
