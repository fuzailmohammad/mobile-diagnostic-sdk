## 1.0.0

* Initial production release of `mobile_diagnostic_sdk`:
  * Native Android screenshot detection (`Activity.ScreenCaptureCallback` on API 34+, best-effort `MediaStore` observer below API 34 when read media permission is already granted) and screen recording detection (`WindowManager.addScreenRecordingCallback` on API 35+).
  * Native iOS screenshot detection (`UIApplication.userDidTakeScreenshotNotification`) and screen capture state monitoring (`UIWindowScene.traitCollection.sceneCaptureState` on iOS 17+ and `UIScreen.capturedDidChangeNotification`).
  * Privacy-first `DiagnosticDioInterceptor` with metadata-only defaults, endpoint capture rules, header/query/JSON redaction, and safe binary/multipart handling.
  * Drift/SQLite isolated local database with 10+ normalized tables, foreign keys, indexes, retention cleanup, corruption recovery, health diagnostics, and optional SQLite3MultipleCiphers/SQLCipher encryption backed by Android Keystore / iOS Keychain.
  * Rolling pre/post-trigger event buffer, incident merging, interrupted recording recovery, SHA-256 verified ZIP bundle creation, and retry-aware HTTPS multipart upload queue.
  * Remote configuration validation, caching, and privacy-boundary enforcement.
  * Navigation observer (`Navigator` & `GoRouter` compatible), application lifecycle observer, WebView diagnostic reporter, and chained `FlutterError`/`PlatformDispatcher` error tracking.
  * Complete interactive example dashboard application, unit/widget/integration tests, and documentation.
