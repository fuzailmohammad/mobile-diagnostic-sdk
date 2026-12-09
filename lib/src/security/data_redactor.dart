import 'dart:convert';
import 'dart:typed_data';

import '../core/diagnostic_constants.dart';
import 'sensitive_field_detector.dart';

/// Redacts sensitive values from JSON payloads, HTTP headers, error messages,
/// and stack traces prior to persistence.
class DataRedactor {
  /// Creates a [DataRedactor].
  DataRedactor({SensitiveFieldDetector? detector})
    : _detector = detector ?? SensitiveFieldDetector();

  final SensitiveFieldDetector _detector;

  static final RegExp _bearerRegex = RegExp(
    r'(Bearer|Basic)\s+[A-Za-z0-9\-._~+/]+=*',
    caseSensitive: false,
  );
  static final RegExp _jwtRegex = RegExp(
    r'\beyJ[A-Za-z0-9_-]{8,}\.[A-Za-z0-9_-]{8,}\.[A-Za-z0-9_-]{8,}\b',
  );
  static final RegExp _cardRegex = RegExp(r'\b(?:\d[ -]*?){13,19}\b');
  static final RegExp _aadhaarRegex = RegExp(
    r'\b\d{4}[\s-]?\d{4}[\s-]?\d{4}\b',
  );

  /// Recursively redacts sensitive fields in JSON-compatible structures.
  dynamic redactValue(
    dynamic value, {
    Set<String> additionalSensitiveFields = const <String>{},
    int depth = 0,
    int maxDepth = 16,
  }) {
    if (value == null) {
      return null;
    }
    if (depth >= maxDepth) {
      return '[MAX_DEPTH_REACHED]';
    }
    if (value is Map) {
      final result = <String, dynamic>{};
      for (final entry in value.entries) {
        final key = entry.key.toString();
        if (_detector.isSensitiveField(
          key,
          additionalFields: additionalSensitiveFields,
        )) {
          result[key] = DiagnosticConstants.redactedValue;
        } else {
          result[key] = redactValue(
            entry.value,
            additionalSensitiveFields: additionalSensitiveFields,
            depth: depth + 1,
            maxDepth: maxDepth,
          );
        }
      }
      return result;
    }
    if (value is List) {
      return value
          .map(
            (item) => redactValue(
              item,
              additionalSensitiveFields: additionalSensitiveFields,
              depth: depth + 1,
              maxDepth: maxDepth,
            ),
          )
          .toList(growable: false);
    }
    if (value is Uint8List) {
      return '[BINARY_DATA:${value.length}_BYTES]';
    }
    if (value is String) {
      return redactText(value);
    }
    if (value is num || value is bool) {
      return value;
    }
    return redactText(value.toString());
  }

  /// Redacts a map of diagnostic attributes.
  Map<String, dynamic> redactMap(
    Map<String, dynamic> input, {
    Set<String> additionalSensitiveFields = const <String>{},
  }) {
    final redacted = redactValue(
      input,
      additionalSensitiveFields: additionalSensitiveFields,
    );
    if (redacted is Map<String, dynamic>) {
      return redacted;
    }
    return const <String, dynamic>{};
  }

  /// Redacts HTTP headers while preserving non-sensitive header keys.
  Map<String, dynamic> redactHeaders(Map<String, dynamic> headers) {
    final output = <String, dynamic>{};
    for (final entry in headers.entries) {
      final key = entry.key;
      if (_detector.isSensitiveHeader(key)) {
        output[key] = DiagnosticConstants.redactedValue;
      } else {
        output[key] = redactValue(entry.value);
      }
    }
    return output;
  }

  /// Serializes and redacts an HTTP payload, safely handling binary/multipart
  /// data and bounding output to [maxBytes].
  String? redactAndSerializePayload(
    dynamic payload, {
    required int maxBytes,
    Set<String> additionalSensitiveFields = const <String>{},
  }) {
    if (payload == null) {
      return null;
    }
    if (payload is Uint8List) {
      return '[BINARY_PAYLOAD:${payload.length}_BYTES]';
    }
    if (payload is Stream) {
      return '[STREAM_PAYLOAD]';
    }

    String serialized;
    if (payload is Map || payload is List) {
      final redacted = redactValue(
        payload,
        additionalSensitiveFields: additionalSensitiveFields,
      );
      serialized = jsonEncode(redacted);
    } else if (payload is String) {
      final bounded = payload.length > maxBytes * 4
          ? '${payload.substring(0, maxBytes * 4)}...[TRUNCATED]'
          : payload;
      final trimmed = bounded.trim();
      if ((trimmed.startsWith('{') && trimmed.endsWith('}')) ||
          (trimmed.startsWith('[') && trimmed.endsWith(']'))) {
        try {
          final decoded = jsonDecode(trimmed);
          final redacted = redactValue(
            decoded,
            additionalSensitiveFields: additionalSensitiveFields,
          );
          serialized = jsonEncode(redacted);
        } catch (_) {
          serialized = redactText(bounded);
        }
      } else {
        serialized = redactText(bounded);
      }
    } else {
      final rawStr = payload.toString();
      final bounded = rawStr.length > maxBytes * 4
          ? '${rawStr.substring(0, maxBytes * 4)}...[TRUNCATED]'
          : rawStr;
      serialized = redactText(bounded);
    }

    return truncateUtf8(serialized, maxBytes);
  }

  /// Redacts inline credentials/tokens/card numbers/Aadhaar numbers from free text.
  String redactText(String text) {
    if (text.isEmpty) {
      return text;
    }
    var result = text.replaceAllMapped(
      _bearerRegex,
      (m) => '${m.group(1)} ${DiagnosticConstants.redactedValue}',
    );
    result = result.replaceAll(_jwtRegex, DiagnosticConstants.redactedValue);
    result = result.replaceAll(
      _aadhaarRegex,
      DiagnosticConstants.redactedValue,
    );
    result = result.replaceAllMapped(_cardRegex, (match) {
      final digits = match.group(0)!.replaceAll(RegExp(r'\D'), '');
      if (digits.length >= 13 && digits.length <= 19 && _passesLuhn(digits)) {
        return DiagnosticConstants.redactedValue;
      }
      return match.group(0)!;
    });
    return result;
  }

  /// Redacts sensitive tokens from a stack trace and bounds its length.
  String? sanitizeStackTrace(StackTrace? stackTrace, {required int maxLength}) {
    if (stackTrace == null) {
      return null;
    }
    final redacted = redactText(stackTrace.toString());
    if (redacted.length <= maxLength) {
      return redacted;
    }
    return '${redacted.substring(0, maxLength)}\n...[TRUNCATED]';
  }

  /// Truncates a string to at most [maxBytes] UTF-8 bytes safely in O(log N).
  String truncateUtf8(String input, int maxBytes) {
    if (maxBytes <= 0 || input.isEmpty) {
      return '';
    }
    // UTF-8 uses at least 1 byte per UTF-16 code unit, so input longer than
    // maxBytes definitely overflows and can be sliced before encoding.
    if (input.length <= maxBytes && utf8.encode(input).length <= maxBytes) {
      return input;
    }

    var low = 0;
    var high = input.length < maxBytes ? input.length : maxBytes;
    while (low < high) {
      final mid = (low + high + 1) >> 1;
      if (utf8.encode(input.substring(0, mid)).length <= maxBytes) {
        low = mid;
      } else {
        high = mid - 1;
      }
    }
    // Avoid splitting a UTF-16 surrogate pair.
    if (low > 0 && low < input.length) {
      final lastUnit = input.codeUnitAt(low - 1);
      if (lastUnit >= 0xD800 && lastUnit <= 0xDBFF) {
        low--;
      }
    }
    return '${input.substring(0, low)}...[TRUNCATED]';
  }

  static bool _passesLuhn(String digits) {
    var sum = 0;
    var alternate = false;
    for (var i = digits.length - 1; i >= 0; i--) {
      var n = int.parse(digits[i]);
      if (alternate) {
        n *= 2;
        if (n > 9) {
          n -= 9;
        }
      }
      sum += n;
      alternate = !alternate;
    }
    return sum % 10 == 0;
  }
}
