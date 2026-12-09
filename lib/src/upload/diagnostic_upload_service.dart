import 'dart:io';

import 'package:dio/dio.dart';

import '../config/diagnostic_config.dart';
import '../core/diagnostic_constants.dart';
import '../core/diagnostic_logger.dart';
import '../interceptors/diagnostic_dio_interceptor.dart';
import '../models/diagnostic_incident.dart';
import '../models/upload_result.dart';
import '../security/data_redactor.dart';
import '../utils/network_utils.dart';
import '../utils/timestamp_utils.dart';
import 'bundle_compressor.dart';
import 'retry_manager.dart';

/// Uploads compressed diagnostic incident ZIP bundles to a configurable HTTPS
/// backend or custom upload handler.
class DiagnosticUploadService {
  /// Creates a [DiagnosticUploadService].
  DiagnosticUploadService({
    required DiagnosticConfig config,
    Dio? dio,
    BundleCompressor? compressor,
    RetryManager? retryManager,
    DataRedactor? redactor,
    DiagnosticLogger? logger,
  }) : _config = config,
       _dio = dio ?? Dio(),
       _ownsDio = dio == null,
       _compressor = compressor ?? BundleCompressor(),
       _retryManager = retryManager ?? RetryManager(),
       _redactor = redactor ?? DataRedactor(),
       _logger = logger ?? DiagnosticLogger();

  DiagnosticConfig _config;
  final Dio _dio;
  final bool _ownsDio;
  final BundleCompressor _compressor;
  final RetryManager _retryManager;
  final DataRedactor _redactor;
  final DiagnosticLogger _logger;

  final Set<CancelToken> _activeCancelTokens = <CancelToken>{};

  /// Updates configuration dynamically at runtime.
  void updateConfig(DiagnosticConfig config) {
    _config = config;
  }

  /// Uploads [incident]'s ZIP [bundleFile] using [idempotencyKey] and
  /// [attemptNumber].
  Future<UploadResult> uploadBundle({
    required DiagnosticIncident incident,
    required File bundleFile,
    required String idempotencyKey,
    required int attemptNumber,
  }) async {
    final now = TimestampUtils.nowUtc();

    final isValidBundle = await _compressor.verifyBundle(
      bundleFile,
      expectedSha256: incident.bundleChecksumSha256,
    );
    if (!isValidBundle) {
      return UploadResult(
        incidentId: incident.incidentId,
        status: IncidentUploadStatus.failed,
        timestamp: now,
        attemptNumber: attemptNumber,
        errorMessage:
            'Bundle file is missing or failed integrity verification.',
        isRetryable: false,
      );
    }

    if (_config.customUploadHandler != null) {
      try {
        return await _config.customUploadHandler!(incident, bundleFile);
      } catch (error) {
        _logger.warning(
          'DiagnosticUploadService',
          'Custom upload handler failed.',
          error: error,
        );
        return UploadResult(
          incidentId: incident.incidentId,
          status: IncidentUploadStatus.failed,
          timestamp: TimestampUtils.nowUtc(),
          attemptNumber: attemptNumber,
          errorMessage: error.toString(),
          isRetryable: true,
        );
      }
    }

    final uploadUrl = _config.resolvedUploadUrl;
    if (uploadUrl == null ||
        !NetworkUtils.isValidUploadEndpoint(
          uploadUrl,
          allowInsecureLocalhost: _config.allowInsecureLocalhostUpload,
        )) {
      return UploadResult(
        incidentId: incident.incidentId,
        status: IncidentUploadStatus.failed,
        timestamp: now,
        attemptNumber: attemptNumber,
        errorMessage: 'No valid HTTPS uploadEndpoint configured.',
        isRetryable: false,
      );
    }

    final cancelToken = CancelToken();
    _activeCancelTokens.add(cancelToken);

    try {
      final headers = <String, dynamic>{
        ..._config.uploadHeaders,
        'Idempotency-Key': idempotencyKey,
        'X-Diagnostic-Incident-Id': incident.incidentId,
        'X-Diagnostic-App-Id': incident.applicationId,
        'X-Diagnostic-Schema-Version': DiagnosticConstants.bundleSchemaVersion,
        if (incident.bundleChecksumSha256 != null)
          'X-Diagnostic-Checksum-SHA256': incident.bundleChecksumSha256!,
      };

      if (_config.authTokenProvider != null) {
        final token = await _config.authTokenProvider!();
        if (token != null && token.trim().isNotEmpty) {
          headers['Authorization'] = token.startsWith('Bearer ')
              ? token
              : 'Bearer $token';
        }
      }

      final formData = FormData.fromMap(<String, dynamic>{
        'incident_id': incident.incidentId,
        'session_id': incident.sessionId,
        'application_id': incident.applicationId,
        'trigger_type': incident.triggerType.name,
        'trigger_timestamp': TimestampUtils.toUtcIso8601(
          incident.triggerTimestamp,
        ),
        'schema_version': DiagnosticConstants.bundleSchemaVersion,
        if (incident.bundleChecksumSha256 != null)
          'checksum_sha256': incident.bundleChecksumSha256,
        'bundle': await MultipartFile.fromFile(
          bundleFile.path,
          filename: '${incident.incidentId}.zip',
        ),
      });

      final response = await _dio.post<dynamic>(
        uploadUrl,
        data: formData,
        cancelToken: cancelToken,
        options: Options(
          headers: headers,
          sendTimeout: _config.sendTimeout,
          receiveTimeout: _config.receiveTimeout,
          extra: const <String, dynamic>{
            DiagnosticDioInterceptor.sdkInternalRequestExtraKey: true,
          },
          validateStatus: (status) => status != null && status < 500,
        ),
      );

      final statusCode = response.statusCode ?? 0;
      if (statusCode >= 200 && statusCode < 300) {
        if (response.data is Map && response.data['acknowledged'] == false) {
          return UploadResult(
            incidentId: incident.incidentId,
            status: IncidentUploadStatus.failed,
            timestamp: TimestampUtils.nowUtc(),
            attemptNumber: attemptNumber,
            httpStatusCode: statusCode,
            errorMessage: 'Server declined upload acknowledgement.',
            isRetryable: true,
          );
        }
        final refId = _extractReferenceId(response.data);
        return UploadResult(
          incidentId: incident.incidentId,
          status: IncidentUploadStatus.uploaded,
          timestamp: TimestampUtils.nowUtc(),
          attemptNumber: attemptNumber,
          httpStatusCode: statusCode,
          remoteReferenceId: refId,
        );
      }

      final retryable = _retryManager.isRetryableStatusCode(statusCode);
      return UploadResult(
        incidentId: incident.incidentId,
        status: IncidentUploadStatus.failed,
        timestamp: TimestampUtils.nowUtc(),
        attemptNumber: attemptNumber,
        httpStatusCode: statusCode,
        errorMessage: 'Upload rejected with HTTP $statusCode.',
        isRetryable: retryable,
      );
    } on DioException catch (dioError) {
      final isCancelled = dioError.type == DioExceptionType.cancel;
      final rawMsg = dioError.message ?? dioError.type.name;
      return UploadResult(
        incidentId: incident.incidentId,
        status: isCancelled
            ? IncidentUploadStatus.cancelled
            : IncidentUploadStatus.failed,
        timestamp: TimestampUtils.nowUtc(),
        attemptNumber: attemptNumber,
        httpStatusCode: dioError.response?.statusCode,
        errorMessage: _redactor.redactText(rawMsg),
        isRetryable:
            !isCancelled && _retryManager.isRetryableDioException(dioError),
      );
    } catch (error) {
      return UploadResult(
        incidentId: incident.incidentId,
        status: IncidentUploadStatus.failed,
        timestamp: TimestampUtils.nowUtc(),
        attemptNumber: attemptNumber,
        errorMessage: _redactor.redactText(error.toString()),
        isRetryable: true,
      );
    } finally {
      _activeCancelTokens.remove(cancelToken);
    }
  }

  String? _extractReferenceId(dynamic data) {
    if (data is Map) {
      for (final key in const [
        'reference_id',
        'incident_id',
        'id',
        'receipt_id',
      ]) {
        final value = data[key];
        if (value != null && value.toString().isNotEmpty) {
          return value.toString();
        }
      }
    }
    return null;
  }

  /// Cancels any active HTTP upload requests and closes owned HTTP resources.
  void cancelInFlightUploads() {
    for (final token in _activeCancelTokens.toList(growable: false)) {
      if (!token.isCancelled) {
        token.cancel('SDK shutdown');
      }
    }
    _activeCancelTokens.clear();
  }

  /// Releases HTTP client resources if owned by this service.
  void dispose() {
    cancelInFlightUploads();
    if (_ownsDio) {
      _dio.close(force: false);
    }
  }
}
