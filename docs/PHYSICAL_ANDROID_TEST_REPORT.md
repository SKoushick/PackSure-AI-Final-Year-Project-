# PackSure AI — Physical Android Test Report (OnePlus 6)

**Date:** 13 December 2026  
**Target Device:** OnePlus 6 (`ONEPLUS_A6000`), ADB Serial: `b7bad999`  
**Application ID:** `com.packsure.ai.packsure_ai`  
**APK Path:** `F:\Dev\packsure_build\app\outputs\flutter-apk\app-debug.apk` (`221,150,737` bytes)

---

## 1. ADB Connection Diagnosis

- **Phase 1 (`00:18 IST`):** `adb devices -l` detected `b7bad999 device product:OnePlus6 model:ONEPLUS_A6000 device:OnePlus6 transport_id:1`.
- **Phase 11 (`adb install -r`):** `adb` failed with `adb.exe: device 'b7bad999' not found`.
- **ADB Restart Diagnosis (`adb kill-server && adb start-server && adb devices -l`):** `List of devices attached` remained empty, confirming the physical USB connection dropped between Phase 1 and Phase 11.

## 2. Physical Device Test Results (21 Steps)

Because `b7bad999` was disconnected during Phase 11, **all 21 physical-device steps** (launch, runtime camera permission, `FRONT`/`BACK`/`SIDE`/`EVIDENCE` capture, on-device IQA, native ML Kit OCR, manual correction, legal validation, weight entry, complaint update, app restart recovery, finalization, PDF generation, PDF open, and PDF share) are **`BLOCKED / NOT TESTED`**. No screenshots or device `logcat` outputs were fabricated.

## 3. Commands to Execute Once Reconnected

```powershell
$env:ANDROID_HOME='F:\Dev\Android\Sdk'
& "$env:ANDROID_HOME\platform-tools\adb.exe" devices -l
& "$env:ANDROID_HOME\platform-tools\adb.exe" -s b7bad999 install -r "F:\Dev\packsure_build\app\outputs\flutter-apk\app-debug.apk"
& "$env:ANDROID_HOME\platform-tools\adb.exe" -s b7bad999 shell monkey -p com.packsure.ai.packsure_ai -c android.intent.category.LAUNCHER 1
```
