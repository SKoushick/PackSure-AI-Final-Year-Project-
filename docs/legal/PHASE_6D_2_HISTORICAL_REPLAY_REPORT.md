# PackSure AI — Phase 6D-2 Historical Inspection Replay Report

**Date:** 12 December 2026  
**Branch:** `feature/phase-6b-legal-rule-engine`  
**Status:** Implemented & Verified by Automated Tests (Physical Device Testing Pending)

---

## 1. Objective

Provide an Inspector-accessible **Historical Inspection Replay** workflow that reconstructs an inspection's original OCR values, inspector-corrected values, evidence references, reference date, and exact historical rule versions from `InspectionSnapshots` and `ValidationResults`, re-evaluates deterministically, and records replay audits and `REPLAY` PDFs without ever overwriting original records.

---

## 2. Architecture & Files Created/Modified

- **Domain Service:** `mobile/lib/features/inspector/domain/historical_replay_service.dart`
  - `HistoricalReplayService` & `historicalReplayServiceProvider`
  - `HistoricalReplayPreview` & `ReplayComparisonRow`
- **Presentation Screen:** `mobile/lib/features/inspector/presentation/historical_replay_screen.dart`
  - `HistoricalReplayScreen`
- **Navigation Integration:** `mobile/lib/features/inspector/presentation/inspector_shell.dart`
  - Tapping any inspection in **Inspector Tab 3 (Case History)** opens `HistoricalReplayScreen` for that `Inspection`.

---

## 3. Historical Integrity & Replay Controls

1. **Original Input Reconstruction:**
   - Loads `ExtractedDeclarations` (`originalOcrValue`, `correctedValue`, `sourceImageId`, `ocrConfidence`, `fieldExtractionConfidence`), `InspectionImages`, and `InspectionSnapshots` (`rulesJson`, `resolvedRuleBundleVersion`, `sha256Hash`).
   - Preserves both `originalOcrValue` and `correctedValue` separately during replay evaluation.
2. **Historical Rule Version Resolution:**
   - Resolves historical rule versions recorded in `InspectionSnapshot.rulesJson` (falling back to `ValidationResults` if no snapshot exists).
   - If a recorded historical rule version is missing from `VerifiedRuleCatalog.allRules`, `HistoricalReplayPreview.missingRuleVersions` flags it explicitly rather than silently substituting a newer version.
3. **Side-by-Side Comparison & Optional Current-Rule Advisory:**
   - Displays `Original vs. Historical Replay` per rule (`ReplayComparisonRow`: original status, replayed status, rule version, change indicator).
   - Optional toggle **"Compare with Current Approved Rules"** is explicitly labelled **"Comparison Using Current Approved Rules (Not Historical Replay)"** and is never saved as a historical replay.
4. **Non-Destructive Replay Persistence:**
   - Saving a replay requires a mandatory **Replay Reason** (minimum 5 trimmed characters) and explicit confirmation dialog.
   - Calls `InspectionRepository.saveEngineValidationResults(..., isReevaluation: true)` so original `ValidationResults` rows (`isReevaluation: false`) and `InspectionSnapshots` remain untouched.
   - Synthetic missing-version placeholders are excluded from `ValidationResults` FK inserts and recorded in `AuditLogs` (`HISTORICAL_REPLAY_RECORDED`).
5. **Replay PDF Generation:**
   - **"Generate Replay PDF"** produces a separate `REPLAY` PDF via `InspectionPdfGenerator` and `ReportRepository.savePdfReportFile(..., reportType: 'REPLAY')`, preserving all prior `INITIAL` / `REGENERATED` PDFs and SHA-256 hashes.

---

## 4. Verification

- **Automated Tests (`mobile/test/phase6d2_viewer_replay_test.dart`):**
  - Verified original inputs & rule versions are replayed, original `ValidationResults` rows remain intact alongside `isReevaluation: true` replay rows, replay reason `< 5` chars is rejected, missing historical rule versions are flagged in `missingRuleVersions` and logged without FK failure, and Replay PDF generation preserves original `ReportRecords` and files.
  - Verified `HistoricalReplayScreen` renders `Original vs. Historical Replay` and keeps the optional current-rule comparison toggle clearly labelled.
