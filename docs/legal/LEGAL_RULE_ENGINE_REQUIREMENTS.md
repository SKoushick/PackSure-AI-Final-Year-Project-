# PackSure AI — Legal Rule Engine Requirements for Phase 6B

**Purpose:** Define the exact software requirements for upgrading `mobile/lib/core/legal_engine/` from Phase 4B demo helpers (`local_validation_helpers.dart`) to a deterministic, version-controlled Dart Legal Rule Engine in Phase 6B.

---

## 1. Required Engine Capabilities

1. **Temporal Rule Resolution (`referenceDate`):**
   - Every validation run must accept `inspection.referenceDate` (`YYYY-MM-DD`).
   - Select only `LegalRuleVersions` where `effectiveFrom <= referenceDate` AND (`effectiveTo == null || effectiveTo >= referenceDate`).
   - Example: `Rule 26(a)` pan masala exclusion applies only when `referenceDate >= '2026-02-01'` (`G.S.R. 881(E)`). `Rule 6(10A)` applies only when `referenceDate >= '2027-07-01'` (`G.S.R. 312(E)`).
2. **Strict Activation Guard:**
   - Execute only rules with `verificationStatus == 'VERIFIED_OFFICIAL'` AND `approvalStatus == 'APPROVED'`.
   - Any `PENDING_VERIFICATION`, `CONFLICTING_SOURCES`, or `DEMO_ONLY` rule must return `UNABLE_TO_VERIFY` (never `POTENTIAL_NON_COMPLIANCE`).
3. **Context-Aware Applicability Evaluation:**
   - Evaluate `saleChannel` (`RETAIL` vs `ONLINE` — e-commerce rules `Rule 6(10)` and `6(10A)` must return `NOT_APPLICABLE` for physical-only inspections).
   - Evaluate `packageType` (Single retail vs Combination/Group/Multi-piece for `Rule 6(11)` USP exemption under `G.S.R. 722(E)`).
   - Evaluate `category` & `netQty` for `Rule 26(a)` (excluding tobacco & pan masala from `2026-02-01`) and `Rule 3` (`> 25 kg/L` / B2B).
4. **OCR Uncertainty & Script Safeguards:**
   - Never convert `LOW_CONFIDENCE`, `UNABLE_TO_EXTRACT`, `UNSUPPORTED_SCRIPT` (Tamil), or `INSPECTOR_UNREADABLE` into `POTENTIAL_NON_COMPLIANCE`.
   - Separate OCR confidence from legal rule applicability.
5. **Physical Measurement Boundaries:**
   - Rule 7/8 numeral height (`1.0–6.0 mm`) and PDP free space cannot be proven from uncalibrated camera images; return `MANUAL_REVIEW_REQUIRED`.
   - First Schedule Table-I MPE weight check is advisory (`MANUAL_REVIEW_REQUIRED` / tolerance hint) because statutory enforcement requires Fifth Schedule lot sampling.
6. **Immutable Snapshot Reproducibility:**
   - Persist exact evaluated `LegalRuleVersions` JSON + SHA-256 in `InspectionSnapshots` so historical inspections never silently change when newer rules are bundled.
7. **Seed Data & `LegalRuleSources` Alignment:**
   - Seed `LegalRuleSources`, `LegalRules`, and `LegalRuleVersions` in `AppDatabase` (or bundled JSON asset) matching `docs/legal/LEGAL_SOURCE_REGISTER.md` and `docs/legal/LEGAL_COMPLIANCE_MATRIX.md`, keeping `G.S.R. 418(E)` and `G.S.R. 826(E)` inactive (`PENDING_VERIFICATION`) until full Gazette PDFs are reviewed.
