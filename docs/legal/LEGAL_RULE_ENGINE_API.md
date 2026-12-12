# PackSure AI — Versioned Dart Legal Rule Engine API (Phase 6B)

**Package Path:** `mobile/lib/core/legal_engine/`  
**Riverpod Provider:** `legalRuleEngineProvider` (`Provider<LegalRuleEngineService>`)

---

## Public API Summary

### 1. `LegalRuleEngineService.evaluateInspection`
```dart
LegalRuleBundleEvaluation evaluateInspection({
  required LegalValidationInput input,
  List<LegalRuleVersionRecord>? ruleBundle,
})
```
- Evaluates `input` deterministically against `ruleBundle` (defaults to `VerifiedRuleCatalog.allRules`).
- Returns `LegalRuleBundleEvaluation` containing:
  - `results`: `List<LegalRuleEvaluationResult>` (one per rule version, recording `ruleId`, `versionId`, `sourceReference`, `verificationStatus`, `approvalStatus`, `effectiveFrom`, `effectiveTo`, `referenceDate`, `evaluatedAtUtc`, `inputValuesUsed`, `status`, `explanation`, `reason`, `evidenceReferences`, `executed`).
  - `executedRuleCount` / `blockedRuleCount`.
  - `bundleSnapshotJson` and `bundleSha256` for immutable persistence in `InspectionSnapshots`.

### 2. `LegalRuleEngineService.evaluateHistoricalSnapshot`
```dart
LegalRuleBundleEvaluation evaluateHistoricalSnapshot({
  required LegalValidationInput historicalInput,
  required List<LegalRuleVersionRecord> historicalRules,
})
```
- Re-evaluates a historical inspection strictly against its frozen `historicalRules` snapshot so later rule catalog updates never alter past inspection outcomes.

### 3. `LegalRuleExecutionGuard.evaluateGate`
- Enforces: `VERIFIED_OFFICIAL` + `APPROVED` + `referenceDate` in `[effectiveFrom, effectiveTo]` + `applicability.matches(input)`.
