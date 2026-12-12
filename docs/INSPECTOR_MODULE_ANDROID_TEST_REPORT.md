# PackSure AI — Inspector Module Android Device Test Report

**Date:** 12 December 2026  
**APK Built:** `mobile/build/app/outputs/flutter-apk/app-debug.apk` (junctioned to `F:\Dev\packsure_build` due to `C:` disk space)

---

## 1. Device Availability Status

- At the start of Phase 1, `adb devices -l` detected `b7bad999` (`OnePlus6` / `ONEPLUS_A6000`).
- During Phase 10 installation (`adb -s b7bad999 install -r app-debug.apk`), `adb` returned **`device 'b7bad999' not found`** (the phone was disconnected/unplugged before installation).
- Consequently, all 22 physical-device interactive checks (camera sensor capture, native ML Kit Latin/Devanagari OCR, Android PDF `FileProvider` open/share intents, runtime `logcat`, and device restart recovery) are honestly reported as **`NOT TESTED`**.

---

## 2. Exact Commands to Execute Physical Device Tests Once Reconnected

```powershell
$env:FLUTTER_ROOT='F:\Dev\flutter'
$env:ANDROID_HOME='F:\Dev\Android\Sdk'
$env:Path="$env:FLUTTER_ROOT\bin;$env:ANDROID_HOME\platform-tools;$env:Path"
adb devices -l
adb -s <DEVICE_ID> install -r "c:\Users\DELL\Desktop\FINAL YEAR PROJECT APP\mobile\build\app\outputs\flutter-apk\app-debug.apk"
adb -s <DEVICE_ID> logcat -c
adb -s <DEVICE_ID> shell am start -n com.packsure.ai.packsure_ai/.MainActivity
adb -s <DEVICE_ID> logcat -s flutter AndroidRuntime
```
