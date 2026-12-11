# PackSure AI — Phase 6C Historical Integrity & PDF Audit

**Audit Date:** 12 December 2026  

---

## 1. Historical Evaluation & Re-Evaluation Integrity

- **Original Evaluations Preserved:** `InspectionRepository.saveEngineValidationResults(..., isReevaluation: false)` replaces only non-reevaluation draft rows; `isReevaluation: true` preserves all original `ValidationResults` rows untouched and records new rows with `is_reevaluation = 1`.
- **Snapshot Rule Accuracy (Fixed in Post-Audit):** `_finalizeAndGenerateReport()` in `inspection_flow_screen.dart` now persists only `executed` rule evaluations from `_bundleEvaluation` (never `inactiveRules` like `LM-R6-4AD`, `LM-AEO-26`, or `LM-DEMO-SAMPLE`) into `InspectionSnapshots.ruleSnapshotJson`.
- **OCR Provenance:** `ValidationResults.evidenceRefsJson` and `InspectionSnapshots.ocrSnapshotJson` store both original `extracted` and inspector `corrected` values alongside `ocrConfidence` and `originTier`.

---

## 2. PDF History & Integrity

- `ReportRepository.generatePdfReport()` creates a unique `reportId` and unique `.pdf` file path (`report_<reportId>_<timestamp>.pdf`) on every generation or regeneration, preserving all prior `ReportRecords` rows, `pdfSha256` hashes, and `snapshotSha256` references.
- `InspectionPdfGenerator` does not read `SellerLabelChecks` and explicitly labels all reports as offline decision-support (never official government certification).
