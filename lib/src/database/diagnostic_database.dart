import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

import '../core/diagnostic_constants.dart';
import '../core/diagnostic_logger.dart';
import '../models/database_health_report.dart';
import '../security/secure_storage_manager.dart';
import '../utils/timestamp_utils.dart';
import 'tables/activity_and_error_tables.dart';
import 'tables/device_and_network_tables.dart';
import 'tables/diagnostic_events_table.dart';
import 'tables/diagnostic_incidents_table.dart';
import 'tables/diagnostic_sessions_table.dart';
import 'tables/upload_and_config_tables.dart';

part 'diagnostic_database.g.dart';

/// Exception thrown when database encryption is required by configuration but
/// the active SQLite native binary does not support encryption (e.g.
/// SQLite3MultipleCiphers / SQLCipher is not configured).
class DiagnosticDatabaseEncryptionException implements Exception {
  /// Creates a [DiagnosticDatabaseEncryptionException].
  const DiagnosticDatabaseEncryptionException(this.message);

  final String message;

  @override
  String toString() => 'DiagnosticDatabaseEncryptionException: $message';
}

/// Isolated Drift/SQLite database for storing diagnostic sessions, rolling
/// events, incidents, API/network/error telemetry, and upload queue state.
@DriftDatabase(
  tables: [
    DiagnosticSessions,
    DiagnosticEvents,
    DeviceSnapshots,
    NetworkLogs,
    DiagnosticIncidents,
    IncidentEventLinks,
    ApiLogs,
    ErrorLogs,
    RecordingEvents,
    UploadQueue,
    DiagnosticConfigurations,
  ],
)
class DiagnosticDatabase extends _$DiagnosticDatabase {
  /// Creates a [DiagnosticDatabase] backed by [executor].
  DiagnosticDatabase(
    super.executor, {
    this.databasePath,
    bool isEncrypted = false,
    String? cipherVersion,
    DiagnosticLogger? logger,
  }) : _isEncrypted = isEncrypted,
       _cipherVersion = cipherVersion,
       _logger = logger ?? DiagnosticLogger();

  /// Creates an in-memory database instance for automated testing.
  factory DiagnosticDatabase.inMemory({
    DiagnosticLogger? logger,
    bool logStatements = false,
  }) {
    return DiagnosticDatabase(
      NativeDatabase.memory(
        logStatements: logStatements,
        setup: (db) {
          db.execute('PRAGMA foreign_keys = ON;');
        },
      ),
      isEncrypted: false,
      logger: logger,
    );
  }

  /// Opens the isolated on-disk SDK database under the application support
  /// directory, optionally enabling SQLite3MultipleCiphers/SQLCipher encryption.
  static Future<DiagnosticDatabase> open({
    required SecureStorageManager secureStorage,
    DiagnosticLogger? logger,
    bool enableEncryption = false,
    bool allowUnencryptedFallback = false,
    String? customDirectoryPath,
  }) async {
    final activeLogger = logger ?? DiagnosticLogger();
    final baseDir = customDirectoryPath != null
        ? Directory(customDirectoryPath)
        : await getApplicationSupportDirectory();
    final sdkDir = Directory(p.join(baseDir.path, 'mobile_diagnostic_sdk'));
    if (!await sdkDir.exists()) {
      await sdkDir.create(recursive: true);
    }
    final dbFile = File(
      p.join(sdkDir.path, DiagnosticConstants.databaseFileName),
    );

    String? encryptionKey;
    if (enableEncryption) {
      encryptionKey = await secureStorage.getOrCreateDatabaseKey();
    }

    var actualEncrypted = false;
    String? actualCipherVersion;

    Future<DiagnosticDatabase> openFile(File file) async {
      final executor = NativeDatabase.createInBackground(
        file,
        setup: (sqlite.Database rawDb) {
          if (enableEncryption && encryptionKey != null) {
            final detectedCipher = _detectRawCipherEngine(rawDb);
            if (detectedCipher == null || detectedCipher.trim().isEmpty) {
              if (!allowUnencryptedFallback) {
                throw const DiagnosticDatabaseEncryptionException(
                  'Database encryption was requested, but the loaded sqlite3 '
                  'binary does not include SQLite3MultipleCiphers or SQLCipher. '
                  'Configure `hooks.user_defines.sqlite3.source: sqlite3mc` in '
                  'your app pubspec.yaml or enable allowUnencryptedDatabaseFallback.',
                );
              }
              activeLogger.warning(
                'DiagnosticDatabase',
                'Encryption requested but no cipher engine detected; falling '
                    'back to unencrypted SQLite as explicitly permitted.',
              );
            } else {
              final escapedKey = encryptionKey.replaceAll("'", "''");
              rawDb.execute("PRAGMA key = '$escapedKey';");
              rawDb.select('SELECT count(*) FROM sqlite_master;');
              actualEncrypted = true;
              actualCipherVersion = detectedCipher;
            }
          }
          rawDb.execute('PRAGMA foreign_keys = ON;');
          rawDb.execute('PRAGMA journal_mode = WAL;');
          rawDb.execute('PRAGMA synchronous = NORMAL;');
        },
      );

      final db = DiagnosticDatabase(
        executor,
        databasePath: file.path,
        isEncrypted: actualEncrypted,
        cipherVersion: actualCipherVersion,
        logger: activeLogger,
      );

      // Force setup & migration verification eagerly so encryption/corruption
      // issues are caught deterministically during initialization.
      await db.customSelect('SELECT 1;').get();
      // Sync flags set in background isolate via pragma check on main connection.
      final reportedCipher = await _detectCipherEngine(db);
      final isActuallyEncrypted =
          enableEncryption &&
          reportedCipher != null &&
          reportedCipher.isNotEmpty;

      db._isEncrypted = isActuallyEncrypted;
      db._cipherVersion = isActuallyEncrypted ? reportedCipher : null;
      return db;
    }

    try {
      return await openFile(dbFile);
    } on DiagnosticDatabaseEncryptionException {
      rethrow;
    } catch (error) {
      final errorStr = error.toString();
      if (errorStr.contains('DiagnosticDatabaseEncryptionException')) {
        throw const DiagnosticDatabaseEncryptionException(
          'Database encryption was requested, but the loaded sqlite3 '
          'binary does not include SQLite3MultipleCiphers or SQLCipher. '
          'Configure `hooks.user_defines.sqlite3.source: sqlite3mc` in '
          'your app pubspec.yaml or enable allowUnencryptedDatabaseFallback.',
        );
      }
      if (enableEncryption) {
        // Never treat an encrypted DB key/cipher failure as corruption and wipe it.
        rethrow;
      }
      // Detect potential database corruption and attempt safe recovery only if
      // the file cannot be opened at all.
      activeLogger.error(
        'DiagnosticDatabase',
        'Failed to open diagnostic database; attempting corruption recovery.',
        error: error,
      );
      if (await dbFile.exists()) {
        final stamp = DateTime.now().toUtc().millisecondsSinceEpoch;
        final backupFile = File('${dbFile.path}.corrupt.$stamp');
        try {
          await dbFile.rename(backupFile.path);
          final wal = File('${dbFile.path}-wal');
          final shm = File('${dbFile.path}-shm');
          if (await wal.exists()) await wal.delete();
          if (await shm.exists()) await shm.delete();
        } catch (_) {
          // If rename fails, rethrow original failure.
          rethrow;
        }
        return openFile(dbFile);
      }
      rethrow;
    }
  }

  /// File path of the isolated SQLite database, or `null` when in-memory.
  final String? databasePath;

  bool _isEncrypted;
  String? _cipherVersion;

  /// Whether SQLite encryption is genuinely active on this connection.
  bool get isEncrypted => _isEncrypted;

  /// Cipher version reported by SQLite, or `null` for standard unencrypted SQLite.
  String? get cipherVersion => _cipherVersion;

  static String? _detectRawCipherEngine(sqlite.Database rawDb) {
    try {
      final cipherVersionRows = rawDb.select('PRAGMA cipher_version;');
      final cv = cipherVersionRows.isNotEmpty
          ? cipherVersionRows.first.values.firstOrNull?.toString()
          : null;
      if (cv != null && cv.trim().isNotEmpty) {
        return cv.trim();
      }
    } catch (_) {}

    try {
      final mcRows = rawDb.select('SELECT sqlite3mc_version();');
      final mc = mcRows.isNotEmpty
          ? mcRows.first.values.firstOrNull?.toString()
          : null;
      if (mc != null && mc.trim().isNotEmpty) {
        return mc.trim();
      }
    } catch (_) {}

    try {
      final cipherRows = rawDb.select('PRAGMA cipher;');
      final cipher = cipherRows.isNotEmpty
          ? cipherRows.first.values.firstOrNull?.toString()
          : null;
      if (cipher != null && cipher.trim().isNotEmpty) {
        return cipher.trim();
      }
    } catch (_) {}

    return null;
  }

  static Future<String?> _detectCipherEngine(DiagnosticDatabase db) async {
    try {
      final cvRows = await db.customSelect('PRAGMA cipher_version;').get();
      final cv = cvRows.isNotEmpty
          ? cvRows.first.data.values.firstOrNull?.toString()
          : null;
      if (cv != null && cv.trim().isNotEmpty) {
        return cv.trim();
      }
    } catch (_) {}

    try {
      final mcRows = await db.customSelect('SELECT sqlite3mc_version();').get();
      final mc = mcRows.isNotEmpty
          ? mcRows.first.data.values.firstOrNull?.toString()
          : null;
      if (mc != null && mc.trim().isNotEmpty) {
        return mc.trim();
      }
    } catch (_) {}

    try {
      final cipherRows = await db.customSelect('PRAGMA cipher;').get();
      final cipher = cipherRows.isNotEmpty
          ? cipherRows.first.data.values.firstOrNull?.toString()
          : null;
      if (cipher != null && cipher.trim().isNotEmpty) {
        return cipher.trim();
      }
    } catch (_) {}

    return null;
  }

  final DiagnosticLogger _logger;
  bool _isClosed = false;

  /// Whether this database has been closed.
  bool get isClosed => _isClosed;

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      // Future schema upgrades will run incremental migrations here.
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
    },
  );

  /// Computes total storage size in bytes for the database and bundle directory.
  Future<int> calculateStorageSizeBytes() async {
    var total = 0;
    if (databasePath != null) {
      final dbDir = File(databasePath!).parent;
      if (await dbDir.exists()) {
        await for (final entity in dbDir.list(
          recursive: true,
          followLinks: false,
        )) {
          if (entity is File) {
            try {
              total += await entity.length();
            } catch (_) {}
          }
        }
      }
    }
    return total;
  }

  /// Runs SQLite integrity checks and row counts for diagnostics.
  Future<DatabaseHealthReport> checkHealth() async {
    final checkedAt = TimestampUtils.nowUtc();
    if (_isClosed) {
      return DatabaseHealthReport(
        isHealthy: false,
        isOpen: false,
        isEncrypted: isEncrypted,
        cipherVersion: cipherVersion,
        schemaVersion: schemaVersion,
        databaseSizeBytes: 0,
        sessionCount: 0,
        eventCount: 0,
        incidentCount: 0,
        pendingUploadCount: 0,
        checkedAt: checkedAt,
        errorMessage: 'Database connection is closed.',
      );
    }

    try {
      final quickCheckRows = await customSelect('PRAGMA quick_check(1);').get();
      final quickCheck = quickCheckRows.isNotEmpty
          ? quickCheckRows.first.data.values.firstOrNull?.toString()
          : 'unknown';

      final sessionCount = await _countTable('diagnostic_sessions');
      final eventCount = await _countTable('diagnostic_events');
      final incidentCount = await _countTable('diagnostic_incidents');
      final pendingRows = await customSelect(
        "SELECT COUNT(*) AS c FROM upload_queue WHERE status IN ('pending', 'queued', 'uploading', 'failed');",
      ).get();
      final pendingCount = (pendingRows.first.data['c'] as num?)?.toInt() ?? 0;
      final sizeBytes = await calculateStorageSizeBytes();

      return DatabaseHealthReport(
        isHealthy: quickCheck?.toLowerCase() == 'ok',
        isOpen: true,
        isEncrypted: isEncrypted,
        cipherVersion: cipherVersion,
        schemaVersion: schemaVersion,
        databaseSizeBytes: sizeBytes,
        sessionCount: sessionCount,
        eventCount: eventCount,
        incidentCount: incidentCount,
        pendingUploadCount: pendingCount,
        checkedAt: checkedAt,
        integrityCheckResult: quickCheck,
      );
    } catch (error) {
      _logger.warning(
        'DiagnosticDatabase',
        'Database health check failed.',
        error: error,
      );
      return DatabaseHealthReport(
        isHealthy: false,
        isOpen: !_isClosed,
        isEncrypted: isEncrypted,
        cipherVersion: cipherVersion,
        schemaVersion: schemaVersion,
        databaseSizeBytes: await calculateStorageSizeBytes(),
        sessionCount: 0,
        eventCount: 0,
        incidentCount: 0,
        pendingUploadCount: 0,
        checkedAt: checkedAt,
        errorMessage: error.toString(),
      );
    }
  }

  Future<int> _countTable(String tableName) async {
    final rows = await customSelect(
      'SELECT COUNT(*) AS c FROM $tableName;',
    ).get();
    return (rows.first.data['c'] as num?)?.toInt() ?? 0;
  }

  @override
  Future<void> close() async {
    if (_isClosed) return;
    _isClosed = true;
    await super.close();
  }
}
