import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../core/diagnostic_constants.dart';
import '../core/diagnostic_logger.dart';
import '../utils/diagnostic_id_generator.dart';

/// Abstraction over platform-backed secure key-value storage.
abstract class SecureKeyValueStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

/// [FlutterSecureStorage]-backed implementation using Android Keystore
/// (AES-GCM + RSA OAEP) and iOS Keychain.
class FlutterSecureKeyValueStore implements SecureKeyValueStore {
  /// Creates a [FlutterSecureKeyValueStore].
  FlutterSecureKeyValueStore({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(resetOnError: true),
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock_this_device,
            ),
          );

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

/// Manages cryptographically secure keys and identifiers persisted via
/// Android Keystore / iOS Keychain.
class SecureStorageManager {
  /// Creates a [SecureStorageManager].
  SecureStorageManager({
    SecureKeyValueStore? store,
    DiagnosticIdGenerator? idGenerator,
    DiagnosticLogger? logger,
  }) : _store = store ?? FlutterSecureKeyValueStore(),
       _idGenerator = idGenerator ?? DiagnosticIdGenerator(),
       _logger = logger ?? DiagnosticLogger();

  final SecureKeyValueStore _store;
  final DiagnosticIdGenerator _idGenerator;
  final DiagnosticLogger _logger;

  final Map<String, String> _ephemeralCache = <String, String>{};
  bool _secureHardwareAvailable = true;

  /// Whether platform secure storage (Keystore/Keychain) succeeded on the last
  /// operation without falling back to ephemeral in-memory storage.
  bool get isHardwareBackedAvailable => _secureHardwareAvailable;

  /// Returns the app-scoped installation ID, generating and persisting a
  /// cryptographically random identifier on first launch.
  Future<String> getOrCreateInstallationId() async {
    return _getOrCreateKey(
      DiagnosticConstants.installationIdStorageKey,
      () => _idGenerator.generateUuid(),
    );
  }

  /// Returns the 256-bit hex encryption key for the local SQLite database,
  /// generating and storing it in Keystore/Keychain if absent.
  Future<String> getOrCreateDatabaseKey() async {
    return _getOrCreateKey(
      DiagnosticConstants.databaseKeyStorageKey,
      () => _idGenerator.generateSecureHexKey(byteLength: 32),
    );
  }

  /// Reads cached remote configuration JSON from secure storage.
  Future<String?> readRemoteConfigCache() async {
    return read(DiagnosticConstants.remoteConfigCacheKey);
  }

  /// Persists validated remote configuration JSON in secure storage.
  Future<void> writeRemoteConfigCache(String jsonPayload) async {
    await write(DiagnosticConstants.remoteConfigCacheKey, jsonPayload);
  }

  /// Reads a value from secure storage.
  Future<String?> read(String key) async {
    if (_ephemeralCache.containsKey(key)) {
      return _ephemeralCache[key];
    }
    try {
      final value = await _store.read(key);
      _secureHardwareAvailable = true;
      return value;
    } on MissingPluginException {
      _secureHardwareAvailable = false;
      return _ephemeralCache[key];
    } catch (error) {
      _secureHardwareAvailable = false;
      _logger.warning(
        'SecureStorageManager',
        'Secure storage read failed for key.',
        error: error,
      );
      return _ephemeralCache[key];
    }
  }

  /// Writes a value to secure storage.
  Future<void> write(String key, String value) async {
    _ephemeralCache[key] = value;
    try {
      await _store.write(key, value);
      _secureHardwareAvailable = true;
    } on MissingPluginException {
      _secureHardwareAvailable = false;
    } catch (error) {
      _secureHardwareAvailable = false;
      _logger.warning(
        'SecureStorageManager',
        'Secure storage write failed for key.',
        error: error,
      );
    }
  }

  /// Deletes a value from secure storage.
  Future<void> delete(String key) async {
    _ephemeralCache.remove(key);
    try {
      await _store.delete(key);
    } on MissingPluginException {
      // Ignore in test environments without platform channel registration.
    } catch (error) {
      _logger.warning(
        'SecureStorageManager',
        'Secure storage delete failed.',
        error: error,
      );
    }
  }

  Future<String> _getOrCreateKey(
    String storageKey,
    String Function() generator,
  ) async {
    final existing = await read(storageKey);
    if (existing != null && existing.trim().isNotEmpty) {
      return existing;
    }
    final created = generator();
    await write(storageKey, created);
    return created;
  }
}
