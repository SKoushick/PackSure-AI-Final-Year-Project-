# PackSure AI — Phase 6C Database Migration Audit (`v1` through `v5`)

**Schema Version:** `5` (`mobile/lib/core/database/app_database.dart`, `tables.dart`)  
**Audit Date:** 12 December 2026  

---

## 1. Upgrade Path Analysis

| Upgrade Path | Mechanism in `onUpgrade` | Preserves Existing Data? | Automated Test Result |
|---|---|---|---|
| **Fresh `v5`** (`onCreate`) | `m.createAll()` + `_createIndexes()` + `_seedInitialLocalDemoRecords()` | N/A (new DB) | Passed (`phase6c_post_audit_test.dart`) |
| **`v1 → v5`** | `from < 2` calls `m.createTable(table)` for all 16 tables added since v1 (using current v5 DDL, so `extracted_declarations`, `report_records`, and `validation_results` already have all v3/v4/v5 columns), plus `ALTER TABLE` on v1 tables `users`, `complaints`, `inspections`, `audit_logs`. `from >= 2` guards prevent duplicate `ALTER TABLE` errors. | Yes (`insp-v1` row preserved) | Passed (`phase6c_post_audit_test.dart`) |
| **`v2 → v5`** | Runs `from >= 2 && from < 3`, `< 4`, `< 5` blocks sequentially, adding v3 `extracted_declarations`, v4 `report_records`, and v5 `validation_results` columns. | Yes (`insp-v2` row preserved) | Passed (`phase6c_post_audit_test.dart`) |
| **`v3 → v5`** | Runs `< 4` and `< 5` blocks, adding v4 `report_records` and v5 `validation_results` columns. | Yes (`insp-v3` row preserved) | Passed (`phase6c_post_audit_test.dart`) |
| **`v4 → v5`** | Runs `< 5` block, adding `reference_date`, `input_values_json`, `evidence_refs_json`, and `is_reevaluation` to `validation_results`. | Yes (`insp-v4` row preserved) | Passed (`phase6c_post_audit_test.dart`) |
