import '../utils/timestamp_utils.dart';

/// Represents a sanitized HTTP API request/response record captured via Dio.
class ApiLogModel {
  /// Creates an [ApiLogModel].
  const ApiLogModel({
    required this.logId,
    required this.requestId,
    required this.sessionId,
    required this.method,
    required this.endpoint,
    required this.requestTimestamp,
    this.responseTimestamp,
    this.durationMs,
    this.statusCode,
    this.requestHeaders,
    this.responseHeaders,
    this.requestBody,
    this.responseBody,
    this.requestSizeBytes,
    this.responseSizeBytes,
    this.errorType,
    this.errorMessage,
    this.isCancelled = false,
    this.isTimeout = false,
    this.isNetworkError = false,
    this.route,
  });

  /// Unique API log row ID.
  final String logId;

  /// Request correlation identifier.
  final String requestId;

  /// Active diagnostic session identifier.
  final String sessionId;

  /// HTTP verb (`GET`, `POST`, etc.).
  final String method;

  /// Sanitized API endpoint URL (sensitive query parameters redacted).
  final String endpoint;

  /// UTC timestamp when the request started.
  final DateTime requestTimestamp;

  /// UTC timestamp when the response or error arrived.
  final DateTime? responseTimestamp;

  /// Round-trip duration in milliseconds.
  final int? durationMs;

  /// HTTP status code, if a response was received.
  final int? statusCode;

  /// Sanitized request headers (only when header capture is enabled).
  final Map<String, dynamic>? requestHeaders;

  /// Sanitized response headers (only when header capture is enabled).
  final Map<String, dynamic>? responseHeaders;

  /// Sanitized request body preview (only when explicitly enabled).
  final String? requestBody;

  /// Sanitized response body preview (only when explicitly enabled).
  final String? responseBody;

  /// Approximate request payload size in bytes.
  final int? requestSizeBytes;

  /// Approximate response payload size in bytes.
  final int? responseSizeBytes;

  /// Error classification (e.g. `connectionTimeout`, `receiveTimeout`, `cancel`).
  final String? errorType;

  /// Redacted error description.
  final String? errorMessage;

  /// Whether the request was cancelled.
  final bool isCancelled;

  /// Whether the request failed due to a timeout.
  final bool isTimeout;

  /// Whether the request failed due to a transport/network error.
  final bool isNetworkError;

  /// Active Flutter route when the request occurred.
  final String? route;

  /// Serializes this API log to JSON.
  Map<String, dynamic> toJson() => {
    'log_id': logId,
    'request_id': requestId,
    'session_id': sessionId,
    'method': method,
    'endpoint': endpoint,
    'request_timestamp': TimestampUtils.toUtcIso8601(requestTimestamp),
    if (responseTimestamp != null)
      'response_timestamp': TimestampUtils.toUtcIso8601(responseTimestamp!),
    if (durationMs != null) 'duration_ms': durationMs,
    if (statusCode != null) 'status_code': statusCode,
    if (requestHeaders != null) 'request_headers': requestHeaders,
    if (responseHeaders != null) 'response_headers': responseHeaders,
    if (requestBody != null) 'request_body': requestBody,
    if (responseBody != null) 'response_body': responseBody,
    if (requestSizeBytes != null) 'request_size_bytes': requestSizeBytes,
    if (responseSizeBytes != null) 'response_size_bytes': responseSizeBytes,
    if (errorType != null) 'error_type': errorType,
    if (errorMessage != null) 'error_message': errorMessage,
    'is_cancelled': isCancelled,
    'is_timeout': isTimeout,
    'is_network_error': isNetworkError,
    if (route != null) 'route': route,
  };

  /// Deserializes an [ApiLogModel] from JSON.
  factory ApiLogModel.fromJson(Map<String, dynamic> json) {
    return ApiLogModel(
      logId: json['log_id']?.toString() ?? '',
      requestId: json['request_id']?.toString() ?? '',
      sessionId: json['session_id']?.toString() ?? '',
      method: json['method']?.toString() ?? 'GET',
      endpoint: json['endpoint']?.toString() ?? '',
      requestTimestamp:
          TimestampUtils.tryParseUtc(json['request_timestamp']?.toString()) ??
          TimestampUtils.nowUtc(),
      responseTimestamp: TimestampUtils.tryParseUtc(
        json['response_timestamp']?.toString(),
      ),
      durationMs: (json['duration_ms'] as num?)?.toInt(),
      statusCode: (json['status_code'] as num?)?.toInt(),
      requestHeaders: json['request_headers'] is Map
          ? Map<String, dynamic>.from(json['request_headers'] as Map)
          : null,
      responseHeaders: json['response_headers'] is Map
          ? Map<String, dynamic>.from(json['response_headers'] as Map)
          : null,
      requestBody: json['request_body']?.toString(),
      responseBody: json['response_body']?.toString(),
      requestSizeBytes: (json['request_size_bytes'] as num?)?.toInt(),
      responseSizeBytes: (json['response_size_bytes'] as num?)?.toInt(),
      errorType: json['error_type']?.toString(),
      errorMessage: json['error_message']?.toString(),
      isCancelled: json['is_cancelled'] == true,
      isTimeout: json['is_timeout'] == true,
      isNetworkError: json['is_network_error'] == true,
      route: json['route']?.toString(),
    );
  }
}
