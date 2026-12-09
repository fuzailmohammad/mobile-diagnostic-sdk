# Contributing to Mobile Diagnostic SDK

Thank you for contributing to `mobile_diagnostic_sdk`.

## Development Setup

1. Ensure Flutter `>=3.38.1` and Dart `>=3.10.0` are installed.
2. Fetch dependencies:
   ```bash
   flutter pub get
   cd example && flutter pub get
   ```
3. Regenerate Drift database code after modifying any table under `lib/src/database/tables/`:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

## Quality Checks Before Opening a Pull Request

Run all checks from the repository root:

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
cd example && flutter analyze && flutter test
dart pub publish --dry-run
```

## Engineering Guidelines

- Preserve privacy-first defaults: never capture request/response bodies, authorization headers, cookies, OTPs, passwords, or hardware identifiers by default.
- Never silently swallow unuploaded incidents during retention cleanup.
- Ensure all public APIs have complete Dartdoc comments.
- Document OS-version and platform limitations accurately; never claim unsupported OS detection capabilities.
