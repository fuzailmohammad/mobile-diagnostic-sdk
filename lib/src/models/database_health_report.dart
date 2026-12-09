import '../utils/timestamp_utils.dart';

/// Diagnostic health report for the local SQLite database.
class DatabaseHealthReport {
  /// Creates a [DatabaseHealthReport].
  const DatabaseHealthReport({
    required this.isHealthy,
    required this.isOpen,
    required this.isEncrypted,
    required this.schemaVersion,
    required this.databaseSizeBytes,
    required this.sessionCount,
    required this.eventCount,
    required this.incidentCount,
    required this.pendingUploadCount,
    required this.checkedAt,
    this.cipherVersion,
    this.integrityCheckResult,
    this.errorMessage,
  });

  /// Whether the database passed integrity and availability checks.
  final bool isHealthy;

  /// Whether the database connection is currently open.
  final bool isOpen;

  /// Whether database encryption (SQLite3MultipleCiphers / SQLCipher) is active.
  final bool isEncrypted;

  /// Current Drift schema version.
  final int schemaVersion;

  /// Total storage size in bytes (DB file + WAL/SHM + bundles).
  final int databaseSizeBytes;

  /// Number of stored sessions.
  final int sessionCount;

  /// Number of stored diagnostic events.
  final int eventCount;

  /// Number of stored incidents.
  final int incidentCount;

  /// Number of queued or pending uploads.
  final int pendingUploadCount;

  /// UTC timestamp when this health check ran.
  final DateTime checkedAt;

  /// Reported cipher version string when encrypted, or `null` for plain SQLite.
  final String? cipherVersion;

  /// Result of `PRAGMA quick_check` / `integrity_check`.
  final String? integrityCheckResult;

  /// Error details if the database failed health checks.
  final String? errorMessage;

  /// Serializes this health report to JSON.
  Map<String, dynamic> toJson() => {
    'is_healthy': isHealthy,
    'is_open': isOpen,
    'is_encrypted': isEncrypted,
    if (cipherVersion != null) 'cipher_version': cipherVersion,
    'schema_version': schemaVersion,
    'database_size_bytes': databaseSizeBytes,
    'session_count': sessionCount,
    'event_count': eventCount,
    'incident_count': incidentCount,
    'pending_upload_count': pendingUploadCount,
    'checked_at': TimestampUtils.toUtcIso8601(checkedAt),
    if (integrityCheckResult != null)
      'integrity_check_result': integrityCheckResult,
    if (errorMessage != null) 'error_message': errorMessage,
  };
}
