import '../utils/timestamp_utils.dart';

/// Origin category for captured application and framework errors.
enum DiagnosticErrorSourceType {
  flutterFramework,
  platformDispatcher,
  applicationManual,
  sdkInternal,
}

/// Represents a sanitized application or framework error record.
class ErrorLogModel {
  /// Creates an [ErrorLogModel].
  const ErrorLogModel({
    required this.errorId,
    required this.sessionId,
    required this.timestamp,
    required this.sourceType,
    required this.errorType,
    required this.message,
    this.stackTrace,
    this.source,
    this.route,
    this.isFatal = false,
    this.metadata = const <String, dynamic>{},
  });

  /// Unique error log identifier.
  final String errorId;

  /// Active session identifier.
  final String sessionId;

  /// UTC timestamp when the error was captured.
  final DateTime timestamp;

  /// Classification of where the error was intercepted.
  final DiagnosticErrorSourceType sourceType;

  /// Runtime type name of the exception or error object.
  final String errorType;

  /// Redacted error message.
  final String message;

  /// Redacted, length-bounded stack trace string.
  final String? stackTrace;

  /// Logical feature or flow tag provided by the host app (e.g. `loan_journey`).
  final String? source;

  /// Active Flutter route when the error occurred.
  final String? route;

  /// Whether the error was marked as fatal / unhandled.
  final bool isFatal;

  /// Additional redacted error metadata.
  final Map<String, dynamic> metadata;

  /// Serializes this error log to JSON.
  Map<String, dynamic> toJson() => {
    'error_id': errorId,
    'session_id': sessionId,
    'timestamp': TimestampUtils.toUtcIso8601(timestamp),
    'source_type': sourceType.name,
    'error_type': errorType,
    'message': message,
    if (stackTrace != null) 'stack_trace': stackTrace,
    if (source != null) 'source': source,
    if (route != null) 'route': route,
    'is_fatal': isFatal,
    if (metadata.isNotEmpty) 'metadata': metadata,
  };

  /// Deserializes an [ErrorLogModel] from JSON.
  factory ErrorLogModel.fromJson(Map<String, dynamic> json) {
    return ErrorLogModel(
      errorId: json['error_id']?.toString() ?? '',
      sessionId: json['session_id']?.toString() ?? '',
      timestamp:
          TimestampUtils.tryParseUtc(json['timestamp']?.toString()) ??
          TimestampUtils.nowUtc(),
      sourceType: DiagnosticErrorSourceType.values.firstWhere(
        (e) => e.name == json['source_type'],
        orElse: () => DiagnosticErrorSourceType.applicationManual,
      ),
      errorType: json['error_type']?.toString() ?? 'Error',
      message: json['message']?.toString() ?? '',
      stackTrace: json['stack_trace']?.toString(),
      source: json['source']?.toString(),
      route: json['route']?.toString(),
      isFatal: json['is_fatal'] == true,
      metadata: json['metadata'] is Map
          ? Map<String, dynamic>.from(json['metadata'] as Map)
          : const <String, dynamic>{},
    );
  }
}
