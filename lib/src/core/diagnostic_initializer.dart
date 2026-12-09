import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../config/diagnostic_config.dart';
import '../config/diagnostic_config_validator.dart';
import '../config/diagnostic_remote_config.dart';
import '../database/diagnostic_database.dart';
import '../database/repositories/upload_queue_repository.dart';
import '../interceptors/diagnostic_dio_interceptor.dart';
import '../security/secure_storage_manager.dart';
import 'diagnostic_logger.dart';

/// Handles SDK startup checks, isolated storage directory provisioning,
/// database opening, and validated remote configuration fetching/caching.
class DiagnosticInitializer {
  /// Creates a [DiagnosticInitializer].
  DiagnosticInitializer({required DiagnosticLogger logger}) : _logger = logger;

  final DiagnosticLogger _logger;

  /// Resolves the isolated root directory for SDK artifacts and bundles.
  Future<Directory> resolveStorageDirectory({
    Directory? overrideDirectory,
  }) async {
    final baseDir = overrideDirectory ?? await getApplicationSupportDirectory();
    final sdkDir = Directory(p.join(baseDir.path, 'mobile_diagnostic_sdk'));
    if (!await sdkDir.exists()) {
      await sdkDir.create(recursive: true);
    }
    return sdkDir;
  }

  /// Resolves the bundle archive directory inside [storageDirectory].
  Future<Directory> resolveBundleDirectory(Directory storageDirectory) async {
    final bundlesDir = Directory(p.join(storageDirectory.path, 'bundles'));
    if (!await bundlesDir.exists()) {
      await bundlesDir.create(recursive: true);
    }
    return bundlesDir;
  }

  /// Opens the isolated [DiagnosticDatabase] unless [databaseOverride] is
  /// provided (e.g., in-memory database for tests).
  Future<DiagnosticDatabase> openDatabase({
    required DiagnosticConfig config,
    required SecureStorageManager secureStorage,
    required Directory storageDirectory,
    DiagnosticDatabase? databaseOverride,
  }) async {
    if (databaseOverride != null) {
      return databaseOverride;
    }
    return DiagnosticDatabase.open(
      secureStorage: secureStorage,
      logger: _logger,
      enableEncryption: config.enableDatabaseEncryption,
      allowUnencryptedFallback: config.allowUnencryptedDatabaseFallback,
      customDirectoryPath: storageDirectory.parent.path,
    );
  }

  /// Fetches, validates, caches, and merges remote configuration with [base].
  ///
  /// Falls back to the last cached valid configuration or [base] defaults if
  /// retrieval or validation fails.
  Future<DiagnosticConfig> resolveEffectiveConfig({
    required DiagnosticConfig base,
    required SecureStorageManager secureStorage,
    required UploadQueueRepository configRepository,
    Dio? httpClient,
  }) async {
    DiagnosticRemoteConfig? remoteConfig;

    try {
      Map<String, dynamic>? rawJson;
      if (base.remoteConfigFetcher != null) {
        rawJson = await base.remoteConfigFetcher!();
      } else if (base.remoteConfigUrl != null &&
          base.remoteConfigUrl!.trim().isNotEmpty) {
        final ownsClient = httpClient == null;
        final client = httpClient ?? Dio();
        try {
          final response = await client.get<dynamic>(
            base.remoteConfigUrl!.trim(),
            options: Options(
              receiveTimeout: base.receiveTimeout,
              sendTimeout: base.sendTimeout,
              extra: const <String, dynamic>{
                DiagnosticDioInterceptor.sdkInternalRequestExtraKey: true,
              },
            ),
          );
          final data = response.data;
          if (data is Map<String, dynamic>) {
            rawJson = data;
          } else if (data is Map) {
            rawJson = data.map((k, v) => MapEntry(k.toString(), v));
          } else if (data is String && data.trim().isNotEmpty) {
            final decoded = jsonDecode(data);
            if (decoded is Map) {
              rawJson = decoded.map((k, v) => MapEntry(k.toString(), v));
            }
          }
        } finally {
          if (ownsClient) {
            client.close(force: false);
          }
        }
      }

      if (rawJson != null) {
        final parsed = DiagnosticRemoteConfig.fromJson(rawJson);
        final validation = DiagnosticConfigValidator.validateRemote(parsed);
        if (validation.isValid) {
          remoteConfig = parsed;
          final serialized = jsonEncode(parsed.toJson());
          await secureStorage.writeRemoteConfigCache(serialized);
          await configRepository.saveConfiguration(
            configKey: 'remote_config',
            configJson: serialized,
            source: 'remote',
          );
        } else {
          _logger.warning(
            'DiagnosticInitializer',
            'Remote config rejected validation: ${validation.errors.join(', ')}',
          );
        }
      }
    } catch (error) {
      _logger.warning(
        'DiagnosticInitializer',
        'Remote config retrieval failed; checking cached config.',
        error: error,
      );
    }

    remoteConfig ??= await _loadCachedRemoteConfig(
      secureStorage: secureStorage,
      configRepository: configRepository,
    );

    if (remoteConfig == null) {
      return base;
    }
    return remoteConfig.applyTo(base);
  }

  Future<DiagnosticRemoteConfig?> _loadCachedRemoteConfig({
    required SecureStorageManager secureStorage,
    required UploadQueueRepository configRepository,
  }) async {
    try {
      final cachedJson =
          await configRepository.loadConfiguration('remote_config') ??
          await secureStorage.readRemoteConfigCache();
      if (cachedJson == null || cachedJson.trim().isEmpty) {
        return null;
      }
      final decoded = jsonDecode(cachedJson);
      if (decoded is! Map) {
        return null;
      }
      final parsed = DiagnosticRemoteConfig.fromJson(
        decoded.map((k, v) => MapEntry(k.toString(), v)),
      );
      final validation = DiagnosticConfigValidator.validateRemote(parsed);
      return validation.isValid ? parsed : null;
    } catch (_) {
      return null;
    }
  }
}
