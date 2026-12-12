# PackSure AI — Phase 6D-4 Pre-Implementation Audit

**Date:** 12 December 2026  
**Branch:** `feature/phase-6b-legal-rule-engine`  
**Latest Commit:** `33f7994` (`test(phase-6d-3): validate Android workflows and real-world reliability`)

---

## 1. Repository Structure
- `src/` — Original React + TypeScript + Vite prototype (preserved untouched as reference).
- `mobile/` — Primary offline-first Flutter + Dart Android application (`Clean Architecture`, Riverpod, GoRouter, Drift SQLite, Material 3).
- `docs/` & `docs/legal/` — Phase 1–6D-3 technical, dataset, legal research, and validation documentation.
- `contracts/` — Optional Phase 7 FastAPI OpenAPI 3.1 contract (`openapi.yaml`).

---

## 2. Current Architecture
- **Local-First Mobile Stack:** Flutter (`pubspec.yaml` `1.0.0+1`), `flutter_riverpod`, `go_router`, `drift` (`sqlite3_flutter_libs`), `camera`, `permission_handler`, `image`, `google_mlkit_text_recognition`, `pdf`, `crypto`.
- **Android Build Config (`mobile/android/app/build.gradle.kts`, `AndroidManifest.xml`):** `compileSdk = 37`, Java/Kotlin JVM target `17`, `CAMERA` permission declared, `com.google.mlkit:text-recognition-devanagari:16.0.1` native dependency configured.

---

## 3. Implemented Modules
1. **Authentication / Role Access (`local_access_controller.dart`, `app_router.dart`):** `LOCAL_DEMO` role switcher (`Inspector`, `Customer`, `Seller`) with `GoRouter` redirect guards.
2. **Inspector Module (`inspector_shell.dart`, `inspection_flow_screen.dart`, `legal_rule_viewer_screen.dart`, `historical_replay_screen.dart`, `historical_replay_service.dart`):** 7-step offline inspection workflow, real camera + pixel IQA, ML Kit Latin/Devanagari OCR + Tamil manual transcription, 8-field extractor, deterministic legal engine, Legal Rule Version Viewer, Historical Replay, and offline PDF report generation.
3. **Customer Module (`customer_shell.dart`):** English, Hindi, and Tamil UI localization, local verification advisory notice, unit-price comparison helper, local complaint submission, and complaint status tracking.
4. **Seller Module (`seller_shell.dart`):** Pre-print retail and online-listing declaration checks wired to `LegalRuleEngineService`, isolated in `SellerLabelChecks`.

---

## 4. Module Dependencies
- UI shells (`InspectorShell`, `CustomerShell`, `SellerShell`) -> Riverpod providers (`packsure_repositories.dart`, `legalRuleEngineProvider`, `historicalReplayServiceProvider`, `localAccessProvider`) -> Drift `AppDatabase` + `AppFileStorage`.

---

## 5. Database & Migration Status
- `schemaVersion => 5` with 23 normalized Drift tables and `PRAGMA foreign_keys = ON`.
- Forward-only migrations verified for `v1..v5 -> v5` and fresh `v5` creation.
- File-backed SQLite close/reopen persistence verified.

---

## 6. Existing Test Coverage
- **53/53** automated tests passing across `phase5a_camera_iqa_test.dart`, `phase5b_ocr_test.dart`, `phase5c_pdf_report_test.dart`, `phase6b_legal_rule_engine_test.dart`, `phase6c_integration_test.dart`, `phase6c_post_audit_test.dart`, `phase6d2_viewer_replay_test.dart`, `phase6d3_reliability_validation_test.dart`, and `widget_test.dart`.

---

## 7. Known Limitations
1. **No physical Android device connected (`adb devices` empty)** and no emulator AVD downloaded.
2. **`0` real annotated product images** in the workspace (dataset collection protocol & schema ready, physical capture pending).
3. **`LOCAL_DEMO` authentication:** No cryptographic login/JWT session in the offline prototype.
4. **Unverified 2025–2026 Gazette amendments:** `G.S.R. 881(E)`, `128(E)`, `312(E)`, `418(E)`, `826(E)`, `Rule 6(1)(da)`, `Rule 26(e)`, and `Fifth Schedule` remain `PENDING_VERIFICATION` / `CONFLICTING_SOURCES` and guarded inactive.
5. **Tamil OCR:** Unsupported by Google ML Kit Text Recognition v2 (handled via preserved image + manual transcription).

---

## 8. Technical Debt & Missing Integrations
- Phase 7 optional FastAPI + PostgreSQL cloud sync is not started (intentionally deferred; offline sync queue records `LOCAL_ONLY` / `PENDING` locally).
- Customer barcode scanning is not connected to an external product GTIN registry.

---

## 9. Risks Identified & Proposed Corrections
- **Risk:** Academic evaluators mistaking `LOCAL_DEMO` or pending Gazette rules for production enforcement authority.
  - **Mitigation:** Maintain explicit `ACADEMIC DECISION-SUPPORT NOTICE`, `LOCAL_DEMO` labels, and inactive rule guards across UI, PDFs, and demonstration documentation.
- **No code defects requiring modification were found** in the Phase 6D-4 audit; focus is on verification, stabilization confirmation, and final demonstration/technical documentation.
