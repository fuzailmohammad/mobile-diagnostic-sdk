import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_diagnostic_sdk/src/core/diagnostic_constants.dart';
import 'package:mobile_diagnostic_sdk/src/security/data_redactor.dart';
import 'package:mobile_diagnostic_sdk/src/security/secure_storage_manager.dart';
import 'package:mobile_diagnostic_sdk/src/security/sensitive_field_detector.dart';
import 'package:mobile_diagnostic_sdk/src/utils/network_utils.dart';

class _InMemoryKeyValueStore implements SecureKeyValueStore {
  final Map<String, String> _map = <String, String>{};

  @override
  Future<void> delete(String key) async => _map.remove(key);

  @override
  Future<String?> read(String key) async => _map[key];

  @override
  Future<void> write(String key, String value) async => _map[key] = value;
}

void main() {
  group('SensitiveFieldDetector & DataRedactor', () {
    final redactor = DataRedactor(
      detector: SensitiveFieldDetector(
        extraSensitiveFields: const {'customer_pan', 'secret_note'},
        extraSensitiveHeaders: const {'x-custom-secret'},
      ),
    );

    test('redacts nested JSON sensitive fields recursively', () {
      final redacted = redactor.redactMap({
        'user': {
          'name': 'Alice',
          'password': 'mySecretPassword',
          'otp': '123456',
          'kyc': {'status': 'verified'},
          'profile': {
            'aadhaar_number': '1234 5678 9012',
            'customer_pan': 'ABCDE1234F',
          },
        },
        'items': [
          {'accessToken': 'abc', 'status': 'ok'},
        ],
      });

      final user = redacted['user'] as Map<String, dynamic>;
      expect(user['name'], 'Alice');
      expect(user['password'], DiagnosticConstants.redactedValue);
      expect(user['otp'], DiagnosticConstants.redactedValue);
      expect(user['kyc'], DiagnosticConstants.redactedValue);

      final profile = user['profile'] as Map<String, dynamic>;
      expect(profile['aadhaar_number'], DiagnosticConstants.redactedValue);
      expect(profile['customer_pan'], DiagnosticConstants.redactedValue);

      final items = redacted['items'] as List<dynamic>;
      expect(
        (items.first as Map)['accessToken'],
        DiagnosticConstants.redactedValue,
      );
      expect((items.first as Map)['status'], 'ok');
    });

    test('redacts sensitive HTTP headers', () {
      final headers = redactor.redactHeaders({
        'Authorization': 'Bearer eyJhbGciOiJIUzI1NiJ9.abcdef12.sig12345',
        'Cookie': 'session=xyz',
        'X-Custom-Secret': 'top-secret',
        'Content-Type': 'application/json',
      });

      expect(headers['Authorization'], DiagnosticConstants.redactedValue);
      expect(headers['Cookie'], DiagnosticConstants.redactedValue);
      expect(headers['X-Custom-Secret'], DiagnosticConstants.redactedValue);
      expect(headers['Content-Type'], 'application/json');
    });

    test(
      'redacts inline JWT, Bearer, and Aadhaar from strings and stack traces',
      () {
        const raw =
            'Failed with Bearer abcdef.12345 and jwt eyJhbGciOiJIUzI1NiJ9.payload123.signature12 and 1234-5678-9012';
        final sanitized = redactor.redactText(raw);
        expect(sanitized.contains('abcdef.12345'), isFalse);
        expect(sanitized.contains('payload123'), isFalse);
        expect(sanitized.contains('1234-5678-9012'), isFalse);
        expect(sanitized.contains(DiagnosticConstants.redactedValue), isTrue);

        final stack = StackTrace.fromString(
          'Line 1 Bearer secretToken123\n' * 50,
        );
        final truncated = redactor.sanitizeStackTrace(stack, maxLength: 64);
        expect(truncated, isNotNull);
        expect(truncated!.contains('secretToken123'), isFalse);
        expect(truncated.endsWith('...[TRUNCATED]'), isTrue);
      },
    );

    test('handles binary payloads safely without crashing', () {
      final binary = Uint8List.fromList([1, 2, 3, 4]);
      final result = redactor.redactAndSerializePayload(binary, maxBytes: 1024);
      expect(result, '[BINARY_PAYLOAD:4_BYTES]');
    });

    test('sanitizes URL query parameters and fragments', () {
      final cleaned = NetworkUtils.sanitizeUrl(
        'https://user:pass@api.example.com/v1/verify?otp=9999&step=1#frag',
        redactAllQueryValues: true,
      );
      expect(cleaned.contains('user:pass'), isFalse);
      expect(cleaned.contains('9999'), isFalse);
      expect(cleaned.contains('#frag'), isFalse);
      expect(cleaned, contains('otp=%5BREDACTED%5D'));
    });
  });

  group('SecureStorageManager', () {
    test('persists stable installation ID and 256-bit DB key', () async {
      final manager = SecureStorageManager(store: _InMemoryKeyValueStore());
      final id1 = await manager.getOrCreateInstallationId();
      final id2 = await manager.getOrCreateInstallationId();
      expect(id1, equals(id2));
      expect(id1.isNotEmpty, isTrue);

      final key1 = await manager.getOrCreateDatabaseKey();
      final key2 = await manager.getOrCreateDatabaseKey();
      expect(key1, equals(key2));
      expect(key1.length, 64);
    });
  });
}
