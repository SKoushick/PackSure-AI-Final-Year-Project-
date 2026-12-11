# PackSure AI (SIH26034) — Phase 2 Legal Research Report

**Research Date:** 11 December 2026  
**Owner:** Member 3 (Legal Research & Rule Engine)  
**Scope:** Legal Metrology Act, 2009 & Legal Metrology (Packaged Commodities) Rules, 2011 (including major 2017–2026 amendments).  
**Boundary:** FSSAI food-safety rules (Food Safety and Standards Act, 2006) are explicitly excluded from the Legal Metrology compliance engine.

---

## 1. Statutory Foundation

- **Legal Metrology Act, 2009 (Act No. 1 of 2010):** Enacted by Parliament to establish and enforce standards of weights and measures, regulate trade and commerce in goods sold or distributed by weight, measure, or number, and mandate pre-packaged commodity declarations (Sections 3–5 for SI units; Sections 33–38 for pre-packaged commodities; Sections 39–50 for offences and compounding). Came into force on **1 April 2011**.
- **Legal Metrology (Packaged Commodities) Rules, 2011:** Principal subordinate legislation governing declarations on retail, wholesale, combination/group/multi-piece, and e-commerce pre-packaged commodities.

---

## 2. Verified Amendment Timeline (Temporal Rule Engine Basis)

| Amendment | Gazette Reference | Effective Date(s) | Verified Key Changes |
|---|---|---|---|
| **2017 Amendment Rules** | `G.S.R. 629(E)` dated `23.06.2017` | `2018-01-01` | Mandated declarations on **e-commerce** digital networks; prohibited **dual MRP** on identical pre-packaged commodities; increased letter/numeral legibility sizes; harmonized food labeling cross-references; mandated **country of origin** for imported goods; mandated "best before / use by" date where applicable. |
| **2021 Amendment Rules** | `G.S.R. 779(E)` dated `02.11.2021` | Initially `2022-04-01`; extended to `2022-10-01` (2022 Amendment) | Introduced mandatory **Unit Sale Price (USP)** rounded to 2 decimal places (per g/kg, cm/m, ml/L, or per unit/number); **omitted Rule 5 & Schedule II** (removing rigid standard pack sizes); required explicit count units (piece/pair/set) for items sold by number. |
| **2022 (Second) Amendment Rules** | `G.S.R. 577(E)` dated `14.07.2022` | `2022-07-14` (1-year window) | Permitted electronic products to declare descriptive details (manufacturer/importer address, generic name, dimensions, customer care excluding phone/email) via **QR code** for 1 year. |
| **2023 Amendment Rules** | `G.S.R. 722(E)` dated `06.10.2023` | `2024-01-01` | Inserted precise definitions for **Combination Packages**, **Group Packages**, and **Multi-piece Packages**; clarified under **Rule 6(11)** that Unit Sale Price is not mandatory for combination, group, or multi-piece packages; refined **Rule 26(f)** & **Rule 26(g)**. |
| **2026 E-Commerce Country of Origin Update** | DoCA 2026 Notification *(exact G.S.R. number `PENDING_VERIFICATION`)* | `2026` *(exact date `PENDING_VERIFICATION`)* | Added **Rule 6(10k)** requiring e-commerce platforms selling imported products to make **Country of Origin** available via searchable and sortable filters. |

---

## 3. Core Rules & Exemptions Analyzed

1. **Rule 6 (Mandatory Declarations on Every Retail Package):**
   - Name and address of Manufacturer / Packer / Importer (`Rule 6(1)(a)`).
   - Common or generic name of the commodity (`Rule 6(1)(b)`).
   - Net quantity in standard SI units or number (`Rule 6(1)(c)`).
   - Month and year of manufacture/packing/import (`Rule 6(1)(d)` — *exact sub-clause numbering vs `6(1)(da)` Best Before to be cross-checked against consolidated DoCA PDF*).
   - Retail sale price / Maximum Retail Price (MRP) inclusive of all taxes (`Rule 6(1)(e)`).
   - Consumer care name, address, telephone number, and email address (`Rule 6(2)`).
   - E-commerce pre-purchase display obligations (`Rule 6(10)` & `Rule 6(10k)`).
   - Unit Sale Price (`Rule 6(11)`), exempt when MRP equals USP, and not mandatory for combination/group/multi-piece packages.
2. **Rule 26 (Exemptions):**
   - **Rule 26(a):** Exempts packages containing net weight or measure of **10 grams or 10 millilitres or less** (if sold by weight/measure) — **explicitly DOES NOT apply to tobacco, tobacco products, and pan masala**.
   - **Rule 26(f):** Garments/hosiery sold open/loose (exempt from individual pre-pack label, but must display manufacturer/importer/brand + country of origin, S/M/L/XL + cm/m size, MRP, and consumer care on product or e-commerce page).
   - **Rule 26(g):** Loose commodities ordered via e-commerce (exempt from standard pre-pack printing when essential identifiers are provided digitally/on delivery).
3. **Rule 18 & Physical Weight Verification:**
   - Governs retail sale price compliance and prohibits alteration/obliteration of MRP.
   - Maximum Permissible Error (MPE) tolerances for net quantity verification are defined in the Rules/Schedules (`Schedule I` / `Rule 19` — exact numeric MPE table is marked `PENDING_VERIFICATION` until extracted verbatim from the consolidated DoCA PDF).

---

## 4. Unresolved Legal Questions (For Phase 3/6 Sign-Off)

1. Exact consolidated text and sub-clause numbering of `Rule 6(1)(d)` vs `6(1)(da)` and `Rule 6(10)`–`(11)` from the latest consolidated DoCA PDF.
2. Exact G.S.R. number and effective date for the 2026 `Rule 6(10k)` e-commerce Country of Origin filter amendment.
3. Exact Maximum Permissible Error (MPE) tolerance table in `Rule 19` / `Schedule I` for physical weight verification (must be verified before enabling automated weight-shortage tolerance checks in Phase 8).
4. Exact Rule 26 clauses `(b)`–`(e)` (fast food/hotel, scheduled drugs, >50kg agricultural/industrial packages) to ensure V1.0 either handles them accurately or returns `Unable to Verify`.
