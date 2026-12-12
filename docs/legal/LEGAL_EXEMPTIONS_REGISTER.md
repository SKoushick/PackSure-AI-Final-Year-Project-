# PackSure AI — Legal Exemptions & Edge Cases Register (Phase 6A Final Closure)

**Rule:** An incomplete exemption register must never be treated as a complete exemption decision tree. If an exemption condition cannot be verified from captured package data, the engine must return `UNABLE_TO_VERIFY` or `MANUAL_REVIEW_REQUIRED`.

---

## 1. Chapter II Scope Exclusions (`Rule 3` — `VERIFIED`)

- **Rule 3(a):** Packages containing more than `25 kg` or `25 L` (except cement and fertilizers in `> 50 kg` bags).
- **Rule 3(b):** Packages meant for **Industrial Consumers** or **Institutional Consumers** who buy packaged commodities **directly from the manufacturer** for captive industrial/institutional use. *(Requires B2B direct-purchase evidence; cannot be inferred from retail shelf images.)*

---

## 2. Rule 26 Exemptions (`Rule 26(a)` – `Rule 26(g)`)

| Clause | Exemption Summary | Provisos / Exclusions | Verification Status |
|---|---|---|---|
| **Rule 26(a)** | Net weight/measure $\le 10\text{ g}$ or $\le 10\text{ ml}$ (when sold by weight/measure) | Excludes tobacco and tobacco products (`VERIFIED`). Pan masala exclusion (`G.S.R. 881(E)` dated 2 Dec 2025, reported eff. 1 Feb 2026) is `PENDING_VERIFICATION` until Gazette PDF inspected. | `VERIFIED` *(base rule)* / `PENDING_VERIFICATION` *(2025 proviso)* |
| **Rule 26(b)** | Fast food items packed by a restaurant or hotel and the like | Applies only to restaurant/hotel-packed fast food. | `VERIFIED` |
| **Rule 26(c)** | Scheduled & non-scheduled formulations under DPCO (Essential Commodities Act, 1955) | Medical devices declared as drugs are **not** exempt. | `VERIFIED` |
| **Rule 26(d)** | *(Formerly > 50 kg agricultural farm produce)* | Omitted by `G.S.R. 629(E)` (eff. `2018-01-01`). | `EXPIRED` |
| **Rule 26(e)** | Reportedly thread in coils sold to handloom weavers / trade-specific exemption | Exact consolidated text not yet inspected in DoCA PDF. | `PENDING_VERIFICATION` |
| **Rule 26(f)** | Garments / hosiery sold open/loose (`G.S.R. 722(E)` eff. `2024-01-01`) | Must still display manufacturer/importer/brand + country of origin, S/M/L/XL + cm/m size, MRP, consumer care. | `VERIFIED` |
| **Rule 26(g)** | Loose commodities ordered via e-commerce (`G.S.R. 722(E)` eff. `2024-01-01`) | Essential consumer identifiers provided digitally / on delivery. | `VERIFIED` |

---

## 3. Unit Sale Price Exemptions (`Rule 6(11)` — `VERIFIED`)

- Exempt when `MRP == USP` (e.g., 1 kg / 1 L / 1 m / 1 unit).
- Exempt for Combination, Group, and Multi-Piece packages (`G.S.R. 722(E)` eff. `2024-01-01`).

---

## 4. First Schedule Table-I MPE (`Rule 2(e)`, `Rule 22` — `VERIFIED`) & Fifth Schedule (`PENDING_VERIFICATION`)

| Declared Quantity ($g$ or $ml$) | Maximum Permissible Error (MPE) |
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

*(Single-package scale checks are advisory only. Statutory lot compliance under Rule 19 & Fifth Schedule sampling procedures remains `PENDING_VERIFICATION`.)*
