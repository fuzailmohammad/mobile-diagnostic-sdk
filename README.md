# Mobile Diagnostic SDK (`mobile_diagnostic_sdk`)

[![pub package](https://img.shields.io/pub/v/mobile_diagnostic_sdk.svg)](https://pub.dev/packages/mobile_diagnostic_sdk)

A production-ready, privacy-first Flutter plugin SDK for automatic screenshot and screen recording detection, device and network diagnostics, Dio API monitoring, navigation & lifecycle tracking, error capture, isolated SQLite persistence (via Drift), compressed incident ZIP bundling, and automatic retry-aware backend uploads.

Designed to work independently of any state management framework (GetX, BLoC, Provider, Riverpod, or vanilla `StatefulWidget`) without interfering with the host application's existing business logic.

---

## Features

- **Native Screenshot Detection:**
  - **Android 14 (API 34+):** Official `Activity.ScreenCaptureCallback` registered only while the host `Activity` is active.
  - **Android < 14:** Optional best-effort `MediaStore` `ContentObserver` activated *only* when the host app already holds media read permission (never prompts for unnecessary storage permissions).
  - **iOS 15+:** `UIApplication.userDidTakeScreenshotNotification` (post-capture notification).
- **Native Screen Recording Detection:**
  - **Android 15 (API 35+):** Official `WindowManager.addScreenRecordingCallback` using `DETECT_SCREEN_RECORDING`.
  - **iOS 17+ / iOS 15–16:** `UIWindowScene.traitCollection.sceneCaptureState` across all connected scenes and `UIScreen.capturedDidChangeNotification` / `UIScreen.isCaptured`.
- **Device & App Telemetry:** Privacy-safe hardware/OS metrics, screen dimensions, battery, storage/memory availability, and a cryptographically random app-scoped installation ID stored in Android Keystore / iOS Keychain (no IMEI, serials, or ad IDs).
- **Network Monitoring:** Tracks Wi-Fi, mobile data, ethernet, VPN, and offline transitions using `connectivity_plus` plus active internet reachability probing (without collecting SSIDs, BSSIDs, MACs, IPs, or location).
- **Dio API Monitoring (`DiagnosticDioInterceptor`):** Metadata-only by default; recursive JSON field redaction, header redaction, query parameter redaction, endpoint-specific capture rules, binary/multipart safety, and automatic exclusion of SDK upload traffic.
- **Navigation, Lifecycle, Error & WebView Diagnostics:**
  - `DiagnosticNavigatorObserver` for standard `Navigator` and `GoRouter`.
  - `WidgetsBindingObserver` lifecycle tracking (`APP_STARTED`, `APP_RESUMED`, `APP_PAUSED`, `APP_INACTIVE`, `APP_DETACHED`).
  - Chained `FlutterError.onError` and `PlatformDispatcher.instance.onError` handlers that preserve and restore host app handlers.
  - Optional `WebViewDiagnosticReporter` for `webview_flutter` and `flutter_inappwebview` with automatic URL query/fragment sanitization.
- **Isolated Local SQLite Database (Drift):** 11 normalized tables with foreign keys, indexes, transactions, duplicate-ID prevention, retention cleanup that preserves unuploaded incidents, health checks, and optional `SQLite3MultipleCiphers` encryption.
- **Rolling Event Buffer & ZIP Incident Bundles:** 300s pre-trigger history + 60s post-trigger window, configurable incident merging, interrupted recording recovery, SHA-256 checksum verification, and compressed ZIP archives containing **no raw screenshots or video**.
- **Automatic Upload Engine & Remote Config:** HTTPS-only multipart uploads, bearer token provider, idempotency keys, Wi-Fi-only option, exponential backoff with jitter, custom upload handler support, and validated/cached remote configuration.

---

## Supported Platforms & Requirements

| Platform | Minimum Version | Official Capture Detection Support |
| --- | --- | --- |
| **Flutter** | `>= 3.38.1` | — |
| **Dart** | `>= 3.10.0 < 4.0.0` | — |
| **Android** | `minSdk 24` (`compileSdk 35+` recommended) | Screenshots: API 34+ (`ScreenCaptureCallback`)<br>Recording: API 35+ (`WindowManager.addScreenRecordingCallback`) |
| **iOS** | `iOS 15.0` | Screenshots: iOS 15+ (post-capture)<br>Recording/Capture: iOS 15+ (`UIScreen.isCaptured`), iOS 17+ (`sceneCaptureState`) |

---

## Installation

Add `mobile_diagnostic_sdk` to your `pubspec.yaml`:

```yaml
dependencies:
  mobile_diagnostic_sdk: ^1.0.0
```

Run:

```bash
flutter pub get
```

---

## Platform Configuration

### Android

The plugin manifest automatically declares the two install-time normal permissions required by Android 14 and Android 15:

```xml
<uses-permission android:name="android.permission.DETECT_SCREEN_CAPTURE" />
<uses-permission android:name="android.permission.DETECT_SCREEN_RECORDING" />
```

Ensure your app's `android/app/build.gradle.kts` (or `build.gradle`) uses:

- `minSdk = 24` (or higher)
- `compileSdk = 35` or `36` (so API 34/35 platform APIs are compiled cleanly)

### iOS

1. Set the minimum deployment target in `ios/Podfile`:
   ```ruby
   platform :ios, '15.0'
   ```
2. The plugin bundles `PrivacyInfo.xcprivacy` for both CocoaPods and Swift Package Manager (`Package.swift`).

---

## Quick Start & Initialization

Initialize the SDK once at startup (safe to call idempotently):

```dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final diagnostics = MobileDiagnosticSdk.instance;

  await diagnostics.initialize(
    DiagnosticConfig(
      applicationId: 'my_fintech_app',
      uploadEndpoint: 'https://api.example.com/v1/diagnostics/incidents',
      authTokenProvider: () async => await MyAuthService.getAccessToken(),
      automaticUpload: true,
      enableScreenshotDetection: true,
      enableScreenRecordingDetection: true,
      enableApiMonitoring: true,
      enableNetworkMonitoring: true,
      enableNavigationTracking: true,
      enableErrorTracking: true,
    ),
  );

  await diagnostics.setUserId('authenticated_user_id');

  runApp(MyApp(diagnostics: diagnostics));
}
```

### Listening to Diagnostic Streams

```dart
diagnostics.onScreenshotDetected.listen((event) {
  debugPrint('Screenshot detected: ${event.eventId} on route ${event.route}');
});

diagnostics.onRecordingChanged.listen((recording) {
  debugPrint('Recording ${recording.eventType.name}: ${recording.recordingSessionId}');
});

diagnostics.onUploadStatusChanged.listen((result) {
  debugPrint('Upload ${result.incidentId}: ${result.status.name}');
});
```

---

## Dio Integration

Attach the interceptor to any existing `Dio` instance without modifying its interceptors, retries, or response values:

```dart
final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
MobileDiagnosticSdk.instance.attachDio(dio);
```

### Endpoint-Specific Capture Rules

By default, **request bodies, response bodies, HTTP headers, and query parameter values are NOT captured**. If you opt in for specific safe endpoints:

```dart
DiagnosticConfig(
  applicationId: 'my_app',
  captureHeaders: false,
  captureRequestBodies: false,
  captureResponseBodies: false,
  sensitiveFieldNames: {'aadhaar_no', 'pan_no', 'mpin'},
  endpointCaptureRules: {
    '/v1/auth/otp': const EndpointCaptureRule(enabled: false),
    '/v1/catalog': const EndpointCaptureRule(
      captureResponseBody: true,
      maxPayloadBytes: 8192,
    ),
  },
);
```

---

## Navigation Integration

### Standard Flutter `Navigator`

```dart
MaterialApp(
  navigatorObservers: [
    MobileDiagnosticSdk.instance.addNavigatorObserver(),
  ],
  // ...
)
```

### `GoRouter` Integration (No GoRouter Dependency Required)

Pass `addNavigatorObserver()` into `GoRouter(observers: [...])` and/or individual `ShellRoute`s:

```dart
final router = GoRouter(
  observers: [
    MobileDiagnosticSdk.instance.addNavigatorObserver(),
  ],
  routes: [
    GoRoute(
      path: '/loan-details',
      name: 'loan_details',
      builder: (context, state) => const LoanDetailsPage(),
    ),
  ],
);
```

---

## WebView Diagnostics Integration

The SDK does **not** force any WebView dependency into your app. Report sanitized events using `reportWebViewEvent` (or `webViewReporter`):

### `webview_flutter` Example

```dart
final controller = WebViewController()
  ..setNavigationDelegate(
    NavigationDelegate(
      onPageStarted: (url) => MobileDiagnosticSdk.instance.reportWebViewEvent(
        type: WebViewDiagnosticEventType.navigationStarted,
        webViewId: 'kyc_webview',
        url: url,
      ),
      onPageFinished: (url) => MobileDiagnosticSdk.instance.reportWebViewEvent(
        type: WebViewDiagnosticEventType.navigationCompleted,
        webViewId: 'kyc_webview',
        url: url,
      ),
      onWebResourceError: (err) => MobileDiagnosticSdk.instance.reportWebViewEvent(
        type: WebViewDiagnosticEventType.httpError,
        webViewId: 'kyc_webview',
        url: err.url,
        statusCode: err.errorCode,
        errorMessage: err.description,
      ),
    ),
  );
```

### `flutter_inappwebview` Example

```dart
InAppWebView(
  onWebViewCreated: (controller) => MobileDiagnosticSdk.instance.reportWebViewEvent(
    type: WebViewDiagnosticEventType.opened,
    webViewId: 'payment_webview',
  ),
  onLoadStart: (controller, url) => MobileDiagnosticSdk.instance.reportWebViewEvent(
    type: WebViewDiagnosticEventType.navigationStarted,
    webViewId: 'payment_webview',
    url: url?.toString(),
  ),
  onReceivedHttpError: (controller, request, response) =>
      MobileDiagnosticSdk.instance.reportWebViewEvent(
        type: WebViewDiagnosticEventType.httpError,
        webViewId: 'payment_webview',
        url: request.url.toString(),
        statusCode: response.statusCode,
      ),
  onConsoleMessage: (controller, msg) {
    if (msg.messageLevel == ConsoleMessageLevel.ERROR) {
      MobileDiagnosticSdk.instance.reportWebViewEvent(
        type: WebViewDiagnosticEventType.jsError,
        webViewId: 'payment_webview',
        errorMessage: msg.message,
      );
    }
  },
)
```

---

## Custom Events, Manual Errors & Incident Inspection

```dart
// Custom business event
diagnostics.reportEvent(
  eventName: 'CUSTOM_BUSINESS_EVENT',
  data: {'screen': 'LoanDetails'},
);

// Manual error report
diagnostics.reportError(
  error: exception,
  stackTrace: stackTrace,
  source: 'loan_journey',
);

// Query incidents & logs
final incidents = await diagnostics.getIncidents();
if (incidents.isNotEmpty) {
  final details = await diagnostics.getIncidentLogs(incidents.first.incidentId);
  await diagnostics.uploadIncident(incidents.first.incidentId);
}

// Graceful shutdown
await diagnostics.shutdown();
```

---

## Incident Bundle Format

Each finalized incident creates a SHA-256 verified ZIP archive:

```text
<incident_id>/
  manifest.json
  device_info.json
  app_info.json
  network_history.json
  api_history.json
  navigation_history.json
  error_history.json
  recording_events.json
  event_timeline.json
  metadata.json
```

Raw screenshots and screen recordings are **never** captured or included.

---

## Backend Integration Contract

When `automaticUpload` or `uploadIncident(incidentId)` runs, the SDK performs an HTTPS `POST` request using `multipart/form-data`.

### Request Headers

```http
POST /v1/diagnostics/incidents HTTP/1.1
Host: api.example.com
Authorization: Bearer <token-from-authTokenProvider>
Idempotency-Key: <incident_id>
X-Diagnostic-Incident-Id: <incident_id>
X-Diagnostic-App-Id: <application_id>
X-Diagnostic-Schema-Version: 1.0.0
X-Diagnostic-Checksum-SHA256: <hex-sha256>
Content-Type: multipart/form-data; boundary=...
```

### Multipart Form Fields

| Field | Type | Description |
| --- | --- | --- |
| `incident_id` | String | Unique incident identifier |
| `session_id` | String | Active session identifier |
| `application_id` | String | Configured application ID |
| `trigger_type` | String | `screenshot`, `screenRecording`, `manual`, or `error` |
| `trigger_timestamp` | String | UTC ISO-8601 timestamp |
| `schema_version` | String | Bundle schema version (`1.0.0`) |
| `checksum_sha256` | String | SHA-256 digest of the ZIP bytes |
| `bundle` | File | Compressed `<incident_id>.zip` archive |

### Expected Response (`200 OK` or `201 Created` / `202 Accepted`)

```json
{
  "acknowledged": true,
  "reference_id": "srv_inc_987654321"
}
```

- `2xx` marks the incident `uploaded` and records `remoteReferenceId`.
- `408`, `425`, `429`, `5xx`, timeouts, and socket errors trigger exponential backoff with jitter (up to `maxUploadRetries`, default `5`).
- `400`, `401`, `403`, `404`, `413`, `422` are marked `failed` without infinite retries; local data is preserved so a manual retry can succeed after auth refresh.

### Custom Upload Handler

If your app uploads via Firebase Storage, S3 presigned URLs, or a custom gRPC/GraphQL client, supply `customUploadHandler` in `DiagnosticConfig`:

```dart
customUploadHandler: (incident, bundleFile) async {
  final ref = await myCloudUploader.uploadZip(incident.incidentId, bundleFile);
  return UploadResult(
    incidentId: incident.incidentId,
    status: IncidentUploadStatus.uploaded,
    timestamp: DateTime.now().toUtc(),
    remoteReferenceId: ref,
  );
}
```

---

## Remote Configuration

Provide `remoteConfigUrl` or `remoteConfigFetcher` returning JSON matching:

```json
{
  "diagnostics_enabled": true,
  "capture": {
    "screenshots": true,
    "recordings": true,
    "api_logs": true,
    "navigation": true,
    "network": true,
    "errors": true
  },
  "incident": {
    "pre_event_seconds": 300,
    "post_event_seconds": 60,
    "merge_window_seconds": 30
  },
  "upload": {
    "mode": "automatic",
    "wifi_only": false,
    "max_retries": 5
  },
  "storage": {
    "max_storage_mb": 50,
    "retention_days": 7
  },
  "privacy": {
    "capture_request_bodies": false,
    "capture_response_bodies": false,
    "capture_headers": false
  }
}
```

- Every remote config is validated via `DiagnosticConfigValidator` before being applied and cached in secure storage.
- If retrieval fails, the SDK uses the last cached valid config or local defaults.
- Remote configuration **cannot** elevate privacy permissions (e.g., cannot turn on body capture when local config sets `false`) and **cannot** override `hasUserConsent: false`.

---

## Database Encryption Setup (Optional)

By default, the SDK stores data in an isolated SQLite database (`mobile_diagnostic_sdk.sqlite`) inside `getApplicationSupportDirectory()`. To enable SQLite encryption using `SQLite3MultipleCiphers` (`sqlite3mc`) or `SQLCipher`:

1. Add the `sqlite3` hook user-define to your **host application's** `pubspec.yaml` (see [sqlite3 hook documentation](https://github.com/simolus3/sqlite3.dart/blob/main/sqlite3/doc/hook.md)):
   ```yaml
   hooks:
     user_defines:
       sqlite3:
         source: sqlite3mc # or sqlcipher
   ```
   > **Important:** `hooks.user_defines` must be declared in your **root application's** `pubspec.yaml` (library packages cannot override native asset user-defines for consumers). After adding it, run `flutter clean && flutter pub get` so the native asset hook downloads/bundles `sqlite3mc`.
2. Set `enableDatabaseEncryption: true` in `DiagnosticConfig`:
   ```dart
   DiagnosticConfig(
     applicationId: 'my_app',
     enableDatabaseEncryption: true,
     // Keep false (default) to fail securely if sqlite3mc/sqlcipher is missing:
     allowUnencryptedDatabaseFallback: false,
   );
   ```
3. Verify live status via `await MobileDiagnosticSdk.instance.getDatabaseHealth()`:
   - `isEncrypted` will be `true`.
   - `cipherVersion` reports the active cipher engine (`SQLite3 Multiple Ciphers ...` via `SELECT sqlite3mc_version()` / `PRAGMA cipher` for `sqlite3mc`, or `PRAGMA cipher_version` for `sqlcipher`).
   - Note that `sqlite3mc` uses its default `chacha20` cipher where `PRAGMA cipher_version` is empty by design and `SELECT sqlite3mc_version()` / `PRAGMA cipher` identifies the active engine; `DiagnosticDatabase` checks all three before applying `PRAGMA key`.
   - When `enableDatabaseEncryption: true` and no cipher binary is present, `DiagnosticDatabase.open` throws `DiagnosticDatabaseEncryptionException` by default without wiping any existing database.

---

## Privacy & Security

See [PRIVACY.md](PRIVACY.md) and [SECURITY.md](SECURITY.md) for full details and a ready-to-use App Store / Play Store privacy disclosure template.

---

## Known Limitations

1. **Android < 14 (API < 34) Screenshot Detection:** Android introduced the official `Activity.ScreenCaptureCallback` in API 34. On older Android versions, reliable OS-wide screenshot detection is unavailable without storage permissions; the SDK only registers a best-effort `MediaStore` observer if the host app *already* holds `READ_MEDIA_IMAGES` / `READ_EXTERNAL_STORAGE` and never prompts for storage permissions.
2. **Android < 15 (API < 35) Screen Recording Detection:** Official app-visible recording state callbacks (`WindowManager.addScreenRecordingCallback`) require Android 15 (API 35+). Below API 35, screen recording state detection is unavailable (`unavailable_below_api35`).
3. **iOS Screenshot Timing:** `UIApplication.userDidTakeScreenshotNotification` fires *after* the screenshot is captured and cannot block or prevent screenshots.
4. **iOS Screen Capture Ambiguity:** `UIScreen.isCaptured` and `UIWindowScene.traitCollection.sceneCaptureState` signal screen recording, AirPlay, and external mirroring collectively; iOS does not identify which third-party app is recording.
5. **Native C/C++ / Kotlin / Swift Signal Crashes:** `ErrorCollector` captures Flutter framework errors and unhandled Dart exceptions (`FlutterError.onError` / `PlatformDispatcher.instance.onError`). It does not install a native POSIX signal / Mach exception crash reporter.
6. **Background Upload Execution:** Uploads execute reliably while the app is active or transitioning with OS-granted time; guaranteed immediate execution after OS process termination is not promised without platform background task scheduling.

---

## Troubleshooting & FAQ

**Q: Why is `isEncrypted` `false` in `DatabaseHealthReport`?**  
A: Ordinary SQLite is not encrypted unless `enableDatabaseEncryption: true` is set *and* your host app configures `hooks.user_defines.sqlite3.source: sqlite3mc` in `pubspec.yaml`.

**Q: Why didn't `DiagnosticDioInterceptor` log my request bodies?**  
A: Body and header capture are disabled by default for privacy. Enable `captureRequestBodies`, `captureResponseBodies`, or `EndpointCaptureRule` explicitly for non-sensitive endpoints.

**Q: Does disabling diagnostics discard queued offline incidents?**  
A: No. `setDiagnosticsEnabled(false)` stops new event collection while preserving and draining previously queued upload records.

**Q: Can I inspect SDK internal diagnostics if an upload or DB check fails?**  
A: Yes. Read `MobileDiagnosticSdk.instance.internalLogs` or enable `enableConsoleLogs: true` in development builds.
