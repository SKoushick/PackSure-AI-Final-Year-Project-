# PackSure AI — Phase 6D-3 Pre-Validation Audit

**Date:** 12 December 2026  
**Branch:** `feature/phase-6b-legal-rule-engine`  
**Latest Commit:** `32e21b0` (`feat(phase-6d-2): add legal rule version viewer and historical inspection replay`)

---

## 1. Repository & Build State

- **Git Branch:** `feature/phase-6b-legal-rule-engine`
- **Working Tree:** Clean prior to Phase 6D-3
- **React Prototype (`src/`):** Preserved untouched at repository root
- **Flutter Application (`mobile/`):**
  - Drift SQLite `schemaVersion => 5` with 23 tables and `PRAGMA foreign_keys = ON`
  - Riverpod + GoRouter + Clean Architecture feature modules
  - Existing automated test suite: `50/50` passing (`flutter test`), `0` analyzer issues (`flutter analyze`), debug APK builds cleanly (`flutter build apk --debug`)

---

## 2. Environment & Android Device Availability

| Component | Status | Notes |
|---|---|---|
| Flutter & Dart SDK | Available (`F:\Dev\flutter`) | Configured on `F:` |
| Java JDK 17 | Available (`F:\Dev\Java\jdk-17`) | Configured on `F:` |
| Android SDK & Platform-Tools | Available (`F:\Dev\Android\Sdk`) | `adb` daemon running |
| Physical Android Device (`adb devices`) | **Not connected** | `List of devices attached` is empty |
| Android Emulator (`flutter emulators`) | **Not available** | No AVD system image downloaded (by Phase 4A disk-space decision) |
| Real Annotated Product Dataset | **0 images** | Protocol/schema/eval plan exist; no physical SKU photos in repo |

---

## 3. What Can and Cannot Be Validated in This Environment

### Can Be Validated Rigorously Here
1. **Database persistence across process/DB restart:** File-backed SQLite (`NativeDatabase(File)`) close + reopen recovery of inspections, panel images, OCR declarations, legal validations, snapshots, and PDFs.
2. **Legal engine & historical integrity:** All 12 active verified rules, 7 inactive pending/conflicting/expired rules, Rule 26(a) exemptions, snapshot deserialization, `HISTORICAL_VERSION_UNAVAILABLE` on missing/hash-mismatched rules, RBAC guards, and Seller/Inspector isolation.
3. **Offline reliability & error handling:** Storage error handling, missing image file resilience in PDF generation, duplicate offline sync queue prevention, and transaction atomicity.
4. **Pure-Dart processing latency:** Measured wall-clock timings for `ImageQualityService` (including `1920x1080` large images), `DeclarationFieldExtractor`, `LegalRuleEngineService`, and `InspectionPdfGenerator`.
5. **Widget & navigation flows:** Role switching, English/Hindi/Tamil UI rendering, Legal Rule Version Viewer, Historical Replay UI, and APK compilation.

### Cannot Be Validated Without Hardware / Physical Dataset
1. **Physical Android camera sensor & runtime permission dialogs** (`camera` + `permission_handler` on Android OS).
2. **Native Google ML Kit OCR v2 inference** (Latin + Devanagari native `.so` libraries on Android).
3. **OS-level PDF viewer / share sheet intent** on Android.
4. **Real-world OCR CER/WER and Field P/R/F1** (requires capturing and annotating physical SKU photos per `DATASET_COLLECTION_PROTOCOL.md`).
