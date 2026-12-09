import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../core/diagnostic_logger.dart';

/// Snapshot of host application metadata.
class AppInfoSnapshot {
  /// Creates an [AppInfoSnapshot].
  const AppInfoSnapshot({
    required this.appName,
    required this.packageName,
    required this.version,
    required this.buildNumber,
  });

  final String appName;
  final String packageName;
  final String version;
  final String buildNumber;

  Map<String, dynamic> toJson() => {
    'app_name': appName,
    'package_identifier': packageName,
    'app_version': version,
    'build_number': buildNumber,
  };
}

/// Collects host application version, build number, and bundle identifier.
class AppInfoCollector {
  /// Creates an [AppInfoCollector].
  AppInfoCollector({
    Future<PackageInfo> Function()? packageInfoLoader,
    DiagnosticLogger? logger,
  }) : _packageInfoLoader = packageInfoLoader ?? PackageInfo.fromPlatform,
       _logger = logger ?? DiagnosticLogger();

  final Future<PackageInfo> Function() _packageInfoLoader;
  final DiagnosticLogger _logger;
  AppInfoSnapshot? _cached;

  /// Collects and caches host application metadata.
  Future<AppInfoSnapshot> collect({bool forceRefresh = false}) async {
    if (!forceRefresh && _cached != null) {
      return _cached!;
    }
    try {
      final info = await _packageInfoLoader();
      _cached = AppInfoSnapshot(
        appName: info.appName,
        packageName: info.packageName,
        version: info.version,
        buildNumber: info.buildNumber,
      );
      return _cached!;
    } on MissingPluginException {
      return const AppInfoSnapshot(
        appName: 'unknown',
        packageName: 'unknown',
        version: '0.0.0',
        buildNumber: '0',
      );
    } catch (error) {
      _logger.warning(
        'AppInfoCollector',
        'Failed to load package info.',
        error: error,
      );
      return const AppInfoSnapshot(
        appName: 'unknown',
        packageName: 'unknown',
        version: '0.0.0',
        buildNumber: '0',
      );
    }
  }
}
