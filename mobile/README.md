# PackSure AI — Flutter Android Mobile Application

Offline-first Android application for packaged commodity inspection under the **Legal Metrology (Packaged Commodities) Rules, 2011** (SIH26034).

## Verified Build Toolchain

- **Flutter:** `3.50.3` (stable)
- **Dart:** `3.14.3`
- **Java JDK:** `17`
- **Android `compileSdk`:** `37` (`minSdk` / `targetSdk` inherited from Flutter Android toolchain)
- **Target ABIs:** Standard Flutter Android ABIs (`arm64-v8a`, `armeabi-v7a`, `x86_64`)

## Quick Start

```bash
cd mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

## Build & Install APK

```bash
# Debug APK (for local USB debugging)
flutter build apk --debug

# Release APK (uses debug signing fallback unless android/key.properties is configured)
flutter build apk --release

# Install onto a connected Android device
adb devices
flutter install --debug
```

> **Note on Release Signing:** `mobile/android/app/build.gradle.kts` does not bundle private production keystores. Configure your own keystore locally if distributing on Play Store, and never commit `key.properties`, `.jks`, or `.keystore` files.

## Local Database & Storage

- **SQLite + Drift ORM:** `schemaVersion = 6`, 23 normalized tables, `PRAGMA foreign_keys = ON`, forward-only migrations (`v1..v5 -> v6`).
- **App-Private Media & Reports:** Captured package images (`packsure_media/<inspectionId>/`) and generated binary PDFs (`packsure_reports/<inspectionId>/`) are stored in the app's private files directory (`getApplicationDocumentsDirectory()`), with metadata and `SHA-256` hashes stored in SQLite.
- **PDF Open/Share:** Uses Android `FileProvider` (`${applicationId}.fileprovider`) via `MainActivity.kt` (`packsure.ai/pdf_intent` MethodChannel).

## On-Device OCR Support

- **English / Latin:** `google_mlkit_text_recognition` v2 (`TextRecognitionScript.latin`)
- **Hindi / Devanagari:** `com.google.mlkit:text-recognition-devanagari:16.0.1` (`TextRecognitionScript.devanagiri`)
- **Tamil:** Explicitly marked **unsupported** by Google ML Kit Text Recognition v2 (`MLKIT_V2_UNSUPPORTED_TAMIL`); the app preserves the image and provides manual transcription without inventing declarations.

## Troubleshooting

- **`flutter.sdk not set in local.properties`:** Run `flutter pub get` inside `mobile/` so Flutter regenerates `android/local.properties` for your machine.
- **Drift generated files (`*.g.dart`) out of date:** Run `dart run build_runner build --delete-conflicting-outputs`.
- **Camera permission denied on Android:** Enable Camera permission in Android App Settings or re-prompt via the in-app permission screen (`PackageCameraScreen`).
- **No PDF viewer installed:** `MainActivity.kt` returns `NO_PDF_VIEWER`; install a PDF viewer or use **Share PDF** to send via Android's share sheet.
