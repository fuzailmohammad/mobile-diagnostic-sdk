import '../core/diagnostic_constants.dart';

/// Utilities for sanitizing URLs and network metadata before persistence.
abstract final class NetworkUtils {
  static final Set<String> _defaultSensitiveQueryKeys = <String>{
    'token',
    'access_token',
    'refresh_token',
    'id_token',
    'auth',
    'authorization',
    'password',
    'passwd',
    'pwd',
    'secret',
    'api_key',
    'apikey',
    'key',
    'otp',
    'pin',
    'cvv',
    'cvc',
    'pan',
    'card',
    'aadhaar',
    'ssn',
    'session',
    'session_id',
    'sid',
    'code',
    'signature',
    'sig',
    'x-amz-signature',
    'x-amz-credential',
  };

  /// Sanitizes a URI by removing userInfo, clearing fragments, and redacting
  /// query parameters.
  ///
  /// When [redactAllQueryValues] is true (default for WebView and strict API
  /// logs), every query parameter value is replaced with `[REDACTED]`.
  /// Otherwise, only keys matching [sensitiveQueryKeys] are redacted.
  static String sanitizeUrl(
    String rawUrl, {
    bool redactAllQueryValues = true,
    Set<String> sensitiveQueryKeys = const <String>{},
    bool stripFragment = true,
  }) {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) {
      return '';
    }
    final uri = Uri.tryParse(trimmed);
    if (uri == null) {
      return _fallbackSanitize(trimmed);
    }

    final normalizedSensitive = <String>{
      ..._defaultSensitiveQueryKeys,
      ...sensitiveQueryKeys.map((e) => e.toLowerCase()),
    };

    String? sanitizedQuery;
    if (uri.hasQuery) {
      final params = uri.queryParametersAll;
      final parts = <String>[];
      for (final entry in params.entries) {
        final keyLower = entry.key.toLowerCase();
        final shouldRedact =
            redactAllQueryValues ||
            normalizedSensitive.any((s) => keyLower.contains(s));
        for (final val in entry.value) {
          final encodedKey = Uri.encodeQueryComponent(entry.key);
          if (shouldRedact) {
            parts.add('$encodedKey=${DiagnosticConstants.redactedValue}');
          } else {
            parts.add('$encodedKey=${Uri.encodeQueryComponent(val)}');
          }
        }
      }
      sanitizedQuery = parts.join('&');
    }

    final sanitized = Uri(
      scheme: uri.scheme,
      host: uri.host,
      port: uri.hasPort ? uri.port : null,
      path: uri.path,
      query: sanitizedQuery,
      fragment: stripFragment ? null : (uri.hasFragment ? uri.fragment : null),
    );
    return sanitized.toString();
  }

  /// Validates that an endpoint URL uses HTTPS (or localhost HTTP only when
  /// [allowInsecureLocalhost] is true for local mock testing).
  static bool isValidUploadEndpoint(
    String url, {
    bool allowInsecureLocalhost = false,
  }) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      return false;
    }
    final scheme = uri.scheme.toLowerCase();
    if (scheme == 'https') {
      return true;
    }
    if (allowInsecureLocalhost && scheme == 'http') {
      final host = uri.host.toLowerCase();
      return host == 'localhost' || host == '127.0.0.1' || host == '::1';
    }
    return false;
  }

  static String _fallbackSanitize(String url) {
    final withoutFragment = url.split('#').first;
    final qIndex = withoutFragment.indexOf('?');
    if (qIndex == -1) {
      return withoutFragment;
    }
    return '${withoutFragment.substring(0, qIndex)}?${DiagnosticConstants.redactedValue}';
  }
}
