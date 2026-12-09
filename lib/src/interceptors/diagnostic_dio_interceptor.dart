import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../config/diagnostic_config.dart';
import '../core/diagnostic_logger.dart';
import '../models/api_log_model.dart';
import '../security/data_redactor.dart';
import '../security/sensitive_field_detector.dart';
import '../utils/diagnostic_id_generator.dart';
import '../utils/network_utils.dart';
import '../utils/timestamp_utils.dart';

/// Callback invoked when [DiagnosticDioInterceptor] completes an [ApiLogModel].
typedef ApiLogRecordedCallback = void Function(ApiLogModel apiLog);

/// Dio [Interceptor] that captures privacy-safe HTTP API diagnostics without
/// altering host request execution, responses, or exceptions.
class DiagnosticDioInterceptor extends Interceptor {
  /// Creates a [DiagnosticDioInterceptor].
  DiagnosticDioInterceptor({
    required DiagnosticConfig config,
    required ApiLogRecordedCallback onApiLog,
    String? Function()? sessionIdProvider,
    String? Function()? routeProvider,
    DiagnosticIdGenerator? idGenerator,
    DiagnosticLogger? logger,
  }) : _config = config,
       _onApiLog = onApiLog,
       _sessionIdProvider = sessionIdProvider,
       _routeProvider = routeProvider,
       _idGenerator = idGenerator ?? DiagnosticIdGenerator(),
       _logger = logger ?? DiagnosticLogger() {
    _rebuildRedactor();
  }

  /// Extra key placed on internal SDK upload requests so they are never logged.
  static const String sdkInternalRequestExtraKey =
      '_mobile_diagnostic_sdk_internal_request';

  static const String _requestStartExtraKey = '_mds_request_start_utc';
  static const String _requestIdExtraKey = '_mds_request_id';
  static const String _requestRouteExtraKey = '_mds_request_route';

  DiagnosticConfig _config;
  final ApiLogRecordedCallback _onApiLog;
  final String? Function()? _sessionIdProvider;
  final String? Function()? _routeProvider;
  final DiagnosticIdGenerator _idGenerator;
  final DiagnosticLogger _logger;
  late DataRedactor _redactor;

  /// Updates configuration dynamically at runtime.
  void updateConfig(DiagnosticConfig config) {
    _config = config;
    _rebuildRedactor();
  }

  void _rebuildRedactor() {
    _redactor = DataRedactor(
      detector: SensitiveFieldDetector(
        extraSensitiveFields: _config.sensitiveFieldNames,
        extraSensitiveHeaders: _config.sensitiveHeaderNames,
      ),
    );
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    try {
      if (_shouldCapture(options)) {
        options.extra[_requestStartExtraKey] = TimestampUtils.nowUtc();
        options.extra[_requestIdExtraKey] = _idGenerator.generateRequestId();
        options.extra[_requestRouteExtraKey] = _routeProvider?.call();
      }
    } catch (error) {
      _logger.warning(
        'DiagnosticDioInterceptor',
        'Error in onRequest metadata capture.',
        error: error,
      );
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    try {
      if (_shouldCapture(response.requestOptions)) {
        _emitLog(options: response.requestOptions, response: response);
      }
    } catch (error) {
      _logger.warning(
        'DiagnosticDioInterceptor',
        'Error in onResponse logging.',
        error: error,
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    try {
      if (_shouldCapture(err.requestOptions)) {
        _emitLog(
          options: err.requestOptions,
          response: err.response,
          dioException: err,
        );
      }
    } catch (error) {
      _logger.warning(
        'DiagnosticDioInterceptor',
        'Error in onError logging.',
        error: error,
      );
    }
    handler.next(err);
  }

  bool _shouldCapture(RequestOptions options) {
    if (options.extra[sdkInternalRequestExtraKey] == true) {
      return false;
    }
    if (!_config.diagnosticsEnabled ||
        !_config.hasUserConsent ||
        !_config.enableApiMonitoring) {
      return false;
    }
    final rule = _matchingRule(options.uri.toString());
    if (rule != null && !rule.enabled) {
      return false;
    }
    return true;
  }

  void _emitLog({
    required RequestOptions options,
    Response<dynamic>? response,
    DioException? dioException,
  }) {
    final start =
        (options.extra[_requestStartExtraKey] as DateTime?) ??
        TimestampUtils.nowUtc();
    final end = TimestampUtils.nowUtc();
    final durationMs = end.difference(start).inMilliseconds;
    final requestId =
        (options.extra[_requestIdExtraKey] as String?) ??
        _idGenerator.generateRequestId();
    final route =
        (options.extra[_requestRouteExtraKey] as String?) ??
        _routeProvider?.call();

    final rawUrl = options.uri.toString();
    final rule = _matchingRule(rawUrl);

    final captureHeaders = rule?.captureHeaders ?? _config.captureHeaders;
    final captureRequestBody =
        rule?.captureRequestBody ?? _config.captureRequestBodies;
    final captureResponseBody =
        rule?.captureResponseBody ?? _config.captureResponseBodies;
    final captureQuery =
        rule?.captureQueryParameters ?? _config.captureQueryParameters;
    final maxPayloadBytes =
        rule?.maxPayloadBytes ?? _config.maxPayloadSizeBytes;
    final extraSensitive = rule?.additionalSensitiveFields ?? const <String>{};

    final sanitizedEndpoint = NetworkUtils.sanitizeUrl(
      rawUrl,
      redactAllQueryValues: !captureQuery,
      sensitiveQueryKeys: _config.sensitiveFieldNames,
    );

    Map<String, dynamic>? reqHeaders;
    if (captureHeaders && options.headers.isNotEmpty) {
      reqHeaders = _redactor.redactHeaders(
        options.headers.map((k, v) => MapEntry(k, v)),
      );
    }

    Map<String, dynamic>? respHeaders;
    if (captureHeaders && response != null && !response.headers.isEmpty) {
      respHeaders = _redactor.redactHeaders(
        response.headers.map.map((k, v) => MapEntry(k, v)),
      );
    }

    final reqSize = _estimateSize(options.data);
    final respSize =
        _estimateSize(response?.data) ?? _parseContentLength(response?.headers);

    String? reqBody;
    if (captureRequestBody && options.data != null) {
      reqBody = _serializeSafeBody(
        options.data,
        maxBytes: maxPayloadBytes,
        extraSensitive: extraSensitive,
      );
    }

    String? respBody;
    if (captureResponseBody && response?.data != null) {
      respBody = _serializeSafeBody(
        response!.data,
        maxBytes: maxPayloadBytes,
        extraSensitive: extraSensitive,
      );
    }

    final isCancelled = dioException?.type == DioExceptionType.cancel;
    final isTimeout =
        dioException?.type == DioExceptionType.connectionTimeout ||
        dioException?.type == DioExceptionType.sendTimeout ||
        dioException?.type == DioExceptionType.receiveTimeout ||
        dioException?.type == DioExceptionType.transformTimeout;
    final isNetworkError =
        dioException?.type == DioExceptionType.connectionError ||
        dioException?.type == DioExceptionType.badCertificate ||
        (dioException?.type == DioExceptionType.unknown && response == null);

    final log = ApiLogModel(
      logId: _idGenerator.generatePrefixedId('api'),
      requestId: requestId,
      sessionId: _sessionIdProvider?.call() ?? 'unknown_session',
      method: options.method.toUpperCase(),
      endpoint: sanitizedEndpoint,
      requestTimestamp: start,
      responseTimestamp: end,
      durationMs: durationMs >= 0 ? durationMs : 0,
      statusCode: response?.statusCode,
      requestHeaders: reqHeaders,
      responseHeaders: respHeaders,
      requestBody: reqBody,
      responseBody: respBody,
      requestSizeBytes: reqSize,
      responseSizeBytes: respSize,
      errorType: dioException?.type.name,
      errorMessage: dioException?.message != null
          ? _redactor.redactText(dioException!.message!)
          : null,
      isCancelled: isCancelled,
      isTimeout: isTimeout,
      isNetworkError: isNetworkError,
      route: route,
    );

    _onApiLog(log);
  }

  EndpointCaptureRule? _matchingRule(String url) {
    if (_config.endpointCaptureRules.isEmpty) {
      return null;
    }
    for (final entry in _config.endpointCaptureRules.entries) {
      if (url.contains(entry.key)) {
        return entry.value;
      }
    }
    return null;
  }

  String? _serializeSafeBody(
    dynamic data, {
    required int maxBytes,
    required Set<String> extraSensitive,
  }) {
    if (data is FormData) {
      final fields = <String, String>{};
      for (final f in data.fields) {
        fields[f.key] = f.value;
      }
      final redactedFields = _redactor.redactMap(
        fields,
        additionalSensitiveFields: extraSensitive,
      );
      return _redactor.truncateUtf8(
        'FormData(fields: $redactedFields, files: ${data.files.length})',
        maxBytes,
      );
    }
    if (data is MultipartFile) {
      return '[MULTIPART_FILE:${data.length}_BYTES]';
    }
    return _redactor.redactAndSerializePayload(
      data,
      maxBytes: maxBytes,
      additionalSensitiveFields: extraSensitive,
    );
  }

  int? _estimateSize(dynamic data) {
    if (data == null) return null;
    if (data is Uint8List) return data.length;
    if (data is List<int>) return data.length;
    if (data is String) return data.length;
    if (data is FormData) return data.length;
    return null;
  }

  int? _parseContentLength(Headers? headers) {
    final raw = headers?.value(Headers.contentLengthHeader);
    return raw == null ? null : int.tryParse(raw);
  }
}
