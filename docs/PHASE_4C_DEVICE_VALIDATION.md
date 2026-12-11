# PackSure AI (SIH26034) — Phase 4C Device Validation & Stabilization Report

**Date:** 11 December 2026  
**Scope:** Stabilization of 23-table Drift SQLite schema, UI loading/error/empty states, file-storage validation, and physical Android device readiness check.

---

## 1. Automated Test & Build Results (Verified After Final Edit)

| Check | Command | Result | Details |
|---|---|---|---|
| **Drift Codegen** | `dart run build_runner build --delete-conflicting-outputs` | **PASS (0 warnings)** | Added `@ReferenceName('customerComplaints')` & `@ReferenceName('assignedComplaints')` on `Complaints` FKs in `tables.dart`, eliminating the `complaintsRefs` warning. |
| **Static Analysis** | `flutter analyze` | **PASS** | `No issues found!` (`15.3s`) |
| **Automated Tests** | `flutter test` | **PASS (`6/6`)** | 1. 23-table SQLite schema + FK + unique constraints<br>2. Clean `v1 -> v2` migration preserving existing rows<br>3. Inspector 7-step repository persistence across DB restart + SHA-256 snapshot + local report file<br>4. Local validation helpers (`0 g`, `-5 g`, `200 gm`, low-confidence `62%`, Rule 26)<br>5. 3-role navigation + Customer `EN/HI/TA` + Complaint submit + Seller Pre-Print check<br>6. `AppFileStorage` empty-input `ArgumentError` guards |
| **Android Debug APK** | `flutter build apk --debug` | **PASS** | `√ Built build\app\outputs\flutter-apk\app-debug.apk` (`52.8s`, stored on `F:\Dev\build\packsure_ai`) |

---

## 2. Physical Android Device Test Results

- **`adb devices` Output:** `List of devices attached` (empty — **no physical Android device was connected via USB debugging during this session**).
- **Status:** **NOT PERFORMED ON PHYSICAL HARDWARE.** Do not treat automated widget/unit tests as a substitute for physical Android device validation.

### Exact Commands to Install & Run on Your Physical Android Phone
1. Enable **Developer Options** and **USB Debugging** on your Android smartphone and connect it via USB.
2. Verify connection and install the already-built debug APK:
```powershell
cd "c:\Users\DELL\Desktop\FINAL YEAR PROJECT APP\mobile"
adb devices
adb install -r "build\app\outputs\flutter-apk\app-debug.apk"
```

### Manual Physical-Device Test Checklist
- [ ] **Startup & Role Selection:** Launch PackSure AI, verify Splash → Role Selection displays `LOCAL_DEMO` notice and SQLite inspection count.
- [ ] **Inspector 7-Step Flow:** Create draft → save panels → run demo OCR → edit `200 gm` to `200 g` → validate → record decision + weight → finalize with SHA-256 snapshot & local report.
- [ ] **Force-Close Persistence:** Swipe-kill PackSure AI from Android Recents, reopen, and verify the new inspection and snapshot still appear in `Case History`.
- [ ] **Customer (`EN / HI / TA`):** Switch language `EN → HI → TA`, verify Devanagari & Tamil font rendering, submit a complaint, switch to Inspector, and confirm the complaint appears in Inspector's queue.
- [ ] **Seller Pre-Print:** Run Pre-Print check, confirm `Preliminary Assistance Only (Non-Certification)` banner is visible and check is saved in history.
- [ ] **Keyboard, Scrolling & Back Navigation:** Verify no overflow or keyboard overlap on forms in Portrait mode.

---

## 3. Stabilization Fixes Applied in Phase 4C

1. Eliminated Drift `complaintsRefs` duplicate relationship warning using explicit `@ReferenceName` annotations in `mobile/lib/core/database/tables.dart`.
2. Added explicit `ArgumentError` guards in `AppFileStorage` (`mobile/lib/core/storage/app_file_storage.dart`) for empty `inspectionId`, empty image `bytes`, or blank report content.
3. Added loading (`CircularProgressIndicator`), error (`snap.hasError`), and empty-state handling across `InspectorShell`, `CustomerShell`, and `SellerShell`, plus required-field validation and `try/catch` SnackBar error reporting on complaint submission and Seller Pre-Print checks.

---

## 4. Known Bugs & Remaining Risks

- **Physical Device Verification Pending:** On-device touch ergonomics, Tamil/Hindi system font rendering, and Android OS background-kill behavior have not yet been verified on physical hardware (`adb devices` empty).
- **Simulated Modules (Expected Until Phase 5 / 6 / 8):** Camera hardware (`camera` plugin), OpenCV IQA, Google ML Kit OCR, binary `.pdf` generation, and Gazette-verified Legal Rules remain simulated/demo placeholders.
