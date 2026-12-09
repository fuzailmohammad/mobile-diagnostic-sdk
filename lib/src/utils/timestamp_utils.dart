/// Utility helpers for UTC ISO-8601 timestamps and time windows.
abstract final class TimestampUtils {
  /// Returns the current UTC timestamp.
  static DateTime nowUtc() => DateTime.now().toUtc();

  /// Formats [dateTime] as a UTC ISO-8601 string.
  static String toUtcIso8601(DateTime dateTime) =>
      dateTime.toUtc().toIso8601String();

  /// Parses an ISO-8601 timestamp string into a UTC [DateTime], or returns
  /// `null` if parsing fails.
  static DateTime? tryParseUtc(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    return DateTime.tryParse(value)?.toUtc();
  }

  /// Converts [dateTime] to UTC milliseconds since epoch.
  static int toUtcMillis(DateTime dateTime) =>
      dateTime.toUtc().millisecondsSinceEpoch;

  /// Converts UTC milliseconds since epoch to a UTC [DateTime].
  static DateTime fromUtcMillis(int millis) =>
      DateTime.fromMillisecondsSinceEpoch(millis, isUtc: true);
}
