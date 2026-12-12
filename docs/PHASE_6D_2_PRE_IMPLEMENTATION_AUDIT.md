# PackSure AI — Phase 6D-2 Pre-Implementation Audit

**Date:** 12 December 2026  
**Branch:** `feature/phase-6b-legal-rule-engine`  
**Base Commit:** `a39eb41` (Phase 6D-1 Official Gazette Reconciliation)

---

## 1. Existing Architecture & Implementation

- **Legal Engine (`mobile/lib/core/legal_engine/`):**
  - `legal_rule_models.dart`: Defines `LegalRuleDefinition`, `LegalRuleVersionRecord`, `LegalRuleApplicability`, `LegalEvidenceReference`, `LegalRuleEvaluationResult`, and `LegalRuleBundleEvaluation`.
  - `verified_rule_catalog.dart`: Holds `VerifiedRuleCatalog.allRules` (12 verified/approved rules + 7 inactive/pending/conflicting/expired rules).
  - `legal_rule_execution_guard.dart`: Enforces `verificationStatus == VERIFIED_OFFICIAL`, `approvalStatus == APPROVED`, effective-date window against `referenceDate`, and product/package/channel applicability.
  - `legal_rule_evaluator.dart` & `legal_rule_engine_service.dart`: Deterministic evaluator including `evaluateHistoricalSnapshot(...)`.
  - `legal_exemption_evaluator.dart`: Verified Rule 26(a)/(b)/(c) exemption logic.
- **Database (`mobile/lib/core/database/tables.dart`, `app_database.dart`):**
  - Schema v5 with 23 Drift tables, forward-only migrations (`v1..v5 -> v5`), foreign keys enabled (`PRAGMA foreign_keys = ON`).
- **Repositories (`mobile/lib/core/repositories/packsure_repositories.dart`):**
  - `InspectionRepository`, `OcrRepository`, `ReportRepository`, `ComplaintRepository`, `SellerRepository`, `SyncRepository`.

---

## 2. Existing Rule Version Storage Mechanism

- Rules in the compiled catalog carry `versionId`, `versionTag`, `effectiveFrom`, `effectiveTo`, `verificationStatus`, `approvalStatus`, and `sha256Hash`.
- `ValidationResults` stores `legalRuleId`, `legalRuleVersionId`, `status`, `explanation`, `evidenceJson`, `evaluatedAt`, and `isReevaluation`.
- `InspectionSnapshots` stores `resolvedRuleBundleVersion`, `ruleSnapshotJson`, `ocrSnapshotJson`, and `sha256Hash`.

---

## 3. Gap Finding: Complete Historical Rule Definition Preservation

- **Audit Finding:** Prior to Phase 6D-2, `LegalRuleVersionRecord.toSnapshotJson()` only persisted metadata (`ruleId`, `ruleCode`, `clauseReference`, `versionId`, `versionTag`, `sourceId`, `sourceReference`, `effectiveFrom`, `effectiveTo`, `verificationStatus`, `approvalStatus`, `sha256Hash`). It did **not** persist `actOrRuleName`, `requiredDeclarationField`, `isAdvisoryOnly`, `applicability` (`allowedCategories`, `allowedPackageTypes`, `allowedChannels`, `minNetQtyGramsOrMl`, `maxNetQtyGramsOrMl`), `exemptionsDescription`, or `requirementText`, nor was there a `fromSnapshotJson()` deserializer or hash-mismatch guard.
- **Resolution (Implemented in Phase 6D-2):**
  - Extend `LegalRuleApplicability` and `LegalRuleVersionRecord` with complete JSON serialization (`toSnapshotJson()` / `fromSnapshotJson()`).
  - Persist complete `LegalRuleVersionRecord` definitions inside `InspectionSnapshots.ruleSnapshotJson` at finalization.
  - In `HistoricalReplayService`, reconstruct historical `LegalRuleVersionRecord` objects directly from `InspectionSnapshots.ruleSnapshotJson` first, verify `sha256Hash` against catalog records when present, and return `HISTORICAL_VERSION_UNAVAILABLE` on missing definitions or hash mismatches without ever falling back to current rules.

---

## 4. Historical Replay Feasibility

- **With complete `ruleSnapshotJson` + `ValidationResults.isReevaluation` + `AuditLogs` + `ReportRecords`:** Genuine non-destructive historical replay is fully supported without altering the v5 SQLite schema.
- Legacy snapshots lacking full serialized applicability/requirement fields safely fall back to exact `versionId` lookup in `VerifiedRuleCatalog.allRules`, and if absent or hash-mismatched, return `HISTORICAL_VERSION_UNAVAILABLE`.

---

## 5. Existing Inspection Snapshot Structure

- `InspectionSnapshots` has a unique `inspectionId` FK, `resolvedRuleBundleVersion`, `ruleSnapshotJson`, `ocrSnapshotJson`, `sha256Hash`, and `createdAt`.
- Snapshots are write-once at finalization and are never overwritten during replay.

---

## 6. Existing PDF Immutability & Report History

- `ReportRecords` stores each generated PDF with its own `id`, `inspectionId`, `snapshotId`, `reportStatus` (`FINALIZED`, `REGENERATED`, `REPLAY`), `filePath`, `pdfSha256`, `fileSizeBytes`, and `generatedAt`.
- `ReportRepository.generatePdfReport(...)` inserts a new row and writes a new file in app-private storage, leaving prior PDFs and hashes intact.
- **Enhancement needed:** `InspectionPdfGenerator` should render an explicit `HISTORICAL REPLAY — NOT AN ORIGINAL INSPECTION REPORT` banner, replay reason, and unavailable-version warning when `reportStatus == 'REPLAY'`.

---

## 7. Existing Authorization Mechanisms

- `LocalAccessController` (`localAccessProvider`) manages `AppRole` (`inspector`, `customer`, `seller`) in `LOCAL_DEMO` mode.
- **Limitation:** There is no cryptographic user authentication or OS-level session token in this offline-first academic prototype.
- **Mitigation:** Enforce `AppRole.inspector` at the `HistoricalReplayService` boundary (`UnauthorizedReplayException`) in addition to UI navigation guards, and keep `SellerLabelChecks` completely isolated.

---

## 8. Database Changes Required

- **None (`schemaVersion => 5` preserved).**
- `InspectionSnapshots.ruleSnapshotJson` (TEXT), `ValidationResults.isReevaluation` (BOOLEAN), `InspectorReviews`, `AuditLogs`, and `ReportRecords` already provide all required relational columns and indexes for immutable historical replay without a schema migration.

---

## 9. Identified Risks & Proposed Solutions

| Risk | Mitigation |
|---|---|
| Substituting current rules when a historical version is missing | Return `HISTORICAL_VERSION_UNAVAILABLE` (`unableToVerify`) and block evaluation of that rule |
| Hash mismatch between snapshot and catalog rule | Reject with `HISTORICAL_VERSION_UNAVAILABLE` and record in audit log |
| Overwriting original `ValidationResults` or `ReportRecords` | Always insert replay validations with `isReevaluation: true` and PDFs with `reportStatus: 'REPLAY'` |
| Unauthorized role invoking replay service directly | Enforce `AppRole.inspector` inside `HistoricalReplayService` |
