import 'dart:convert';

import 'package:drift/drift.dart';

import '../../models/api_log_model.dart';
import '../../models/device_info_model.dart';
import '../../models/error_log_model.dart';
import '../../models/network_info_model.dart';
import '../../models/recording_event_model.dart';
import '../../utils/timestamp_utils.dart';
import '../diagnostic_database.dart';

/// Repository for device snapshots, network logs, API logs, error logs,
/// and recording state events.
class DiagnosticTelemetryRepository {
  /// Creates a [DiagnosticTelemetryRepository].
  DiagnosticTelemetryRepository(this._db);

  final DiagnosticDatabase _db;

  /// Persists a [DeviceInfoModel] snapshot.
  Future<void> saveDeviceSnapshot(DeviceInfoModel info) async {
    await _db
        .into(_db.deviceSnapshots)
        .insert(
          DeviceSnapshotsCompanion.insert(
            snapshotId: info.snapshotId,
            capturedAtMs: TimestampUtils.toUtcMillis(info.capturedAt),
            installationId: info.installationId,
            platform: info.platform,
            osName: info.osName,
            osVersion: info.osVersion,
            manufacturer: info.manufacturer,
            model: info.model,
            modelIdentifier: Value(info.modelIdentifier),
            deviceName: Value(info.deviceName),
            sdkVersion: Value(info.sdkVersion),
            appVersion: Value(info.appVersion),
            buildNumber: Value(info.buildNumber),
            packageIdentifier: Value(info.packageIdentifier),
            architecture: Value(info.architecture),
            screenWidthPx: Value(info.screenWidthPx),
            screenHeightPx: Value(info.screenHeightPx),
            screenDensity: Value(info.screenDensity),
            locale: Value(info.locale),
            timeZone: Value(info.timeZone),
            isPhysicalDevice: Value(info.isPhysicalDevice),
            batteryLevel: Value(info.batteryLevel),
            availableStorageBytes: Value(info.availableStorageBytes),
            availableMemoryBytes: Value(info.availableMemoryBytes),
            totalMemoryBytes: Value(info.totalMemoryBytes),
          ),
          mode: InsertMode.insertOrIgnore,
        );
  }

  /// Fetches a [DeviceInfoModel] snapshot by ID.
  Future<DeviceInfoModel?> getDeviceSnapshot(String snapshotId) async {
    final row = await (_db.select(
      _db.deviceSnapshots,
    )..where((t) => t.snapshotId.equals(snapshotId))).getSingleOrNull();
    if (row == null) return null;
    return DeviceInfoModel(
      snapshotId: row.snapshotId,
      capturedAt: TimestampUtils.fromUtcMillis(row.capturedAtMs),
      installationId: row.installationId,
      platform: row.platform,
      osName: row.osName,
      osVersion: row.osVersion,
      manufacturer: row.manufacturer,
      model: row.model,
      modelIdentifier: row.modelIdentifier,
      deviceName: row.deviceName,
      sdkVersion: row.sdkVersion,
      appVersion: row.appVersion,
      buildNumber: row.buildNumber,
      packageIdentifier: row.packageIdentifier,
      architecture: row.architecture,
      screenWidthPx: row.screenWidthPx,
      screenHeightPx: row.screenHeightPx,
      screenDensity: row.screenDensity,
      locale: row.locale,
      timeZone: row.timeZone,
      isPhysicalDevice: row.isPhysicalDevice,
      batteryLevel: row.batteryLevel,
      availableStorageBytes: row.availableStorageBytes,
      availableMemoryBytes: row.availableMemoryBytes,
      totalMemoryBytes: row.totalMemoryBytes,
    );
  }

  /// Persists a [NetworkInfoModel] transition or snapshot.
  Future<void> insertNetworkLog(NetworkInfoModel log) async {
    await _db
        .into(_db.networkLogs)
        .insert(
          NetworkLogsCompanion.insert(
            logId: log.logId,
            sessionId: log.sessionId,
            timestampMs: TimestampUtils.toUtcMillis(log.timestamp),
            eventType: log.eventType,
            connectionType: log.connectionType.name,
            isConnected: log.isConnected,
            hasInternetReachability: log.hasInternetReachability,
            availableTransportsJson: Value(
              jsonEncode(
                log.availableTransports
                    .map((e) => e.name)
                    .toList(growable: false),
              ),
            ),
            reachabilityLatencyMs: Value(log.reachabilityLatencyMs),
          ),
          mode: InsertMode.insertOrIgnore,
        );
  }

  /// Queries [NetworkInfoModel] logs within `[from, to]`.
  Future<List<NetworkInfoModel>> getNetworkLogsInWindow(
    DateTime from,
    DateTime to,
  ) async {
    final fromMs = TimestampUtils.toUtcMillis(from);
    final toMs = TimestampUtils.toUtcMillis(to);
    final rows =
        await (_db.select(_db.networkLogs)
              ..where(
                (t) =>
                    t.timestampMs.isBiggerOrEqualValue(fromMs) &
                    t.timestampMs.isSmallerOrEqualValue(toMs),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.timestampMs)]))
            .get();
    return rows.map(_mapNetworkRow).toList(growable: false);
  }

  /// Persists a sanitized [ApiLogModel].
  Future<void> insertApiLog(ApiLogModel log) async {
    await _db
        .into(_db.apiLogs)
        .insert(
          ApiLogsCompanion.insert(
            logId: log.logId,
            requestId: log.requestId,
            sessionId: log.sessionId,
            method: log.method,
            endpoint: log.endpoint,
            requestTimestampMs: TimestampUtils.toUtcMillis(
              log.requestTimestamp,
            ),
            responseTimestampMs: Value(
              log.responseTimestamp != null
                  ? TimestampUtils.toUtcMillis(log.responseTimestamp!)
                  : null,
            ),
            durationMs: Value(log.durationMs),
            statusCode: Value(log.statusCode),
            requestHeadersJson: Value(
              log.requestHeaders != null
                  ? jsonEncode(log.requestHeaders)
                  : null,
            ),
            responseHeadersJson: Value(
              log.responseHeaders != null
                  ? jsonEncode(log.responseHeaders)
                  : null,
            ),
            requestBody: Value(log.requestBody),
            responseBody: Value(log.responseBody),
            requestSizeBytes: Value(log.requestSizeBytes),
            responseSizeBytes: Value(log.responseSizeBytes),
            errorType: Value(log.errorType),
            errorMessage: Value(log.errorMessage),
            isCancelled: Value(log.isCancelled),
            isTimeout: Value(log.isTimeout),
            isNetworkError: Value(log.isNetworkError),
            route: Value(log.route),
          ),
          mode: InsertMode.insertOrIgnore,
        );
  }

  /// Queries [ApiLogModel] records within `[from, to]`.
  Future<List<ApiLogModel>> getApiLogsInWindow(
    DateTime from,
    DateTime to,
  ) async {
    final fromMs = TimestampUtils.toUtcMillis(from);
    final toMs = TimestampUtils.toUtcMillis(to);
    final rows =
        await (_db.select(_db.apiLogs)
              ..where(
                (t) =>
                    t.requestTimestampMs.isBiggerOrEqualValue(fromMs) &
                    t.requestTimestampMs.isSmallerOrEqualValue(toMs),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.requestTimestampMs)]))
            .get();
    return rows.map(_mapApiRow).toList(growable: false);
  }

  /// Persists a sanitized [ErrorLogModel].
  Future<void> insertErrorLog(ErrorLogModel log) async {
    await _db
        .into(_db.errorLogs)
        .insert(
          ErrorLogsCompanion.insert(
            errorId: log.errorId,
            sessionId: log.sessionId,
            timestampMs: TimestampUtils.toUtcMillis(log.timestamp),
            sourceType: log.sourceType.name,
            errorType: log.errorType,
            message: log.message,
            stackTrace: Value(log.stackTrace),
            source: Value(log.source),
            route: Value(log.route),
            isFatal: Value(log.isFatal),
            metadataJson: Value(jsonEncode(log.metadata)),
          ),
          mode: InsertMode.insertOrIgnore,
        );
  }

  /// Queries [ErrorLogModel] records within `[from, to]`.
  Future<List<ErrorLogModel>> getErrorLogsInWindow(
    DateTime from,
    DateTime to,
  ) async {
    final fromMs = TimestampUtils.toUtcMillis(from);
    final toMs = TimestampUtils.toUtcMillis(to);
    final rows =
        await (_db.select(_db.errorLogs)
              ..where(
                (t) =>
                    t.timestampMs.isBiggerOrEqualValue(fromMs) &
                    t.timestampMs.isSmallerOrEqualValue(toMs),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.timestampMs)]))
            .get();
    return rows.map(_mapErrorRow).toList(growable: false);
  }

  /// Persists a [RecordingEventModel].
  Future<void> insertRecordingEvent(RecordingEventModel event) async {
    await _db
        .into(_db.recordingEvents)
        .insertOnConflictUpdate(
          RecordingEventsCompanion.insert(
            recordingEventId: event.recordingEventId,
            recordingSessionId: event.recordingSessionId,
            sessionId: event.sessionId,
            eventType: event.eventType.name,
            timestampMs: TimestampUtils.toUtcMillis(event.timestamp),
            platform: event.platform,
            route: Value(event.route),
            incidentId: Value(event.incidentId),
            durationSeconds: Value(event.durationSeconds),
            detectionMethod: Value(event.detectionMethod),
            metadataJson: Value(jsonEncode(event.metadata)),
          ),
        );
  }

  /// Queries recording events associated with [incidentId] or within `[from, to]`.
  Future<List<RecordingEventModel>> getRecordingEventsForIncident({
    required String incidentId,
    required DateTime from,
    required DateTime to,
  }) async {
    final fromMs = TimestampUtils.toUtcMillis(from);
    final toMs = TimestampUtils.toUtcMillis(to);
    final rows =
        await (_db.select(_db.recordingEvents)
              ..where(
                (t) =>
                    t.incidentId.equals(incidentId) |
                    (t.timestampMs.isBiggerOrEqualValue(fromMs) &
                        t.timestampMs.isSmallerOrEqualValue(toMs)),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.timestampMs)]))
            .get();
    return rows.map(_mapRecordingRow).toList(growable: false);
  }

  NetworkInfoModel _mapNetworkRow(NetworkLogRow row) {
    final transports = <DiagnosticNetworkType>[];
    try {
      final decoded = jsonDecode(row.availableTransportsJson);
      if (decoded is List) {
        for (final item in decoded) {
          transports.add(
            DiagnosticNetworkType.values.firstWhere(
              (e) => e.name == item.toString(),
              orElse: () => DiagnosticNetworkType.other,
            ),
          );
        }
      }
    } catch (_) {}
    return NetworkInfoModel(
      logId: row.logId,
      sessionId: row.sessionId,
      timestamp: TimestampUtils.fromUtcMillis(row.timestampMs),
      eventType: row.eventType,
      connectionType: DiagnosticNetworkType.values.firstWhere(
        (e) => e.name == row.connectionType,
        orElse: () => DiagnosticNetworkType.none,
      ),
      isConnected: row.isConnected,
      hasInternetReachability: row.hasInternetReachability,
      availableTransports: transports,
      reachabilityLatencyMs: row.reachabilityLatencyMs,
    );
  }

  ApiLogModel _mapApiRow(ApiLogRow row) {
    Map<String, dynamic>? decodeHeaders(String? raw) {
      if (raw == null || raw.isEmpty) return null;
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map) {
          return decoded.map((k, v) => MapEntry(k.toString(), v));
        }
      } catch (_) {}
      return null;
    }

    return ApiLogModel(
      logId: row.logId,
      requestId: row.requestId,
      sessionId: row.sessionId,
      method: row.method,
      endpoint: row.endpoint,
      requestTimestamp: TimestampUtils.fromUtcMillis(row.requestTimestampMs),
      responseTimestamp: row.responseTimestampMs != null
          ? TimestampUtils.fromUtcMillis(row.responseTimestampMs!)
          : null,
      durationMs: row.durationMs,
      statusCode: row.statusCode,
      requestHeaders: decodeHeaders(row.requestHeadersJson),
      responseHeaders: decodeHeaders(row.responseHeadersJson),
      requestBody: row.requestBody,
      responseBody: row.responseBody,
      requestSizeBytes: row.requestSizeBytes,
      responseSizeBytes: row.responseSizeBytes,
      errorType: row.errorType,
      errorMessage: row.errorMessage,
      isCancelled: row.isCancelled,
      isTimeout: row.isTimeout,
      isNetworkError: row.isNetworkError,
      route: row.route,
    );
  }

  ErrorLogModel _mapErrorRow(ErrorLogRow row) {
    Map<String, dynamic> meta = const <String, dynamic>{};
    if (row.metadataJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(row.metadataJson);
        if (decoded is Map) {
          meta = decoded.map((k, v) => MapEntry(k.toString(), v));
        }
      } catch (_) {}
    }
    return ErrorLogModel(
      errorId: row.errorId,
      sessionId: row.sessionId,
      timestamp: TimestampUtils.fromUtcMillis(row.timestampMs),
      sourceType: DiagnosticErrorSourceType.values.firstWhere(
        (e) => e.name == row.sourceType,
        orElse: () => DiagnosticErrorSourceType.applicationManual,
      ),
      errorType: row.errorType,
      message: row.message,
      stackTrace: row.stackTrace,
      source: row.source,
      route: row.route,
      isFatal: row.isFatal,
      metadata: meta,
    );
  }

  RecordingEventModel _mapRecordingRow(RecordingEventRow row) {
    Map<String, dynamic> meta = const <String, dynamic>{};
    if (row.metadataJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(row.metadataJson);
        if (decoded is Map) {
          meta = decoded.map((k, v) => MapEntry(k.toString(), v));
        }
      } catch (_) {}
    }
    return RecordingEventModel(
      recordingEventId: row.recordingEventId,
      recordingSessionId: row.recordingSessionId,
      sessionId: row.sessionId,
      eventType: RecordingEventType.values.firstWhere(
        (e) => e.name == row.eventType,
        orElse: () => RecordingEventType.started,
      ),
      timestamp: TimestampUtils.fromUtcMillis(row.timestampMs),
      platform: row.platform,
      route: row.route,
      incidentId: row.incidentId,
      durationSeconds: row.durationSeconds,
      detectionMethod: row.detectionMethod,
      metadata: meta,
    );
  }
}
