import 'dart:math';
import 'dart:typed_data';

import 'package:uuid/uuid.dart';

/// Generates cryptographically random identifiers for diagnostic entities.
class DiagnosticIdGenerator {
  /// Creates a [DiagnosticIdGenerator].
  DiagnosticIdGenerator({Random? random}) : _random = random ?? Random.secure();

  static const Uuid _uuid = Uuid();
  final Random _random;

  /// Generates a UUID v4 string.
  String generateUuid() => _uuid.v4();

  /// Generates a prefixed identifier (e.g., `inc_<uuid>`).
  String generatePrefixedId(String prefix) {
    final cleanPrefix = prefix.trim().toLowerCase();
    final raw = generateUuid().replaceAll('-', '');
    return '${cleanPrefix}_$raw';
  }

  /// Generates a unique event identifier.
  String generateEventId() => generatePrefixedId('evt');

  /// Generates a unique incident identifier.
  String generateIncidentId() => generatePrefixedId('inc');

  /// Generates a unique session identifier.
  String generateSessionId() => generatePrefixedId('ses');

  /// Generates a unique HTTP request correlation identifier.
  String generateRequestId() => generatePrefixedId('req');

  /// Generates a unique upload queue job identifier.
  String generateUploadId() => generatePrefixedId('upl');

  /// Generates a cryptographically secure random 256-bit hex string for
  /// app-scoped installation IDs or encryption keys.
  String generateSecureHexKey({int byteLength = 32}) {
    final bytes = Uint8List(byteLength);
    for (var i = 0; i < byteLength; i++) {
      bytes[i] = _random.nextInt(256);
    }
    final buffer = StringBuffer();
    for (final b in bytes) {
      buffer.write(b.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }
}
