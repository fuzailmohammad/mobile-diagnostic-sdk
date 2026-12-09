import '../utils/timestamp_utils.dart';

/// Kind of native capture signal emitted by Android or iOS.
enum NativeCaptureEventKind { screenshot, recordingStarted, recordingStopped }

/// Raw capture signal delivered from the native platform channel.
class NativeCaptureEvent {
  /// Creates a [NativeCaptureEvent].
  const NativeCaptureEvent({
    required this.kind,
    required this.timestamp,
    required this.platform,
    this.detectionMethod,
    this.osVersion,
    this.metadata = const <String, dynamic>{},
  });

  /// Capture signal kind.
  final NativeCaptureEventKind kind;

  /// UTC timestamp reported by or normalized from the native layer.
  final DateTime timestamp;

  /// Platform name (`android`, `ios`).
  final String platform;

  /// Platform API used for detection (e.g., `ScreenCaptureCallback`,
  /// `RecordingCallback`, `UIApplication.userDidTakeScreenshotNotification`,
  /// `UIScreen.capturedDidChangeNotification`).
  final String? detectionMethod;

  /// Native OS API level or version string.
  final String? osVersion;

  /// Extra non-sensitive platform metadata.
  final Map<String, dynamic> metadata;

  /// Parses a [NativeCaptureEvent] from a platform channel map payload.
  factory NativeCaptureEvent.fromPlatformMap(Map<dynamic, dynamic> raw) {
    final typeStr = raw['type']?.toString() ?? '';
    final kind = switch (typeStr) {
      'SCREENSHOT_DETECTED' => NativeCaptureEventKind.screenshot,
      'SCREEN_RECORDING_STARTED' => NativeCaptureEventKind.recordingStarted,
      'SCREEN_RECORDING_STOPPED' => NativeCaptureEventKind.recordingStopped,
      _ => NativeCaptureEventKind.screenshot,
    };

    final tsMillis = (raw['timestampMillis'] as num?)?.toInt();
    final timestamp = tsMillis != null
        ? TimestampUtils.fromUtcMillis(tsMillis)
        : (TimestampUtils.tryParseUtc(raw['timestamp']?.toString()) ??
              TimestampUtils.nowUtc());

    final rawMeta = raw['metadata'];
    final metadata = rawMeta is Map
        ? rawMeta.map((k, v) => MapEntry(k.toString(), v))
        : const <String, dynamic>{};

    return NativeCaptureEvent(
      kind: kind,
      timestamp: timestamp,
      platform: raw['platform']?.toString() ?? 'unknown',
      detectionMethod: raw['detectionMethod']?.toString(),
      osVersion: raw['osVersion']?.toString(),
      metadata: metadata,
    );
  }
}
