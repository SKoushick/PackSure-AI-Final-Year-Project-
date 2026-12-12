# PackSure AI — Phase 6D-3D & 6D-3E Offline Reliability & Performance Report

**Date:** 12 December 2026  
**Test Suite:** `mobile/test/phase6d3_reliability_validation_test.dart`

---

## 1. Offline & Data Reliability Results (Phase 6D-3D)

| Scenario | Verification Method | Outcome |
|---|---|---|
| Create inspection, save 1080p PNG, save OCR & corrected declarations, evaluate legal rules, finalize snapshot, generate PDF offline | File-backed SQLite (`NativeDatabase(File)`) | **Passed** |
| Close `AppDatabase`, open new `AppDatabase` on same `.sqlite` file (simulated app kill/restart) & recover all records | `phase6d3_reliability_validation_test.dart` | **Passed** |
| Database migrations (`v1..v5 -> v5` and fresh v5 creation) | `phase6c_post_audit_test.dart` | **Passed** |
| Duplicate offline sync prevention (`OfflineSyncRepository.enqueueUnique` idempotency key) | `phase6d3_reliability_validation_test.dart` | **Passed** |
| Storage error rejection (empty `inspectionId`, empty image bytes, empty report content) | `widget_test.dart` | **Passed** |
| Missing image file on disk during PDF regeneration handled safely without crash | `phase6d3_reliability_validation_test.dart` | **Passed** |

---

## 2. Measured Performance & Large-Image Handling (Phase 6D-3E)

Measured on Windows Dart VM (`test/phase6d3_reliability_validation_test.dart`, `Stopwatch`, `1920 × 1080` PNG):

| Operation | Measured Latency | Environment / Notes |
|---|---|---|
| `ImageQualityService.assessBytes` (`1920 × 1080` PNG) | **187–255 ms** | Observed across isolated (`187 ms`) & full-suite (`255 ms`) runs |
| `DeclarationFieldExtractor.extractCandidates` | **7–9 ms** | Deterministic regex/context extraction |
| `LegalRuleEngineService.evaluateInspection` | **2–4 ms** | Full catalog guard + 12 active rules |
| `InspectionPdfGenerator.buildPdf` (with `1920 × 1080` PNG + EN/HI/TA fonts) | **386–759 ms** | Binary A4 PDF generation |
| Camera initialization time (`camera` plugin) | **Unavailable** | Requires physical Android hardware |
| Google ML Kit native OCR latency | **Unavailable** | Requires physical Android hardware |
