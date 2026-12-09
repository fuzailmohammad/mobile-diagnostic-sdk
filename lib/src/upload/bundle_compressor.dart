import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;

import '../core/diagnostic_constants.dart';
import '../core/diagnostic_logger.dart';
import '../models/incident_bundle_details.dart';
import '../utils/timestamp_utils.dart';

/// Result produced after compressing an incident bundle into a ZIP archive.
class CompressedBundleResult {
  /// Creates a [CompressedBundleResult].
  const CompressedBundleResult({
    required this.bundleFile,
    required this.sizeBytes,
    required this.checksumSha256,
  });

  /// Generated ZIP file on disk.
  final File bundleFile;

  /// Final compressed archive size in bytes.
  final int sizeBytes;

  /// SHA-256 hex digest of the compressed ZIP bytes.
  final String checksumSha256;
}

/// Exception thrown when an incident bundle exceeds configured size constraints
/// or fails integrity verification.
class BundleCompressionException implements Exception {
  /// Creates a [BundleCompressionException].
  const BundleCompressionException(this.message);

  final String message;

  @override
  String toString() => 'BundleCompressionException: $message';
}

/// Generates compressed, integrity-verified ZIP archives for finalized
/// diagnostic incidents.
class BundleCompressor {
  /// Creates a [BundleCompressor].
  BundleCompressor({DiagnosticLogger? logger})
    : _logger = logger ?? DiagnosticLogger();

  final DiagnosticLogger _logger;

  /// Builds and verifies a compressed ZIP archive for [details] inside
  /// [outputDirectory].
  Future<CompressedBundleResult> createBundle({
    required IncidentBundleDetails details,
    required Directory outputDirectory,
    required int maxBundleSizeBytes,
    String? appName,
    String? appVersion,
    String? buildNumber,
    String? packageIdentifier,
    String? userId,
    String? installationId,
  }) async {
    if (!await outputDirectory.exists()) {
      await outputDirectory.create(recursive: true);
    }

    final incident = details.incident;
    final rootFolder = incident.incidentId;
    final tempFile = File(
      p.join(outputDirectory.path, '${incident.incidentId}.tmp.zip'),
    );
    final finalFile = File(
      p.join(outputDirectory.path, '${incident.incidentId}.zip'),
    );

    try {
      final navigationEvents = details.events
          .where(
            (e) => e.eventType == DiagnosticEventTypes.navigationTransition,
          )
          .map((e) => e.toJson())
          .toList(growable: false);

      final manifest = <String, dynamic>{
        'schema_version': DiagnosticConstants.bundleSchemaVersion,
        'sdk_version': DiagnosticConstants.sdkVersion,
        'generated_at': TimestampUtils.toUtcIso8601(TimestampUtils.nowUtc()),
        'incident_id': incident.incidentId,
        'application_id': incident.applicationId,
        'app_version': ?appVersion,
        'build_number': ?buildNumber,
        'package_identifier': ?packageIdentifier,
        'session_id': incident.sessionId,
        'trigger_type': incident.triggerType.name,
        'trigger_timestamp': TimestampUtils.toUtcIso8601(
          incident.triggerTimestamp,
        ),
        'collection_window': <String, dynamic>{
          'start': TimestampUtils.toUtcIso8601(incident.windowStart),
          'end': TimestampUtils.toUtcIso8601(incident.windowEnd),
        },
        'upload_status': incident.uploadStatus.name,
        'counts': <String, int>{
          'events': details.events.length,
          'api_logs': details.apiLogs.length,
          'network_logs': details.networkLogs.length,
          'navigation_events': navigationEvents.length,
          'error_logs': details.errorLogs.length,
          'recording_events': details.recordingEvents.length,
        },
        'contains_raw_media': false,
      };

      final appInfo = <String, dynamic>{
        'application_id': incident.applicationId,
        'app_name': ?appName,
        'app_version': ?appVersion,
        'build_number': ?buildNumber,
        'package_identifier': ?packageIdentifier,
        'installation_id': ?installationId,
        'user_id': ?userId,
        'session_id': incident.sessionId,
      };

      final metadata = <String, dynamic>{
        'incident': incident.toJson(),
        'sdk_version': DiagnosticConstants.sdkVersion,
        'schema_version': DiagnosticConstants.bundleSchemaVersion,
        'privacy_guarantees': const <String, bool>{
          'raw_screenshots_included': false,
          'raw_screen_recordings_included': false,
          'redacted_before_persistence': true,
        },
      };

      final files = <String, Object?>{
        '$rootFolder/manifest.json': manifest,
        '$rootFolder/device_info.json':
            details.deviceSnapshot?.toJson() ?? const <String, dynamic>{},
        '$rootFolder/app_info.json': appInfo,
        '$rootFolder/network_history.json': details.networkLogs
            .map((e) => e.toJson())
            .toList(growable: false),
        '$rootFolder/api_history.json': details.apiLogs
            .map((e) => e.toJson())
            .toList(growable: false),
        '$rootFolder/navigation_history.json': navigationEvents,
        '$rootFolder/error_history.json': details.errorLogs
            .map((e) => e.toJson())
            .toList(growable: false),
        '$rootFolder/recording_events.json': details.recordingEvents
            .map((e) => e.toJson())
            .toList(growable: false),
        '$rootFolder/event_timeline.json': details.events
            .map((e) => e.toJson())
            .toList(growable: false),
        '$rootFolder/metadata.json': metadata,
      };

      final encodedEntries = <String, String>{};
      for (final entry in files.entries) {
        encodedEntries[entry.key] = const JsonEncoder.withIndent(
          '  ',
        ).convert(entry.value);
      }

      final expectedCount = encodedEntries.length;
      final compressedPayload = await Isolate.run<(Uint8List, String)>(() {
        final archive = Archive();
        for (final entry in encodedEntries.entries) {
          final bytes = utf8.encode(entry.value);
          archive.addFile(ArchiveFile.bytes(entry.key, bytes));
        }

        final encoded = ZipEncoder().encode(archive);
        if (encoded.isEmpty) {
          throw const BundleCompressionException(
            'ZipEncoder produced empty archive bytes.',
          );
        }
        final zipBytes = Uint8List.fromList(encoded);
        if (zipBytes.length > maxBundleSizeBytes) {
          throw BundleCompressionException(
            'Compressed bundle size (${zipBytes.length} bytes) exceeds '
            'maxBundleSizeBytes ($maxBundleSizeBytes bytes).',
          );
        }

        final decoded = ZipDecoder().decodeBytes(zipBytes);
        if (decoded.files.length != expectedCount) {
          throw const BundleCompressionException(
            'Archive integrity verification failed: file count mismatch.',
          );
        }

        final digest = sha256.convert(zipBytes).toString();
        return (zipBytes, digest);
      });

      final zipBytes = compressedPayload.$1;
      final digest = compressedPayload.$2;

      await tempFile.writeAsBytes(zipBytes, flush: true);
      if (await finalFile.exists()) {
        await finalFile.delete();
      }
      await tempFile.rename(finalFile.path);

      return CompressedBundleResult(
        bundleFile: finalFile,
        sizeBytes: zipBytes.length,
        checksumSha256: digest,
      );
    } finally {
      if (await tempFile.exists()) {
        try {
          await tempFile.delete();
        } catch (cleanupErr) {
          _logger.warning(
            'BundleCompressor',
            'Failed to remove temporary ZIP file.',
            error: cleanupErr,
          );
        }
      }
    }
  }

  /// Verifies an existing ZIP bundle on disk against [expectedSha256] (if
  /// provided) and ensures it decodes cleanly.
  Future<bool> verifyBundle(File bundleFile, {String? expectedSha256}) async {
    try {
      if (!await bundleFile.exists()) {
        return false;
      }
      final bytes = await bundleFile.readAsBytes();
      if (bytes.isEmpty) {
        return false;
      }
      if (expectedSha256 != null && expectedSha256.isNotEmpty) {
        final actual = sha256.convert(bytes).toString();
        if (actual != expectedSha256) {
          return false;
        }
      }
      final archive = ZipDecoder().decodeBytes(bytes);
      return archive.files.any((f) => f.name.endsWith('manifest.json'));
    } catch (_) {
      return false;
    }
  }
}
