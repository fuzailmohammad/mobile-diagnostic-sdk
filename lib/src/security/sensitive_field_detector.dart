/// Identifies sensitive field names, HTTP headers, and credential patterns
/// that must be redacted before diagnostic persistence.
class SensitiveFieldDetector {
  /// Creates a [SensitiveFieldDetector].
  SensitiveFieldDetector({
    Set<String> extraSensitiveFields = const <String>{},
    Set<String> extraSensitiveHeaders = const <String>{},
  }) : _extraFields = extraSensitiveFields.map(_normalize).toSet(),
       _extraHeaders = extraSensitiveHeaders.map(_normalize).toSet();

  static final Set<String> defaultSensitiveFieldTokens = <String>{
    'password',
    'passwd',
    'passcode',
    'pwd',
    'otp',
    'pin',
    'mpin',
    'tpin',
    'cvv',
    'cvc',
    'cvv2',
    'token',
    'accesstoken',
    'refreshtoken',
    'idtoken',
    'authtoken',
    'secret',
    'clientsecret',
    'apikey',
    'privatekey',
    'encryptionkey',
    'sessionid',
    'cookie',
    'setcookie',
    'authorization',
    'bearer',
    'aadhaar',
    'aadhar',
    'pan',
    'pannumber',
    'cardnumber',
    'creditcard',
    'debitcard',
    'expiry',
    'bankaccount',
    'accountnumber',
    'ifsc',
    'iban',
    'routingnumber',
    'swift',
    'kyc',
    'ssn',
    'passport',
    'dob',
    'dateofbirth',
    'biometric',
  };

  static final Set<String> defaultSensitiveHeaders = <String>{
    'authorization',
    'proxyauthorization',
    'cookie',
    'setcookie',
    'xauthtoken',
    'xapikey',
    'xaccesstoken',
    'xrefreshtoken',
    'xcsrftoken',
    'xxsrftoken',
    'xsessionid',
    'apikey',
    'secret',
  };

  final Set<String> _extraFields;
  final Set<String> _extraHeaders;

  /// Returns `true` if [fieldName] is considered sensitive.
  bool isSensitiveField(
    String fieldName, {
    Set<String> additionalFields = const <String>{},
  }) {
    final normalized = _normalize(fieldName);
    if (normalized.isEmpty) {
      return false;
    }
    if (defaultSensitiveFieldTokens.contains(normalized) ||
        _extraFields.contains(normalized)) {
      return true;
    }
    for (final extra in additionalFields) {
      final normExtra = _normalize(extra);
      if (normExtra.isNotEmpty &&
          (normalized == normExtra || normalized.contains(normExtra))) {
        return true;
      }
    }
    for (final token in defaultSensitiveFieldTokens) {
      if (normalized.contains(token)) {
        return true;
      }
    }
    for (final token in _extraFields) {
      if (token.isNotEmpty && normalized.contains(token)) {
        return true;
      }
    }
    return false;
  }

  /// Returns `true` if HTTP [headerName] is considered sensitive.
  bool isSensitiveHeader(String headerName) {
    final normalized = _normalize(headerName);
    if (normalized.isEmpty) {
      return false;
    }
    return defaultSensitiveHeaders.contains(normalized) ||
        _extraHeaders.contains(normalized) ||
        _extraFields.contains(normalized) ||
        normalized.contains('token') ||
        normalized.contains('secret') ||
        normalized.contains('auth') ||
        normalized.contains('cookie') ||
        normalized.contains('key');
  }

  static String _normalize(String input) =>
      input.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
}
