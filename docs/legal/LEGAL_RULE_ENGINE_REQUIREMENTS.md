# PackSure AI — Legal Rule Engine Requirements & Implementation Eligibility Matrix (Phase 6A Final Closure)

**Purpose:** Define the Phase 6B deterministic Dart Legal Rule Engine requirements and explicitly classify which rules are **Approved for Phase 6B Implementation** (`YES`) versus **Must Remain Inactive** (`NO — INACTIVE`).

---

## 1. Core Engine Architecture Requirements

1. **Temporal Rule Resolution:** Every evaluation uses `inspection.referenceDate` (`YYYY-MM-DD`) and matches `effectiveFrom <= referenceDate` AND (`effectiveTo == null || effectiveTo >= referenceDate`).
2. **Strict Activation Guard:** Execute only rules with `verificationStatus == 'VERIFIED_OFFICIAL'` AND `approvalStatus == 'APPROVED'`. Any `PENDING_VERIFICATION`, `CONFLICTING_SOURCES`, `EXPIRED`, or `DEMO_ONLY` rule must return `UNABLE_TO_VERIFY` or remain unexecuted.
3. **OCR & Script Safeguards:** `LOW_CONFIDENCE` (`< 75%`), `null` `ocrConfidence`, `UNABLE_TO_EXTRACT`, `UNSUPPORTED_SCRIPT` (Tamil), or `INSPECTOR_UNREADABLE` must return `UNABLE_TO_VERIFY` / `MANUAL_REVIEW_REQUIRED` — never `POTENTIAL_NON_COMPLIANCE`.
4. **Physical Measurement Boundaries:** Rule 7/8 numeral height and First Schedule Table-I single-scale weight checks must return `MANUAL_REVIEW_REQUIRED` (advisory only).
5. **Historical Immutability:** Persist evaluated `LegalRuleVersions` JSON + SHA-256 in `InspectionSnapshots` so newer rule bundles never mutate past inspections.

---

## 2. Phase 6B Implementation Eligibility Matrix

| Rule ID | Legal Provision | Status | Effective From / To | Applicable Product / Package / Channel | Exemption Conditions | Required Input Data | Validation Logic | Expected Result | Confidence / Review Req. | Test Cases | Approved for Phase 6B? |
|---|---|---|---|---|---|---|---|---|---|---|---|
| **LM-R6-1A** | Rule 6(1)(a) | `VERIFIED` | `2011-04-01` / `null` | All retail packages | Rule 3, Rule 26(a)–(c),(f),(g) | `manufacturer`, `ocrConfidence`, `originTier` | Non-empty, non-placeholder, address/PIN cue | `COMPLIANT` / `POTENTIAL_NON_COMPLIANCE` / `UNABLE_TO_VERIFY` | `<75%` or `null` -> `UNABLE_TO_VERIFY` | Valid addr, missing, placeholder, low conf | **YES** |
| **LM-R6-1B** | Rule 6(1)(b) | `VERIFIED` | `2011-04-01` / `null` | All retail packages | Rule 3, Rule 26 | `product_name`, `ocrConfidence` | Non-empty generic commodity name | `COMPLIANT` / `POTENTIAL_NON_COMPLIANCE` / `UNABLE_TO_VERIFY` | `<75%` or `null` -> `UNABLE_TO_VERIFY` | Valid name, empty, low conf | **YES** |
| **LM-R6-1C** | Rule 6(1)(c), Rules 12–13 | `VERIFIED` | `2011-04-01` / `null` | All retail packages | Rule 3, Rule 26 | `net_qty`, `ocrConfidence` | Positive number $>0$ + standard SI (`g,kg,ml,L`) or count | `COMPLIANT` / `POTENTIAL_NON_COMPLIANCE` / `UNABLE_TO_VERIFY` | `<75%` or `null` -> `UNABLE_TO_VERIFY` | `200 g`, `0 g`, `-5 g`, bad unit, low conf | **YES** |
| **LM-R6-1D** | Rule 6(1)(d) | `VERIFIED` | `2011-04-01` / `null` | All retail packages | Rule 3, Rule 26 | `mfg_date`, `ocrConfidence` | Valid MM/YYYY or Month-Year date | `COMPLIANT` / `POTENTIAL_NON_COMPLIANCE` / `UNABLE_TO_VERIFY` | `<75%` or `null` -> `UNABLE_TO_VERIFY` | `10/2026`, missing, invalid | **YES** |
| **LM-R6-1E** | Rule 6(1)(e), Rule 18 | `VERIFIED` | `2011-04-01` / `null` | All retail packages | Rule 3, Rule 26(a)–(c) | `mrp`, `ocrConfidence` | Positive currency $>0$ + inclusive-tax cue | `COMPLIANT` / `MANUAL_REVIEW_REQUIRED` / `POTENTIAL_NON_COMPLIANCE` | `<75%` or `null` -> `UNABLE_TO_VERIFY` | `₹45.00`, `₹0`, missing, dual MRP | **YES** |
| **LM-R6-2** | Rule 6(2) | `VERIFIED` | `2011-04-01` / `null` | All retail packages | Rule 3, Rule 26 | `consumer_care`, `ocrConfidence` | Phone/toll-free or email + contact text | `COMPLIANT` / `POTENTIAL_NON_COMPLIANCE` / `UNABLE_TO_VERIFY` | `<75%` or `null` -> `UNABLE_TO_VERIFY` | Toll-free+email, missing, low conf | **YES** |
| **LM-R6-10** | Rule 6(10) | `VERIFIED` | `2018-01-01` / `null` | `saleChannel == 'ONLINE'` | Physical-only retail | `saleChannel`, `country_of_origin`, declarations | Skip if `RETAIL`; check declarations if `ONLINE` | `NOT_APPLICABLE` / `COMPLIANT` / `MANUAL_REVIEW_REQUIRED` | Inspector verifies listing | `RETAIL` vs `ONLINE` channel split | **YES** |
| **LM-R6-11** | Rule 6(11) | `VERIFIED` | `2022-10-01` / `null` | Retail (excl. multi/combo/group from `2024-01-01`) | `MRP == USP`, multi-packs | `packageType`, `mrp`, `net_qty`, `referenceDate` | Skip for multi/combo/group when `refDate >= 2024-01-01` | `EXEMPT` / `MANUAL_REVIEW_REQUIRED` | Inspector confirms pack type | Single vs Multi-piece before/after `2024-01-01` | **YES** |
| **LM-R7-R8** | Rules 7 & 8 | `VERIFIED` | `2018-01-01` / `null` | All retail packages | Rule 3, Rule 26 | `packageType` | No physical mm calibration in photo | `MANUAL_REVIEW_REQUIRED` | Always requires physical check | Returns `MANUAL_REVIEW_REQUIRED` | **YES (Advisory)** |
| **LM-R22-SCH1** | Rule 2(e), Rule 22, First Sch. | `VERIFIED` | `2011-04-01` / `null` | Non-exempt packages | Rule 3, Rule 26 | `declaredQty`, `measuredWeight` | Compute MPE bracket hint; never auto-violate | `MANUAL_REVIEW_REQUIRED` | Calibrated scale + Fifth Sch. lot sampling | `200 g` vs `190 g` (outside 4.5% hint) | **YES (Advisory)** |
| **LM-R26-A** | Rule 26(a) *(base)* | `VERIFIED` | `2011-04-01` / `null` | Packs $\le 10\text{ g/ml}$ | Tobacco excluded; pan masala `PENDING_VERIFICATION` | `net_qty`, `category` | Exempt if $\le 10\text{ g/ml}$ & non-tobacco; pan masala -> `UNABLE_TO_VERIFY` | `EXEMPT` / `COMPLIANT` / `UNABLE_TO_VERIFY` | Inspector confirms category | `5 g` spice, `5 g` tobacco, `5 g` pan masala | **YES (Base only; Pan Masala guarded)** |
| **LM-R26-BC** | Rule 26(b), (c) | `VERIFIED` | `2011-04-01` / `null` | Restaurant fast food; DPCO drugs (non-device) | Medical devices excluded | `category`, `packageType` | Exempt only when category explicitly matches | `EXEMPT` / `MANUAL_REVIEW_REQUIRED` | Inspector confirms DPCO/restaurant | DPCO drug vs medical device | **YES** |
| **LM-R6-1DA** | Rule 6(1)(da) | `PENDING_VERIFICATION` | `2018-01-01` / `null` | Perishable / human-consumption | Non-perishable | — | Inactive until consolidated PDF verified | `UNABLE_TO_VERIFY` | — | Guard returns `UNABLE_TO_VERIFY` | **NO — INACTIVE** |
| **LM-R26-E** | Rule 26(e) | `PENDING_VERIFICATION` | — | — | — | — | Inactive until consolidated PDF verified | `UNABLE_TO_VERIFY` | — | Guard returns `UNABLE_TO_VERIFY` | **NO — INACTIVE** |
| **LM-R6-10A** | Rule 6(10A) (`128(E)`/`312(E)`) | `PENDING_VERIFICATION` | *Pending PDF* | `ONLINE` imported | Domestic; pre-commencement | — | Inactive until Gazette PDFs inspected | `UNABLE_TO_VERIFY` | — | Guard returns `UNABLE_TO_VERIFY` | **NO — INACTIVE** |
| **LM-AEO-26** | `G.S.R. 418(E)` (29 May 2026) | `PENDING_VERIFICATION` | *Pending PDF* | AEO Tier-2/3 imports | — | — | Inactive until Gazette PDF inspected | `UNABLE_TO_VERIFY` | — | Guard returns `UNABLE_TO_VERIFY` | **NO — INACTIVE** |
| **LM-R6-4AD** | `G.S.R. 826(E)` (21 Sep 2026) | `CONFLICTING_SOURCES` | *Conflicting* | Cosmetics & toiletries | — | — | Inactive (mandatory vs. voluntary conflict) | `UNABLE_TO_VERIFY` | — | Guard returns `UNABLE_TO_VERIFY` | **NO — INACTIVE** |
