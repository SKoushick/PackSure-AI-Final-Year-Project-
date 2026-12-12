# PackSure AI — Phase 6D-4 Android Device Testing Guide

**Status:** Physical Android testing is **pending** (no USB device was connected during Phases 4C–6D-4; `adb devices` returned empty).

---

## 1. Prerequisites & USB Debugging Setup
1. On the Android smartphone, open **Settings → About phone** and tap **Build number** 7 times to enable Developer Options.
2. Open **Settings → System → Developer options** and enable **USB debugging**.
3. Connect the smartphone to the Windows PC via USB and accept the **"Allow USB debugging"** prompt.

## 2. ADB Verification & APK Installation
Run in PowerShell from `c:\Users\DELL\Desktop\FINAL YEAR PROJECT APP\mobile`:

```powershell
$env:FLUTTER_ROOT='F:\Dev\flutter'
$env:JAVA_HOME='F:\Dev\Java\jdk-17'
$env:ANDROID_HOME='F:\Dev\Android\Sdk'
$env:Path="$env:FLUTTER_ROOT\bin;$env:JAVA_HOME\bin;$env:ANDROID_HOME\platform-tools;$env:Path"
adb devices
flutter install --debug
```

## 3. On-Device Verification Checklist
1. **Launch & Role Selection:** Verify Splash → Role Select (`LOCAL_DEMO` notice visible) → switch between Inspector, Customer, and Seller.
2. **Camera Permission & Capture:** Start a new inspection, grant `CAMERA` permission when prompted, capture `FRONT`, `BACK`, and `SIDE` photos of a real packaged product, and verify IQA feedback (`Good quality` vs `Retake recommended`).
3. **Native OCR (EN/HI) & Tamil Fallback:** Run ML Kit OCR on English and Hindi labels; verify Tamil script displays the unsupported-script banner and preserves manual transcription.
4. **Legal Validation & Finalization:** Review rule-by-rule results, enter weight verification if applicable, finalize inspection, and generate the binary PDF.
5. **PDF Open/Share & Restart Recovery:** Open/share the generated PDF using an Android PDF viewer; force-close the app, reopen it, and verify the inspection, images, snapshot, and PDF remain accessible in Case History.
6. **Legal Rule Viewer & Historical Replay:** Open Tab 1 → Legal Rule Version Viewer (verify filters and date picker); open Tab 3 → Case History → tap an inspection → run Historical Replay with an explicit reason and generate a `REPLAY` PDF.
7. **Localization:** In Customer mode, switch between **English**, **हिन्दी**, and **தமிழ்** and confirm clean text rendering without overflow.
8. **Log Collection (if needed):** `adb logcat -d -s flutter > device_log.txt`.
