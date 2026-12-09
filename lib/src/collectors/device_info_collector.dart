import 'dart:io';
import 'dart:ui' as ui;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';

import '../core/diagnostic_logger.dart';
import '../detectors/capture_detection_platform.dart';
import '../models/device_info_model.dart';
import '../security/secure_storage_manager.dart';
import '../utils/diagnostic_id_generator.dart';
import '../utils/timestamp_utils.dart';
import 'app_info_collector.dart';

/// Collects privacy-safe device hardware, OS, display, locale, and resource
/// availability snapshots without collecting IMEI, serials, or ad IDs.
class DeviceInfoCollector {
  /// Creates a [DeviceInfoCollector].
  DeviceInfoCollector({
    DeviceInfoPlugin? deviceInfoPlugin,
    AppInfoCollector? appInfoCollector,
    CaptureDetectionPlatform? platform,
    SecureStorageManager? secureStorage,
    DiagnosticIdGenerator? idGenerator,
    DiagnosticLogger? logger,
  }) : _deviceInfoPlugin = deviceInfoPlugin ?? DeviceInfoPlugin(),
       _appInfoCollector = appInfoCollector ?? AppInfoCollector(),
       _platform = platform ?? CaptureDetectionPlatform.instance,
       _secureStorage = secureStorage ?? SecureStorageManager(),
       _idGenerator = idGenerator ?? DiagnosticIdGenerator(),
       _logger = logger ?? DiagnosticLogger();

  final DeviceInfoPlugin _deviceInfoPlugin;
  final AppInfoCollector _appInfoCollector;
  final CaptureDetectionPlatform _platform;
  final SecureStorageManager _secureStorage;
  final DiagnosticIdGenerator _idGenerator;
  final DiagnosticLogger _logger;

  /// Captures a new [DeviceInfoModel] snapshot.
  ///
  /// [collectDeviceName] defaults to `false` and must be explicitly enabled by
  /// the host application before user-assigned device names are included.
  Future<DeviceInfoModel> collect({bool collectDeviceName = false}) async {
    final installationId = await _secureStorage.getOrCreateInstallationId();
    final appInfo = await _appInfoCollector.collect();
    final telemetry = await _safeTelemetry();

    final displayMetrics = _readDisplayMetrics();
    final now = DateTime.now();
    final utcNow = TimestampUtils.nowUtc();
    final snapshotId = _idGenerator.generatePrefixedId('dev');
    final locale = _readLocale();
    final timeZone = now.timeZoneName;

    try {
      if (Platform.isAndroid) {
        final android = await _deviceInfoPlugin.androidInfo;
        return DeviceInfoModel(
          snapshotId: snapshotId,
          capturedAt: utcNow,
          installationId: installationId,
          platform: 'android',
          osName: 'Android',
          osVersion: android.version.release,
          manufacturer: android.manufacturer,
          model: android.model,
          modelIdentifier: android.device,
          deviceName: collectDeviceName ? android.name : null,
          sdkVersion: android.version.sdkInt,
          appVersion: appInfo.version,
          buildNumber: appInfo.buildNumber,
          packageIdentifier: appInfo.packageName,
          architecture:
              _readString(telemetry['architecture']) ??
              (android.supportedAbis.isNotEmpty
                  ? android.supportedAbis.first
                  : null),
          screenWidthPx: displayMetrics.$1,
          screenHeightPx: displayMetrics.$2,
          screenDensity: displayMetrics.$3,
          locale: locale,
          timeZone: timeZone,
          isPhysicalDevice: android.isPhysicalDevice,
          batteryLevel: _readInt(telemetry['batteryLevel']),
          availableStorageBytes:
              _readInt(telemetry['availableStorageBytes']) ??
              (android.freeDiskSize > 0 ? android.freeDiskSize : null),
          availableMemoryBytes:
              _readInt(telemetry['availableMemoryBytes']) ??
              (android.availableRamSize > 0
                  ? android.availableRamSize * 1024 * 1024
                  : null),
          totalMemoryBytes:
              _readInt(telemetry['totalMemoryBytes']) ??
              (android.physicalRamSize > 0
                  ? android.physicalRamSize * 1024 * 1024
                  : null),
        );
      }

      if (Platform.isIOS) {
        final ios = await _deviceInfoPlugin.iosInfo;
        return DeviceInfoModel(
          snapshotId: snapshotId,
          capturedAt: utcNow,
          installationId: installationId,
          platform: 'ios',
          osName: ios.systemName,
          osVersion: ios.systemVersion,
          manufacturer: 'Apple',
          model: ios.modelName.isNotEmpty ? ios.modelName : ios.model,
          modelIdentifier: ios.utsname.machine,
          deviceName: collectDeviceName ? ios.name : null,
          sdkVersion: _readInt(telemetry['sdkVersion']),
          appVersion: appInfo.version,
          buildNumber: appInfo.buildNumber,
          packageIdentifier: appInfo.packageName,
          architecture: _readString(telemetry['architecture']),
          screenWidthPx: displayMetrics.$1,
          screenHeightPx: displayMetrics.$2,
          screenDensity: displayMetrics.$3,
          locale: locale,
          timeZone: timeZone,
          isPhysicalDevice: ios.isPhysicalDevice,
          batteryLevel: _readInt(telemetry['batteryLevel']),
          availableStorageBytes:
              _readInt(telemetry['availableStorageBytes']) ??
              (ios.freeDiskSize > 0 ? ios.freeDiskSize : null),
          availableMemoryBytes:
              _readInt(telemetry['availableMemoryBytes']) ??
              (ios.availableRamSize > 0
                  ? ios.availableRamSize * 1024 * 1024
                  : null),
          totalMemoryBytes:
              _readInt(telemetry['totalMemoryBytes']) ??
              (ios.physicalRamSize > 0
                  ? ios.physicalRamSize * 1024 * 1024
                  : null),
        );
      }
    } on MissingPluginException {
      // Fall through to generic host info in unit tests or unsupported hosts.
    } catch (error) {
      _logger.warning(
        'DeviceInfoCollector',
        'Failed to query platform device info.',
        error: error,
      );
    }

    return DeviceInfoModel(
      snapshotId: snapshotId,
      capturedAt: utcNow,
      installationId: installationId,
      platform: Platform.operatingSystem,
      osName: Platform.operatingSystem,
      osVersion: Platform.operatingSystemVersion,
      manufacturer: 'unknown',
      model: 'unknown',
      appVersion: appInfo.version,
      buildNumber: appInfo.buildNumber,
      packageIdentifier: appInfo.packageName,
      architecture: _readString(telemetry['architecture']),
      screenWidthPx: displayMetrics.$1,
      screenHeightPx: displayMetrics.$2,
      screenDensity: displayMetrics.$3,
      locale: locale,
      timeZone: timeZone,
      isPhysicalDevice: true,
      batteryLevel: _readInt(telemetry['batteryLevel']),
      availableStorageBytes: _readInt(telemetry['availableStorageBytes']),
      availableMemoryBytes: _readInt(telemetry['availableMemoryBytes']),
      totalMemoryBytes: _readInt(telemetry['totalMemoryBytes']),
    );
  }

  Future<Map<String, dynamic>> _safeTelemetry() async {
    try {
      return await _platform.getPlatformTelemetry();
    } catch (_) {
      return const <String, dynamic>{};
    }
  }

  (int?, int?, double?) _readDisplayMetrics() {
    try {
      final dispatcher = ui.PlatformDispatcher.instance;
      final views = dispatcher.views;
      if (views.isEmpty) {
        return (null, null, null);
      }
      final view = views.first;
      final size = view.physicalSize;
      final dpr = view.devicePixelRatio;
      return (size.width.round(), size.height.round(), dpr);
    } catch (_) {
      return (null, null, null);
    }
  }

  String? _readLocale() {
    try {
      return ui.PlatformDispatcher.instance.locale.toLanguageTag();
    } catch (_) {
      return Platform.localeName;
    }
  }

  int? _readInt(Object? raw) {
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    return null;
  }

  String? _readString(Object? raw) {
    final s = raw?.toString().trim();
    return (s == null || s.isEmpty) ? null : s;
  }
}
