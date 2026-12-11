# PackSure AI — Legal Research Master Report (Phase 6A)

**Project:** PackSure AI — Intelligent Packaged Commodity Inspection and Legal Metrology Compliance System (`SIH26034`)  
**Phase:** 6A — Legal Research, Gazette Verification & Compliance Matrix  
**Research Cutoff Date:** 12 December 2026  
**Scope:** Legal Metrology Act, 2009 & Legal Metrology (Packaged Commodities) Rules, 2011, including all amendments through September 2026.  
**Explicit Boundary:** FSSAI food-safety rules (Food Safety and Standards Act, 2006) and Legal Metrology (General) Rules, 2011 are kept separate and are NOT merged into the Packaged Commodities rule engine.

---

## 1. Executive Summary

This report establishes the version-controlled legal foundation for PackSure AI prior to implementing the Phase 6B Dart Legal Rule Engine. Every provision is categorized strictly using five verification statuses:

- `VERIFIED`: Authoritative government / Gazette / DoCA text reviewed and confirmed.
- `PENDING_VERIFICATION`: Official Gazette PDF text or cross-reference requires full-text confirmation before executable activation.
- `CONFLICTING_SOURCES`: Earlier notification superseded or modified by a subsequent notification requiring temporal reconciliation.
- `EXPIRED`: Superseded or time-limited window ended.
- `DEMO_ONLY`: Current Phase 4B/5A–5C placeholder logic in `local_validation_helpers.dart`; must not be represented as official legal advice.

**Key Corrections to Earlier Phase 2/3 Draft Notes:**
1. **`G.S.R. 881(E)` Date:** Published **2 December 2025** (earlier Phase 3 note had 3 December 2025), effective **1 February 2026**, amending **Rule 26(a)** to exclude *pan masala* from the $\le 10\text{ g / }10\text{ ml}$ exemption.
2. **E-Commerce Country of Origin Filter Sub-rule:** Correctly numbered **Rule 6(10A)** (not `6(10k)` as typed in Phase 2), originally inserted by **G.S.R. 128(E)** dated **13 February 2026** (targeted 1 July 2026), and substituted/deferred by **G.S.R. 312(E)** dated **27 April 2026** to take effect from **1 July 2027**.
3. **MPE Legal Basis:** Maximum Permissible Error (MPE) tolerances are governed by **Rule 2(e)**, **Rule 22**, and the **First Schedule (Table-I)** (not Rule 19, which governs inspection/seizure procedures).

---

## 2. Statutory & Regulatory Hierarchy

1. **Legal Metrology Act, 2009 (Act No. 1 of 2010)** — Enacted by Parliament; commenced **1 April 2011**.
   - Sections 3–5: Mandatory Standard Units (SI).
   - Section 18: Declarations on pre-packaged commodities.
   - Section 36: Penalty for selling/distributing non-standard packages.
2. **Legal Metrology (Packaged Commodities) Rules, 2011** — Principal subordinate legislation (Ministry of Consumer Affairs, Food and Public Distribution, Department of Consumer Affairs).
   - Chapter II (Rules 3–18): Provisions applicable to packages intended for retail sale (declarations, PDP sizing, free space, MRP, e-commerce, USP).
   - Chapter III (Rule 19): Provisions applicable to wholesale packages.
   - Chapter IV (Rules 20–23): Export/import & net quantity MPE (Rule 22 + First Schedule).
   - Chapter V (Rule 26): Exemptions in respect of certain packages.
   - Chapter VI (Rules 27–33): Registration of manufacturer/packer/importer, compounding, offences.

---

## 3. Investigation of the 12 Declaration Areas

| # | Declaration Area | Legal Provision | Classification | Notes |
|---|---|---|---|---|
| 1 | Manufacturer / Packer / Importer name & address | Rule 6(1)(a) | **Mandatory** | Address must be complete; importer details mandatory for imported goods; AEO Tier-2/3 bonded warehouse labelling permitted per `G.S.R. 418(E)` (29 May 2026). |
| 2 | Common or generic product name | Rule 6(1)(b) | **Mandatory** | Required on Principal Display Panel (PDP); combination/multi-piece rules apply per `G.S.R. 722(E)`. |
| 3 | Net quantity & prescribed SI units | Rule 6(1)(c), Rule 12, Rule 13 | **Mandatory** | Must use standard SI units or number (`piece/pair/set` per `G.S.R. 779(E)`). |
| 4 | Retail Sale Price (MRP) | Rule 6(1)(e), Rule 18 | **Mandatory** | Must state `"MRP Rs./₹ ... (Inclusive of all taxes)"`; dual MRP prohibited (`G.S.R. 629(E)`). |
| 5 | Month & year of manufacture / packing / import | Rule 6(1)(d) | **Mandatory** | Format MM/YYYY or Month Year; exact `6(1)(d)` vs `6(1)(da)` proviso numbering pending consolidated PDF text check. |
| 6 | Best Before / Use By date | Rule 6(1)(da) / Food & Perishables | **Conditionally Mandatory** | Mandatory where commodity can become unfit for human consumption (`G.S.R. 629(E)`). |
| 7 | Consumer care details | Rule 6(2) | **Mandatory** | Name, address, telephone number, and email address of person/office for consumer complaints. |
| 8 | Country of origin | Rule 6(10) / Proviso (`G.S.R. 629(E)`) | **Conditionally Mandatory** | Mandatory for **imported** pre-packaged commodities; e-commerce filter under **Rule 6(10A)** effective **1 July 2027** (`G.S.R. 312(E)`). |
| 9 | Unit Sale Price (USP) | Rule 6(11) (`G.S.R. 779(E)`, `G.S.R. 722(E)`) | **Conditionally Mandatory** | Rounded to 2 decimal places per g/kg, ml/L, cm/m, or unit; exempt when MRP == USP and for combination/group/multi-piece packages (`G.S.R. 722(E)`). |
| 10 | Package & category exemptions | Rule 3, Rule 26(a)–(g) | **Exempt in Specified Cases** | Industrial/institutional direct B2B, `>25 kg/L` (Rule 3), `<=10 g/ml` excluding tobacco & pan masala (Rule 26(a)), hotel fast food (Rule 26(b)), DPCO drugs excluding medical devices (Rule 26(c)), open garments (Rule 26(f)), loose e-commerce (Rule 26(g)). |
| 11 | Font size, PDP area & free space | Rule 7 (Table-I), Rule 8 | **Mandatory (Physical Measurement)** | Minimum numeral/letter height `1.0–6.0 mm` based on PDP area $A$ ($\text{cm}^2$); width $\ge 1/3$ height; cannot be verified from uncalibrated camera photos alone without physical reference scale. |
| 12 | E-commerce product listing requirements | Rule 6(10), Rule 6(10A) | **Conditionally Mandatory (Online Channel Only)** | Applies to e-commerce entities; must **not** be applied automatically to physical retail package inspections. |

---

## 4. Existing Flutter Legal Engine Review (No Code Modified)

Inspected `mobile/lib/core/legal_engine/local_validation_helpers.dart`, `docs/LEGAL_RULE_ENGINE_DESIGN.md`, `tables.dart` (`LegalRules`, `LegalRuleVersions`, `LegalRuleSources`), and `inspection_pdf_generator.dart`:

1. **`local_validation_helpers.dart`:** Currently implements deterministic **demo** checks (`validateNetQuantity`, `validateManufacturer`, `validateConsumerCare`, `validateMrpAndDate`, `evaluateRule26Exemption`). It does **not** yet query `LegalRuleVersions` by `referenceDate`, does **not** evaluate `G.S.R. 881(E)` pan masala exclusion, `Rule 6(10A)` e-commerce channel separation, `Rule 6(11)` USP, or `Rule 6(4A)(d)` (`G.S.R. 826(E)`), and hardcodes `demoCategories = {'Spices', 'Snacks', 'Others'}` in `evaluateRule26Exemption`.
2. **Database Tables (`tables.dart`):** `LegalRuleSources`, `LegalRules`, and `LegalRuleVersions` already support `effectiveFrom`, `effectiveTo`, `verificationStatus`, `approvalStatus`, `applicabilityConditionsJson`, `exemptionsJson`, and `sha256Hash`. No schema change is required for Phase 6B rule execution, though `LegalRuleSources` should be seeded with verified Gazette URLs and `approvalStatus == 'APPROVED'` must remain enforced as the execution guard.
3. **PDF Report (`inspection_pdf_generator.dart`):** Correctly tags unverified/demo rules as `[DEMO_UNVERIFIED]`; once Phase 6B activates verified rules, the PDF generator will automatically display `VERIFIED` and the exact Gazette version tag from `LegalRuleVersions`.

---

## 5. Ethical & Legal Safeguards

- AI/OCR findings remain **potential non-compliance indicators**, never final legal determinations.
- OCR uncertainty or unsupported scripts (such as Tamil) must return `UNABLE_TO_VERIFY` or `MANUAL_REVIEW_REQUIRED`.
- Physical weight shortage (First Schedule MPE) and physical numeral height (Rule 7) cannot be established from uncalibrated smartphone images alone.
- PackSure AI is an academic decision-support prototype and does not claim official government certification or enforcement authority.
