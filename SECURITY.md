# Security Policy

## Supported Versions

Security updates are provided for the latest `1.x` release of `mobile_diagnostic_sdk`.

## Reporting a Vulnerability

Please report suspected security vulnerabilities privately to `security@mobilediagnostic.dev` rather than opening a public GitHub issue. Include:

- Affected SDK version and platform (Android / iOS)
- Steps to reproduce or minimal test case
- Potential impact on host application data or privacy

## Security Design Principles

- **Redaction before persistence:** Sensitive JSON keys, HTTP headers, query parameters, inline Bearer/JWT tokens, card numbers, and Aadhaar patterns are redacted before SQLite insertion.
- **No raw media capture:** The SDK never captures, reads, or uploads actual screenshot pixels or screen recording video files.
- **HTTPS-only transport:** Plain HTTP endpoints are rejected during config validation (with an explicit opt-in flag strictly for `localhost` / `127.0.0.1` development testing).
- **Hardware-backed key storage:** Installation IDs and optional SQLite encryption keys are stored using Android Keystore and iOS Keychain via `flutter_secure_storage`.
- **Optional encrypted SQLite:** When `enableDatabaseEncryption: true` is configured alongside `sqlite3mc`, cipher availability is verified via `PRAGMA cipher_version` so ordinary unencrypted SQLite is never misrepresented as encrypted.
