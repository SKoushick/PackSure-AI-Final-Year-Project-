# PackSure AI — Legal Research Master Report (Phase 6A Final Closure)

**Project:** PackSure AI — Intelligent Packaged Commodity Inspection and Legal Metrology Compliance System (`SIH26034`)  
**Phase:** 6A — Final Legal Verification & Closure Audit  
**Research Cutoff Date:** 12 December 2026  
**Scope:** Legal Metrology Act, 2009 & Legal Metrology (Packaged Commodities) Rules, 2011, including amendments through September 2026.  
**Explicit Boundary:** FSSAI food-safety rules (Food Safety and Standards Act, 2006) and Legal Metrology (General) Rules, 2011 are excluded from the Packaged Commodities rule engine.

---

## 1. Executive Summary & Strict Verification Standard

This closure audit enforces a strict evidentiary standard across all seven `docs/legal/` deliverables:
- `VERIFIED`: Authoritative statutory/rule provision confirmed against primary statutory portals (IndiaCode / DoCA / consolidated Rules 2011 + 2017–2023 amendments).
- `PENDING_VERIFICATION`: Official Gazette PDF binary (`%PDF-`) with page and paragraph citations could not be retrieved/inspected directly in this environment, or consolidated sub-clause wording requires PDF verification. **Must remain inactive in Phase 6B.**
- `CONFLICTING_SOURCES`: Sources disagree on substantive legal effect (e.g., `G.S.R. 826(E)` mandatory vs. voluntary veg/non-veg indicator on cosmetics/toiletries; `G.S.R. 128(E)` vs. `G.S.R. 312(E)` commencement date). **Must remain inactive until reconciled against the official Gazette PDF.**
- `EXPIRED`: Time-limited relaxation ended (`G.S.R. 577(E)`).
- `DEMO_ONLY`: Phase 4B–5C placeholder checks in `local_validation_helpers.dart`; must not be presented as official legal determinations.

**Direct PDF Retrieval Audit Result (12 Dec 2026):**
- Attempted direct `curl` retrieval of `https://consumeraffairs.gov.in/public/upload/files/the-legal-metrology-packaged-commodities-third-amendment-rules-2026-29-05-2026.pdf`; the server returned a `145,707`-byte HTML portal page (`<!DOCTYPE html>...`) rather than a `%PDF-` binary.
- Consequently, page numbers and paragraph numbers for **`G.S.R. 881(E)`**, **`G.S.R. 128(E)`**, **`G.S.R. 312(E)`**, **`G.S.R. 418(E)`**, and **`G.S.R. 826(E)`** are honestly recorded as **`PENDING_VERIFICATION`** (and `G.S.R. 826(E)` as **`CONFLICTING_SOURCES`**) and **none** of those 2025–2026 amendments are approved for executable activation in Phase 6B until the team retrieves and inspects the raw Gazette PDFs via browser.

---

## 2. Statutory Foundation (`VERIFIED`)

1. **Legal Metrology Act, 2009 (Act No. 1 of 2010)** — Commenced `2011-04-01`: Sections 3–5 (SI units), Section 18 (declarations on pre-packaged commodities), Section 36 (penalties).
2. **Legal Metrology (Packaged Commodities) Rules, 2011** — Commenced `2011-04-01`:
   - **Chapter II (Rules 3–18):** Retail package scope, Rule 6 mandatory declarations, Rule 7 PDP sizing (Table-I), Rule 8 free space, Rule 18 MRP compliance.
   - **Chapter IV (Rule 22 + First Schedule Table-I):** Maximum Permissible Errors (MPE) in deficiency/excess. *(Fifth Schedule lot sampling procedure under Rule 19 remains `PENDING_VERIFICATION`.)*
   - **Chapter V (Rule 26):** Exemptions in respect of certain packages.

---

## 3. Declaration Areas Summary (12 Areas)

| # | Declaration Area | Provision | Classification | Verification Status |
|---|---|---|---|---|
| 1 | Manufacturer / Packer / Importer name & address | Rule 6(1)(a) | Mandatory (subject to Rule 3 & Rule 26) | `VERIFIED` *(AEO 2026 `G.S.R. 418(E)` `PENDING_VERIFICATION`)* |
| 2 | Common or generic product name | Rule 6(1)(b) | Mandatory | `VERIFIED` |
| 3 | Net quantity & standard SI / count units | Rule 6(1)(c), Rules 12–13 | Mandatory | `VERIFIED` |
| 4 | Retail Sale Price (MRP) incl. of all taxes | Rule 6(1)(e), Rule 18 | Mandatory (dual MRP banned) | `VERIFIED` |
| 5 | Month & year of manufacture / packing / import | Rule 6(1)(d) | Mandatory | `VERIFIED` |
| 6 | Best Before / Use By date | Rule 6(1)(da) | Conditionally Mandatory (unfit for human consumption) | `PENDING_VERIFICATION` *(consolidated wording check)* |
| 7 | Consumer care name, address, phone & email | Rule 6(2) | Mandatory | `VERIFIED` |
| 8 | Country of origin (physical import + e-commerce) | Rule 6(10) / `G.S.R. 629(E)` | Conditionally Mandatory (imported / online) | `VERIFIED` *(Rule 6(10A) filter `PENDING_VERIFICATION`)* |
| 9 | Unit Sale Price (USP) | Rule 6(11) (`G.S.R. 779(E)`, `722(E)`) | Conditionally Mandatory (excl. MRP==USP & multi-packs) | `VERIFIED` |
| 10 | Package & category exemptions | Rule 3, Rule 26(a)–(g) | Exempt in specified cases | `VERIFIED` for 3, 26(a)–(c), (f), (g); `PENDING_VERIFICATION` for 26(e) & `G.S.R. 881(E)` |
| 11 | Font size, PDP area & free space | Rule 7 (Table-I), Rule 8 | Mandatory (physical mm measurement) | `VERIFIED` *(software returns `MANUAL_REVIEW_REQUIRED`)* |
| 12 | E-commerce listing & 2026 cosmetic symbols | Rule 6(10), 6(10A), 6(4A)(d) | Channel/Category-Specific | `Rule 6(10)` `VERIFIED`; `6(10A)` `PENDING_VERIFICATION`; `6(4A)(d)` `CONFLICTING_SOURCES` |

---

## 4. Existing Flutter Legal Engine Review (No Code Modified)

Inspected `mobile/lib/core/legal_engine/local_validation_helpers.dart`, `docs/LEGAL_RULE_ENGINE_DESIGN.md`, `mobile/lib/core/database/tables.dart` (`LegalRuleSources`, `LegalRules`, `LegalRuleVersions`), and `mobile/lib/features/reports/domain/inspection_pdf_generator.dart`:
- `local_validation_helpers.dart` contains `DEMO_ONLY` validation functions and a hardcoded `demoCategories = {'Spices', 'Snacks', 'Others'}` check in `evaluateRule26Exemption`.
- No temporal resolution against `inspection.referenceDate`, no `LegalRuleVersions` DB execution guard (`verificationStatus == 'VERIFIED_OFFICIAL' && approvalStatus == 'APPROVED'`), and no `saleChannel` separation exist yet in runtime code.
- Database tables in `tables.dart` already support versioned rules, sources, effective dates, and SHA-256 snapshots without schema changes.

---

## 6. Phase 6D-1 Gazette Reconciliation Note (12 December 2026)
- Audited `G.S.R. 881(E)`, `128(E)`, `312(E)`, `418(E)`, `826(E)`, `Rule 6(1)(da)`, `Rule 26(e)`, and `Fifth Schedule` (`docs/legal/PHASE_6D_1_GAZETTE_RECONCILIATION_REPORT.md`).
- Because raw Gazette PDF binaries could not be retrieved directly (`consumeraffairs.gov.in` returned an HTML SPA wrapper), no pending/conflicting rules were activated. All 12 active rules and 7 guarded inactive rules in `VerifiedRuleCatalog` remain unchanged.
