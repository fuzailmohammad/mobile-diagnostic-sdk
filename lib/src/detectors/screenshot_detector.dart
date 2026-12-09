import 'dart:async';

import '../core/diagnostic_logger.dart';
import '../models/capture_event.dart';
import 'capture_detection_platform.dart';

/// Listens to native screenshot signals and exposes a deduplicated stream.
class ScreenshotDetector {
  /// Creates a [ScreenshotDetector].
  ScreenshotDetector({
    CaptureDetectionPlatform? platform,
    DiagnosticLogger? logger,
    Duration deduplicationWindow = const Duration(milliseconds: 500),
  }) : _platform = platform ?? CaptureDetectionPlatform.instance,
       _logger = logger ?? DiagnosticLogger(),
       _deduplicationWindow = deduplicationWindow;

  final CaptureDetectionPlatform _platform;
  final DiagnosticLogger _logger;
  final Duration _deduplicationWindow;

  final StreamController<NativeCaptureEvent> _controller =
      StreamController<NativeCaptureEvent>.broadcast();

  StreamSubscription<NativeCaptureEvent>? _subscription;
  DateTime? _lastScreenshotAt;
  bool _isActive = false;

  /// Stream of deduplicated screenshot detection events.
  Stream<NativeCaptureEvent> get onScreenshot => _controller.stream;

  /// Whether screenshot listening is currently active.
  bool get isActive => _isActive;

  /// Starts subscribing to native screenshot signals.
  void start() {
    if (_isActive) {
      return;
    }
    _isActive = true;
    _subscription = _platform.captureEvents
        .where((event) => event.kind == NativeCaptureEventKind.screenshot)
        .listen(
          _handleScreenshotEvent,
          onError: (Object error, StackTrace stackTrace) {
            _logger.warning(
              'ScreenshotDetector',
              'Error on native screenshot stream.',
              error: error,
            );
          },
        );
  }

  void _handleScreenshotEvent(NativeCaptureEvent event) {
    if (!_isActive) {
      return;
    }
    final now = event.timestamp;
    if (_lastScreenshotAt != null &&
        now.difference(_lastScreenshotAt!).abs() < _deduplicationWindow) {
      _logger.debug(
        'ScreenshotDetector',
        'Suppressed duplicate screenshot signal within deduplication window.',
      );
      return;
    }
    _lastScreenshotAt = now;
    if (!_controller.isClosed) {
      _controller.add(event);
    }
  }

  /// Stops subscribing to native screenshot signals.
  Future<void> stop() async {
    _isActive = false;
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
