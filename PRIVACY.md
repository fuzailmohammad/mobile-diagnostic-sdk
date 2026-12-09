# Privacy Policy & Host App Disclosure Guide

`mobile_diagnostic_sdk` is designed as a **privacy-first** diagnostic SDK. It sends diagnostic bundles **only** to the backend endpoint configured by the host application and includes **zero** hidden third-party telemetry.

## What Is Never Collected by Default

- Raw screenshot images or screen recording video/audio streams
- Passwords, OTPs, PINs, CVVs, authorization headers, cookies, or tokens
- Aadhaar numbers, PANs, bank account numbers, or payment card details
- User-entered form field values or widget text
- Request or response bodies (`captureRequestBodies: false`, `captureResponseBodies: false`)
- HTTP headers (`captureHeaders: false`)
- User-assigned device name (`collectDeviceName: false`)
- Hardware identifiers (IMEI, device serial numbers, MAC addresses, advertising IDs)
- Wi-Fi SSIDs/BSSIDs, IP addresses, precise GPS location, contacts, or installed app lists

## Consent & Data Deletion Controls

- **Consent Gate:** Set `hasUserConsent: false` in `DiagnosticConfig` (or call `MobileDiagnosticSdk.instance.setUserConsent(false)`) to halt diagnostic collection until the user opts in. Remote configuration can never override `hasUserConsent: false` back to `true`.
- **Right to Erasure:** Call `await MobileDiagnosticSdk.instance.deleteAllDiagnosticData()` to purge all local sessions, events, logs, incidents, and ZIP bundles.
- **Configurable Retention:** Control local storage limits (`maxStorageMb`, default 50 MB) and age pruning (`retentionDays`, default 7 days).

---

## App Store / Play Store Privacy Disclosure Template

Host applications integrating `mobile_diagnostic_sdk` may adapt the following disclosure for their Privacy Policy and store Data Safety / App Privacy forms:

> **Diagnostic & Troubleshooting Data**
> When you opt in to diagnostics (or trigger a support incident), our application collects technical troubleshooting metadata to diagnose app errors, network failures, and screen-capture events. This metadata may include device model, OS version, app version, network connectivity status (Wi-Fi/cellular availability without network names or IP addresses), sanitized API request timing and status codes, screen route names, and crash/error stack traces. We do not capture your screenshots, screen recordings, passwords, OTPs, payment card details, or personal form entries. Diagnostic bundles are transmitted securely over HTTPS to our diagnostic servers solely for troubleshooting and reliability improvements. You may disable diagnostic collection or clear locally stored diagnostic logs at any time in the app settings.
