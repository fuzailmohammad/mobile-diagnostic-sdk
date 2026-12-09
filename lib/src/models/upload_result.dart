import '../utils/timestamp_utils.dart';
import 'diagnostic_incident.dart';

/// Represents the outcome of an incident bundle upload attempt or status update.
class UploadResult {
  /// Creates an [UploadResult].
  const UploadResult({
    required this.incidentId,
    required this.status,
    required this.timestamp,
    this.attemptNumber = 1,
    this.httpStatusCode,
    this.remoteReferenceId,
    this.errorMessage,
    this.isRetryable = false,
  });

  /// Identifier of the incident whose bundle was processed.
  final String incidentId;

  /// Current upload status after this operation.
  final IncidentUploadStatus status;

  /// UTC timestamp of this upload result.
  final DateTime timestamp;

  /// Attempt count for this upload.
  final int attemptNumber;

  /// HTTP response status code, if a server response was received.
  final int? httpStatusCode;

  /// Server-assigned acknowledgement/reference identifier, if returned.
  final String? remoteReferenceId;

  /// Sanitized failure description, if upload failed.
  final String? errorMessage;

  /// Whether the failure is transient and eligible for retry.
  final bool isRetryable;

  /// Whether the upload succeeded and was acknowledged.
  bool get isSuccess => status == IncidentUploadStatus.uploaded;

  /// Serializes this result to JSON.
  Map<String, dynamic> toJson() => {
    'incident_id': incidentId,
    'status': status.name,
    'timestamp': TimestampUtils.toUtcIso8601(timestamp),
    'attempt_number': attemptNumber,
    if (httpStatusCode != null) 'http_status_code': httpStatusCode,
    if (remoteReferenceId != null) 'remote_reference_id': remoteReferenceId,
    if (errorMessage != null) 'error_message': errorMessage,
    'is_retryable': isRetryable,
  };
}
