# PackSure AI — Inspector Defect Tracker

**Date:** 13 December 2026

| Defect ID | Area | Root Cause Found | Fix Applied | Status |
|---|---|---|---|---|
| **DEF-01** | Weight Verification (`inspection_flow_screen.dart`) | Hardcoded `200`, `198.6`, and `Mettler-Cal-IND-402` defaults forced fake weights | Removed hardcoded defaults; auto-populates declared qty from `net_qty` OCR; allows blank measured weight (`MANUAL_REVIEW_REQUIRED`); validates unit compatibility | **Fixed & Automated-Tested** |
| **DEF-02** | IQA Orientation (`image_quality_service.dart`) | `img.decodeImage` did not apply EXIF orientation (`bakeOrientation`) | Added `img.bakeOrientation(raw)` before resolution/orientation evaluation | **Fixed & Automated-Tested** |
| **DEF-03** | Inspector Profile & Dashboard (`inspector_shell.dart`) | Hardcoded profile & 4 static-style metrics | Wired `InspectorProfileRepository` (`Users` v6) & live SQLite counts + empty state | **Fixed & Automated-Tested** |
| **DEF-04** | Draft Resumption & Metadata (`inspection_flow_screen.dart`) | Missing establishment/brand/barcode/batch fields & draft resume | Added Drift v6 columns, `existingInspectionId` resume, `updateDraftInspection` | **Fixed & Automated-Tested** |
| **DEF-05** | Android PDF Open/Share | Missing `FileProvider` & Android intent channel | Added `file_paths.xml`, `AndroidManifest.xml` provider, `MainActivity.kt` channel, `AndroidPdfLauncher` | **Fixed (Device Intent NOT TESTED)** |
| **DEF-06** | Drift Multiple-DB Warning (`phase6c_post_audit_test.dart`) | Loop DB instances closed only at `addTearDown` | Closed each iteration DB inside `try/finally` | **Fixed & Verified** |
| **DEF-07** | Physical OnePlus 6 (`b7bad999`) | USB connection dropped before Phase 11 install | Diagnosed with `adb kill-server`/`start-server`; documented honestly as `NOT TESTED` | **Blocked on USB Reconnect** |
