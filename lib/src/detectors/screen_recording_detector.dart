import 'dart:async';

import '../core/diagnostic_logger.dart';
import '../models/capture_event.dart';
import 'capture_detection_platform.dart';

/// Monitors native screen recording / capture state changes and maintains
/// deduplicated recording status.
class ScreenRecordingDetector {
  /// Creates a [ScreenRecordingDetector].
  ScreenRecordingDetector({
    CaptureDetectionPlatform? platform,
    DiagnosticLogger? logger,
  }) : _platform = platform ?? CaptureDetectionPlatform.instance,
       _logger = logger ?? DiagnosticLogger();

  final CaptureDetectionPlatform _platform;
  final DiagnosticLogger _logger;

  final StreamController<NativeCaptureEvent> _controller =
      StreamController<NativeCaptureEvent>.broadcast();

  StreamSubscription<NativeCaptureEvent>? _subscription;
  bool _isActive = false;
  bool _isRecording = false;

  /// Broadcast stream of recording start/stop transitions.
  Stream<NativeCaptureEvent> get onRecordingChanged => _controller.stream;

  /// Whether detector subscription is currently active.
  bool get isActive => _isActive;

  /// Current tracked recording state.
  bool get isRecording => _isRecording;

  /// Starts observing screen recording state changes and queries initial state.
  Future<void> start({bool? initialIsRecording}) async {
    if (_isActive) {
      return;
    }
    _isActive = true;
    _subscription = _platform.captureEvents
        .where(
          (event) =>
              event.kind == NativeCaptureEventKind.recordingStarted ||
              event.kind == NativeCaptureEventKind.recordingStopped,
        )
        .listen(
          _handleRecordingEvent,
          onError: (Object error, StackTrace stackTrace) {
            _logger.warning(
              'ScreenRecordingDetector',
              'Error on native recording stream.',
              error: error,
            );
          },
        );

    final initial =
        initialIsRecording ?? await _platform.isScreenBeingRecorded();
    _isRecording = initial;
  }

  void _handleRecordingEvent(NativeCaptureEvent event) {
    if (!_isActive) {
      return;
    }
    final nextRecording = event.kind == NativeCaptureEventKind.recordingStarted;
    if (nextRecording == _isRecording) {
      return;
    }
    _isRecording = nextRecording;
    if (!_controller.isClosed) {
      _controller.add(event);
    }
  }

  /// Stops observing screen recording changes.
  Future<void> stop() async {
    _isActive = false;
    _isRecording = false;
    await _subscription?.cancel();
    _subscription = null;
  }

  /// Releases stream resources.
  Future<void> dispose() async {
    await stop();
    if (!_controller.isClosed) {
      await _controller.close();
    }
  }
}
