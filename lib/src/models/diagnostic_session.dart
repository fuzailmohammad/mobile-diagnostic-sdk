import '../utils/timestamp_utils.dart';

/// Represents an application execution session tracked by the SDK.
class DiagnosticSession {
  /// Creates a [DiagnosticSession].
  const DiagnosticSession({
    required this.sessionId,
    required this.applicationId,
    required this.installationId,
    required this.startedAt,
    this.endedAt,
    this.userId,
    this.appVersion,
    this.buildNumber,
    this.platform,
    this.isActive = true,
  });

  /// Unique session identifier.
  final String sessionId;

  /// Application identifier.
  final String applicationId;

  /// App-scoped installation identifier.
  final String installationId;

  /// UTC timestamp when the session started.
  final DateTime startedAt;

  /// UTC timestamp when the session ended, if ended.
  final DateTime? endedAt;

  /// Optional authenticated user ID set by the host application.
  final String? userId;

  /// Host application semantic version.
  final String? appVersion;

  /// Host application build number.
  final String? buildNumber;

  /// Operating system platform.
  final String? platform;

  /// Whether the session is currently active.
  final bool isActive;

  /// Creates a copy with updated fields.
  DiagnosticSession copyWith({
    String? sessionId,
    String? applicationId,
    String? installationId,
    DateTime? startedAt,
    DateTime? endedAt,
    String? userId,
    String? appVersion,
    String? buildNumber,
    String? platform,
    bool? isActive,
  }) {
    return DiagnosticSession(
      sessionId: sessionId ?? this.sessionId,
      applicationId: applicationId ?? this.applicationId,
      installationId: installationId ?? this.installationId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      userId: userId ?? this.userId,
      appVersion: appVersion ?? this.appVersion,
      buildNumber: buildNumber ?? this.buildNumber,
      platform: platform ?? this.platform,
      isActive: isActive ?? this.isActive,
    );
  }

  /// Serializes this session to JSON.
  Map<String, dynamic> toJson() => {
    'session_id': sessionId,
    'application_id': applicationId,
    'installation_id': installationId,
    'started_at': TimestampUtils.toUtcIso8601(startedAt),
    if (endedAt != null) 'ended_at': TimestampUtils.toUtcIso8601(endedAt!),
    if (userId != null) 'user_id': userId,
    if (appVersion != null) 'app_version': appVersion,
    if (buildNumber != null) 'build_number': buildNumber,
    if (platform != null) 'platform': platform,
    'is_active': isActive,
  };

  /// Deserializes a [DiagnosticSession] from JSON.
  factory DiagnosticSession.fromJson(Map<String, dynamic> json) {
    return DiagnosticSession(
      sessionId: json['session_id']?.toString() ?? '',
      applicationId: json['application_id']?.toString() ?? '',
      installationId: json['installation_id']?.toString() ?? '',
      startedAt:
          TimestampUtils.tryParseUtc(json['started_at']?.toString()) ??
          TimestampUtils.nowUtc(),
      endedAt: TimestampUtils.tryParseUtc(json['ended_at']?.toString()),
      userId: json['user_id']?.toString(),
      appVersion: json['app_version']?.toString(),
      buildNumber: json['build_number']?.toString(),
      platform: json['platform']?.toString(),
      isActive: json['is_active'] != false,
    );
  }
}
