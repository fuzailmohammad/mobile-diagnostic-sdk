import '../utils/timestamp_utils.dart';

/// High-level network transport types captured without collecting SSID/BSSID/IP.
enum DiagnosticNetworkType { wifi, mobile, ethernet, vpn, other, none }

/// Represents a network connectivity and reachability observation.
class NetworkInfoModel {
  /// Creates a [NetworkInfoModel].
  const NetworkInfoModel({
    required this.logId,
    required this.sessionId,
    required this.timestamp,
    required this.eventType,
    required this.connectionType,
    required this.isConnected,
    required this.hasInternetReachability,
    this.availableTransports = const <DiagnosticNetworkType>[],
    this.reachabilityLatencyMs,
  });

  /// Unique network log identifier.
  final String logId;

  /// Active session identifier.
  final String sessionId;

  /// UTC timestamp of the network observation.
  final DateTime timestamp;

  /// Event classification (`NETWORK_CONNECTED`, `NETWORK_DISCONNECTED`, `NETWORK_TYPE_CHANGED`).
  final String eventType;

  /// Primary active connection type.
  final DiagnosticNetworkType connectionType;

  /// Whether a network interface is available.
  final bool isConnected;

  /// Whether actual internet reachability was verified (distinct from interface state).
  final bool hasInternetReachability;

  /// All active transport types reported by the OS.
  final List<DiagnosticNetworkType> availableTransports;

  /// Optional reachability probe duration in milliseconds.
  final int? reachabilityLatencyMs;

  /// Serializes this network snapshot to JSON.
  Map<String, dynamic> toJson() => {
    'log_id': logId,
    'session_id': sessionId,
    'timestamp': TimestampUtils.toUtcIso8601(timestamp),
    'event_type': eventType,
    'connection_type': connectionType.name,
    'is_connected': isConnected,
    'has_internet_reachability': hasInternetReachability,
    'available_transports': availableTransports
        .map((e) => e.name)
        .toList(growable: false),
    if (reachabilityLatencyMs != null)
      'reachability_latency_ms': reachabilityLatencyMs,
  };

  /// Deserializes a [NetworkInfoModel] from JSON.
  factory NetworkInfoModel.fromJson(Map<String, dynamic> json) {
    final rawTransports = json['available_transports'];
    final transports = <DiagnosticNetworkType>[];
    if (rawTransports is List) {
      for (final item in rawTransports) {
        transports.add(
          DiagnosticNetworkType.values.firstWhere(
            (e) => e.name == item.toString(),
            orElse: () => DiagnosticNetworkType.other,
          ),
        );
      }
    }
    return NetworkInfoModel(
      logId: json['log_id']?.toString() ?? '',
      sessionId: json['session_id']?.toString() ?? '',
      timestamp:
          TimestampUtils.tryParseUtc(json['timestamp']?.toString()) ??
          TimestampUtils.nowUtc(),
      eventType: json['event_type']?.toString() ?? '',
      connectionType: DiagnosticNetworkType.values.firstWhere(
        (e) => e.name == json['connection_type'],
        orElse: () => DiagnosticNetworkType.none,
      ),
      isConnected: json['is_connected'] == true,
      hasInternetReachability: json['has_internet_reachability'] == true,
      availableTransports: transports,
      reachabilityLatencyMs: (json['reachability_latency_ms'] as num?)?.toInt(),
    );
  }
}
