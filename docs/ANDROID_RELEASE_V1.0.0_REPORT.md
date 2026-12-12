# PackSure AI — Android Release `v1.0.0` Report

**Build Date:** 12 December 2026  
**Git Branch:** `feature/phase-6b-legal-rule-engine`  
**Git Commit SHA:** `8817a9a6ceb6ea24d5974d9a85cd385d0c1678d6` (`8817a9a`)  
**Flutter / Dart Versions:** Flutter `3.50.3` (stable) • Dart `3.14.3`  

---

## 1. Android Package & Build Details

| Property | Value |
|---|---|
| **Android Application ID** | `com.packsure.ai.packsure_ai` |
| **Version Name / Code** | `1.0.0` (`versionCode = 1`, `pubspec.yaml` `1.0.0+1`) |
| **SDK Configuration** | `minSdkVersion: 24`, `targetSdkVersion: 36`, `compileSdkVersion: 37` |
| **Build Type** | Release APK (`flutter build apk --release`, AOT/R8 compiled) |
| **APK Filename (Release Asset)** | `PackSure-AI-v1.0.0.apk` (copied from `mobile/build/app/outputs/flutter-apk/app-release.apk`) |
| **APK Size** | `101,442,473` bytes (`96.74 MB`) |
| **Signing Status** | **Debug-signed** (`CN=Android Debug`, APK Signature Scheme v2 verified via `apksigner`; no production release keystore configured) |

---

## 2. Pre-Build Tests & Analysis Results

- `flutter pub get`: Succeeded.
- `dart format --output=none --set-exit-if-changed lib test`: Passed (44 files, 0 changes).
- `flutter analyze`: Passed (**No issues found!**).
- `flutter test`: Passed (**53/53 tests passed**).
- `flutter build apk --release`: Succeeded (`320.5s`).
- `aapt2 dump badging` & `apksigner verify`: Verified valid Android package and v2 signature.

---

## 3. GitHub Release & Download URLs

- **GitHub Release URL:** https://github.com/SKoushick/PackSure-AI-Final-Year-Project-/releases/tag/v1.0.0
- **Direct APK Download URL:** https://github.com/SKoushick/PackSure-AI-Final-Year-Project-/releases/download/v1.0.0/PackSure-AI-v1.0.0.apk
- **Remote `main` Branch:** Preserved untouched at `2f85b4e`.

---

## 4. Installation Instructions (Android)

1. Open the GitHub Release URL on your Android smartphone (Android 7.0 / API 24 or higher).
2. Tap **`PackSure-AI-v1.0.0.apk`** to download (`96.74 MB`).
3. Open the downloaded APK and allow **Install from unknown sources** if prompted.
4. Launch **PackSure AI** and grant **Camera** permission when starting an inspection.

---

## 5. Known Limitations

- **Debug-Signed Release Build:** No production upload keystore is configured (`mobile/android/key.properties` absent); signed with Android Debug key for academic demonstration.
- **Tamil OCR:** Google ML Kit Text Recognition v2 does not support Tamil script; manual transcription fallback is used.
- **Barcode/GTIN Lookup:** External barcode/GTIN verification is demo/simulated where applicable.
- **Legal Coverage:** Limited to verified and approved rules in the current catalog; pending/conflicting Gazette amendments (`G.S.R. 881(E)`, `128(E)`, `312(E)`, `418(E)`, `826(E)`, `Rule 6(1)(da)`, `Rule 26(e)`) remain inactive.
- **Certification & Hardware Testing:** Academic decision-support prototype (not government-certified); physical Android device install and real-world SKU dataset evaluation remain pending (`adb devices` empty).
