import '../utils/timestamp_utils.dart';

/// Privacy-safe device and application environment metadata collected by the SDK.
class DeviceInfoModel {
  /// Creates a [DeviceInfoModel].
  const DeviceInfoModel({
    required this.snapshotId,
    required this.capturedAt,
    required this.installationId,
    required this.platform,
    required this.osName,
    required this.osVersion,
    required this.manufacturer,
    required this.model,
    required this.isPhysicalDevice,
    this.modelIdentifier,
    this.deviceName,
    this.sdkVersion,
    this.appVersion,
    this.buildNumber,
    this.packageIdentifier,
    this.architecture,
    this.screenWidthPx,
    this.screenHeightPx,
    this.screenDensity,
    this.locale,
    this.timeZone,
    this.batteryLevel,
    this.availableStorageBytes,
    this.availableMemoryBytes,
    this.totalMemoryBytes,
  });

  /// Unique snapshot identifier.
  final String snapshotId;

  /// UTC timestamp when the snapshot was captured.
  final DateTime capturedAt;

  /// App-scoped cryptographically random installation ID.
  final String installationId;

  /// Platform name (`android`, `ios`, etc.).
  final String platform;

  /// Operating system display name (`Android`, `iOS`).
  final String osName;

  /// Operating system version string.
  final String osVersion;

  /// Device manufacturer (e.g., `Google`, `Apple`).
  final String manufacturer;

  /// Device marketing or hardware model name.
  final String model;

  /// Hardware model identifier (e.g., `iPhone16,1` or Android `Build.DEVICE`).
  final String? modelIdentifier;

  /// User-assigned device name, collected ONLY when explicitly enabled.
  final String? deviceName;

  /// Native OS SDK / API level (e.g., Android API level 35).
  final int? sdkVersion;

  /// Host application version string.
  final String? appVersion;

  /// Host application build number.
  final String? buildNumber;

  /// Android applicationId or iOS CFBundleIdentifier.
  final String? packageIdentifier;

  /// Primary CPU architecture (e.g., `arm64-v8a`, `arm64`).
  final String? architecture;

  /// Screen width in physical pixels.
  final int? screenWidthPx;

  /// Screen height in physical pixels.
  final int? screenHeightPx;

  /// Screen device pixel ratio.
  final double? screenDensity;

  /// Active locale tag (e.g., `en_US`).
  final String? locale;

  /// Device time zone name or offset.
  final String? timeZone;

  /// Battery percentage (0-100) if available.
  final int? batteryLevel;

  /// Available internal storage in bytes, if reported by OS.
  final int? availableStorageBytes;

  /// Available RAM in bytes, if reported by OS.
  final int? availableMemoryBytes;

  /// Total physical RAM in bytes, if reported by OS.
  final int? totalMemoryBytes;

  /// Whether the app is running on physical hardware rather than an emulator/simulator.
  final bool isPhysicalDevice;

  /// Serializes this snapshot to JSON.
  Map<String, dynamic> toJson() => {
    'snapshot_id': snapshotId,
    'captured_at': TimestampUtils.toUtcIso8601(capturedAt),
    'installation_id': installationId,
    'platform': platform,
    'os_name': osName,
    'os_version': osVersion,
    'manufacturer': manufacturer,
    'model': model,
    if (modelIdentifier != null) 'model_identifier': modelIdentifier,
    if (deviceName != null) 'device_name': deviceName,
    if (sdkVersion != null) 'sdk_version': sdkVersion,
    if (appVersion != null) 'app_version': appVersion,
    if (buildNumber != null) 'build_number': buildNumber,
    if (packageIdentifier != null) 'package_identifier': packageIdentifier,
    if (architecture != null) 'architecture': architecture,
    if (screenWidthPx != null && screenHeightPx != null)
      'screen_resolution': '${screenWidthPx}x$screenHeightPx',
    if (screenWidthPx != null) 'screen_width_px': screenWidthPx,
    if (screenHeightPx != null) 'screen_height_px': screenHeightPx,
    if (screenDensity != null) 'screen_density': screenDensity,
    if (locale != null) 'locale': locale,
    if (timeZone != null) 'time_zone': timeZone,
    'is_physical_device': isPhysicalDevice,
    if (batteryLevel != null) 'battery_level': batteryLevel,
    if (availableStorageBytes != null)
      'available_storage_bytes': availableStorageBytes,
    if (availableMemoryBytes != null)
      'available_memory_bytes': availableMemoryBytes,
    if (totalMemoryBytes != null) 'total_memory_bytes': totalMemoryBytes,
  };

  /// Deserializes a [DeviceInfoModel] from JSON.
  factory DeviceInfoModel.fromJson(Map<String, dynamic> json) {
    return DeviceInfoModel(
      snapshotId: json['snapshot_id']?.toString() ?? '',
      capturedAt:
          TimestampUtils.tryParseUtc(json['captured_at']?.toString()) ??
          TimestampUtils.nowUtc(),
      installationId: json['installation_id']?.toString() ?? '',
      platform: json['platform']?.toString() ?? 'unknown',
      osName: json['os_name']?.toString() ?? 'unknown',
      osVersion: json['os_version']?.toString() ?? 'unknown',
      manufacturer: json['manufacturer']?.toString() ?? 'unknown',
      model: json['model']?.toString() ?? 'unknown',
      modelIdentifier: json['model_identifier']?.toString(),
      deviceName: json['device_name']?.toString(),
      sdkVersion: (json['sdk_version'] as num?)?.toInt(),
      appVersion: json['app_version']?.toString(),
      buildNumber: json['build_number']?.toString(),
      packageIdentifier: json['package_identifier']?.toString(),
      architecture: json['architecture']?.toString(),
      screenWidthPx: (json['screen_width_px'] as num?)?.toInt(),
      screenHeightPx: (json['screen_height_px'] as num?)?.toInt(),
      screenDensity: (json['screen_density'] as num?)?.toDouble(),
      locale: json['locale']?.toString(),
      timeZone: json['time_zone']?.toString(),
      isPhysicalDevice: json['is_physical_device'] == true,
      batteryLevel: (json['battery_level'] as num?)?.toInt(),
      availableStorageBytes: (json['available_storage_bytes'] as num?)?.toInt(),
      availableMemoryBytes: (json['available_memory_bytes'] as num?)?.toInt(),
      totalMemoryBytes: (json['total_memory_bytes'] as num?)?.toInt(),
    );
  }
}
