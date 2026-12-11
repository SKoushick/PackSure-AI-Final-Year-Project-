# PackSure AI — Legal Exemptions & Edge Cases Register (Phase 6A)

**Rule:** Never convert a category-specific or channel-specific exemption into a universal rule. If applicability conditions cannot be verified from package context, return `UNABLE_TO_VERIFY` or `MANUAL_REVIEW_REQUIRED`.

---

## 1. Chapter II Scope Exclusions (Rule 3)

- **Rule 3(a) — Bulk Packages (`> 25 kg` or `> 25 L`):** Chapter II retail declarations do not apply to packages exceeding `25 kg` or `25 L` (subject to specific exceptions such as cement and fertilizers in `> 50 kg` bags).
- **Rule 3(b) — Industrial & Institutional Consumers:** Chapter II does not apply to packages meant for:
  - **Industrial Consumers:** Consumers who buy packaged commodities **directly from the manufacturer** for use by that industry.
  - **Institutional Consumers:** Service institutions (transportation, airways, railways, hotels, hospitals, etc.) who buy packaged commodities **directly from the manufacturer** for use by that institution.
- **Verification Status:** `VERIFIED` (requires supply-chain B2B direct-purchase evidence; cannot be inferred from package photo alone).

---

## 2. Rule 26 Exemptions (`Rule 26(a)` – `Rule 26(g)`)

| Clause | Exemption Summary | Exclusions / Provisos | Effective / Amendment History | Status |
|---|---|---|---|---|
| **Rule 26(a)** | Packages with net weight/measure $\le 10\text{ g}$ or $\le 10\text{ ml}$ (when sold by weight/measure) | **Does NOT apply** to **tobacco, tobacco products**, and **pan masala** (`G.S.R. 881(E)` dated 2 Dec 2025, effective **1 Feb 2026**) | Principal 2011; amended `G.S.R. 881(E)` | `VERIFIED` |
| **Rule 26(b)** | Fast food items packed by a restaurant or hotel and the like | Applies only to restaurant/hotel-packed fast food | Principal 2011 | `VERIFIED` |
| **Rule 26(c)** | Scheduled & non-scheduled formulations covered under DPCO (Essential Commodities Act, 1955) | **No exemption** for **medical devices** declared as drugs | Principal 2011 | `VERIFIED` |
| **Rule 26(d)** | *(Formerly > 50 kg agricultural farm produce)* | **Omitted** by `G.S.R. 629(E)` | Omitted eff. `2018-01-01` | `EXPIRED` / Omitted |
| **Rule 26(e)** | *(Sub-clause (e) cross-reference in consolidated text)* | Verify exact consolidated text & any subsequent omission/amendment | `PENDING_VERIFICATION` | `PENDING_VERIFICATION` |
| **Rule 26(f)** | Garments / hosiery sold open/loose | Must still display manufacturer/importer/brand + country of origin, S/M/L/XL + cm/m size, MRP, consumer care | `G.S.R. 722(E)` eff. `2024-01-01` | `VERIFIED` |
| **Rule 26(g)** | Loose commodities ordered through e-commerce | Essential consumer identifiers must be provided digitally / on delivery | `G.S.R. 722(E)` eff. `2024-01-01` | `VERIFIED` |

---

## 3. Unit Sale Price Exemptions (Rule 6(11))

- **MRP == Net Quantity Unit (1 kg / 1 L / 1 m / 1 unit):** USP equals MRP, so separate USP declaration is not required.
- **Combination, Group, and Multi-Piece Packages (`G.S.R. 722(E)` eff. `2024-01-01`):** Exempt from mandatory USP declaration.

---

## 4. First Schedule — Maximum Permissible Error (MPE) Table-I (`Rule 2(e)`, `Rule 22`)

| Declared Quantity ($g$ or $ml$) | MPE in Deficiency / Excess |
|---|---|
| Up to 50 | `9%` |
| 50 to 100 | `4.5 g` or `ml` |
| 100 to 200 | `4.5%` |
| 200 to 300 | `9 g` or `ml` |
| 300 to 500 | `3%` |
| 500 to 1,000 | `15 g` or `ml` |
| 1,000 to 10,000 | `1.5%` |
| 10,000 to 15,000 | `150 g` or `ml` |
| More than 15,000 | `1.0%` |

*(Rounding: nearest $0.1\text{ g/ml}$ for $\le 1000\text{ g/ml}$; next whole $\text{g/ml}$ for $> 1000\text{ g/ml}$. Single-package weight readings in PackSure AI are advisory only; statutory lot compliance requires Fifth Schedule sampling.)*
