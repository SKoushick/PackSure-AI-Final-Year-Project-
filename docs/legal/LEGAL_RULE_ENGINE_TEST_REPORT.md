# PackSure AI — Legal Rule Engine Test Report (Phase 6B)

**Test File:** `mobile/test/phase6b_legal_rule_engine_test.dart`  
**Total Test Suite:** `39/39` tests passed (`12` new Phase 6B tests + `27` prior Phase 4C/5A/5B/5C tests)  
**Analyzer:** `flutter analyze` — `0` issues found.

---

## Phase 6B Test Matrix

| Group | Scenario Tested | Assertion | Status |
|---|---|---|---|
| **Safety Gate (Negative)** | Pending (`LM-R6-1DA`, `LM-R26-E`, `LM-R6-10A`, `LM-AEO-26`), Conflicting (`LM-R6-4AD`), Expired (`LM-R5-SCH2-EXP`), `DEMO_ONLY` (`LM-DEMO-SAMPLE`) | `executed == false`, never `POTENTIAL_NON_COMPLIANCE` | Passed |
| **Safety Gate (Dates/Draft)** | Inspection date before `effectiveFrom`, after `effectiveTo`, and `VERIFIED_OFFICIAL` + `DRAFT` | `executed == false`, `NOT_APPLICABLE` / `UNABLE_TO_VERIFY` | Passed |
| **Eligible Rules** | Compliant retail package evaluated against all 12 eligible rules | `LM-R6-1A..2` `COMPLIANT`; `LM-R6-10` `NOT_APPLICABLE`; `LM-R7-R8` & `LM-R22-SCH1` `MANUAL_REVIEW_REQUIRED` | Passed |
| **Channel Split** | `LM-R6-10` on `RETAIL` vs `ONLINE` | `NOT_APPLICABLE` on `RETAIL`; executes on `ONLINE` | Passed |
| **Temporal Multi-Pack** | `LM-R6-11` on `Multi-piece Package` on `2023-12-31` vs `2024-01-01` | `MANUAL_REVIEW_REQUIRED` before `2024-01-01`; `EXEMPT` from `2024-01-01` | Passed |
| **Rule 26(a) & Pan Masala** | `5 g` Spice, `5 g` Tobacco, `4 g` Pan Masala (`2026-03-01`) | Spice `EXEMPT`; Tobacco not exempt; Pan Masala `MANUAL_REVIEW_REQUIRED` (`PENDING_VERIFICATION` guard) | Passed |
| **Rule 26(b)/(c)** | DPCO drug vs DPCO medical device | Drug `EXEMPT`; medical device not exempt | Passed |
| **OCR & Script Safeguards** | Low confidence `0 g` (`52%`), Tamil `UNSUPPORTED_SCRIPT`, missing MRP record | `MANUAL_REVIEW_REQUIRED` / `UNABLE_TO_VERIFY` (never `POTENTIAL_NON_COMPLIANCE`) | Passed |
| **Advisory Weight MPE** | `200 g` declared vs `180 g` measured | `MANUAL_REVIEW_REQUIRED` (never automatic violation) | Passed |
| **Historical Snapshot** | Re-evaluating `2020-05-10` inspection with frozen rule snapshot | Retains frozen `versionId` and `referenceDate` | Passed |
