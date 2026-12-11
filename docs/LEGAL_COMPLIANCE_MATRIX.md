# PackSure AI (SIH26034) — Legal Compliance Matrix

**Verification Status Legend:**
- `VERIFIED_OFFICIAL`: Confirmed against official DoCA / PIB / IndiaCode primary sources.
- `PENDING_VERIFICATION`: Structure/summary known, but exact statutory wording/table must be verified from the consolidated DoCA Gazette PDF before Phase 6 coding.
- `DEMO_ONLY`: Legacy prototype sample data (`src/data/mockData.ts`) — **must be replaced** in Phase 6.

| Rule / Clause | Requirement Summary | Source & Gazette Ref | Effective Date | Applicability Conditions | Exemptions & Exceptions | Verification Status |
|---|---|---|---|---|---|---|
| **LM Act 2009, Sec. 3–5, 33–38** | Standard SI units; mandatory declarations on pre-packaged commodities | IndiaCode (Act No. 1 of 2010) | `2011-04-01` | All pre-packaged commodities sold/distributed in India | Statutory exclusions in Act & Rule 26 | `VERIFIED_OFFICIAL` |
| **Rule 6(1)(a)** | Name & complete address of Manufacturer / Packer / Importer | LM (PC) Rules, 2011 (DoCA) | `2011-04-01` | All retail pre-packaged commodities | Rule 26 exemptions; 2022 QR relaxation for electronics (`G.S.R. 577(E)`) | `VERIFIED_OFFICIAL` |
| **Rule 6(1)(b)** | Common or generic name of the commodity | LM (PC) Rules, 2011 (DoCA) | `2011-04-01` | All retail pre-packaged commodities | Rule 26 exemptions | `VERIFIED_OFFICIAL` |
| **Rule 6(1)(c)** | Net quantity in standard SI unit (`g`, `kg`, `ml`, `L`, `m`, `cm`) or exact count (`piece/pair/set`) | `G.S.R. 779(E)` (2021) + LM (PC) Rules, 2011 | `2011-04-01` (Count clarity: `2022-10-01`) | All retail pre-packaged commodities | Rule 26(a) `<= 10g/10ml` (except tobacco/pan masala) | `VERIFIED_OFFICIAL` |
| **Rule 6(1)(d) & Best Before** | Month & year of manufacture/packing/import; "Best Before / Use By" where perishable | `G.S.R. 629(E)` (2017) + LM (PC) Rules, 2011 | `2018-01-01` | Commodities that may become unfit for human consumption / standard retail packs | Electronic spare parts serviced under warranty (`2023` rules) | `PENDING_VERIFICATION` *(exact sub-clause numbering)* |
| **Rule 6(1)(e) / Rule 18** | Maximum Retail Price (MRP) inclusive of all taxes; dual MRP prohibited | `G.S.R. 629(E)` (2017) + LM (PC) Rules, 2011 | `2018-01-01` | All retail sale pre-packaged commodities | Rule 26 exemptions | `VERIFIED_OFFICIAL` |
| **Rule 6(2)** | Consumer care name, address, telephone number & email address | LM (PC) Rules, 2011 (DoCA) | `2011-04-01` | All retail pre-packaged commodities | Rule 26 exemptions | `VERIFIED_OFFICIAL` |
| **Rule 6(10) & 6(10k)** | Mandatory e-commerce pre-purchase declarations; searchable/sortable Country of Origin filter for imports | `G.S.R. 629(E)` (2017); 2026 Amendment | `2018-01-01` (`6(10k)`: 2026) | Sale Channel = `ONLINE` (e-commerce entities) | Rule 26(g) loose e-commerce commodities | `VERIFIED_OFFICIAL` (`6(10k)` G.S.R. `PENDING_VERIFICATION`) |
| **Rule 6(11) Unit Sale Price** | Unit Sale Price (2 decimals: per g/kg, ml/L, cm/m, or unit) | `G.S.R. 779(E)` (2021); `G.S.R. 722(E)` (2023) | `2022-10-01` (Clarified `2024-01-01`) | Retail pre-packaged commodities | Exempt if `MRP == USP`; not mandatory for combination, group, or multi-piece packages | `VERIFIED_OFFICIAL` |
| **Rule 5 & Schedule II (Omitted)** | Removal of mandatory standard pack sizes | `G.S.R. 779(E)` (2021) | `2022-10-01` | Previously restricted commodities | Omitted entirely | `VERIFIED_OFFICIAL` |
| **Rule 26(a)** | Exemption for packages `<= 10 g` or `<= 10 ml` | LM (PC) Rules, 2011 (DoCA) | `2011-04-01` | Packages sold by weight or measure `<= 10g / 10ml` | **Does NOT apply to tobacco, tobacco products, and pan masala** | `VERIFIED_OFFICIAL` |
| **Rule 26(f) & 26(g)** | Open/loose garments & hosiery; loose commodities ordered via e-commerce | `G.S.R. 722(E)` (2023) & earlier amendments | `2024-01-01` | Open garments / loose online orders | Must still show key identifiers (sizes in S-XXXL + cm/m, MRP, care) | `VERIFIED_OFFICIAL` *(summary; exact text `PENDING_VERIFICATION`)* |
| **Rule 19 / Schedule I (MPE)** | Maximum Permissible Error tolerances for physical net-weight verification | LM (PC) Rules, 2011 | `2011-04-01` | Post-label physical weight verification | Varies by declared quantity slab | `PENDING_VERIFICATION` |
| **Legacy Prototype `LEGAL_RULES_DEMO`** | Sample rules in `src/data/mockData.ts` | Prototype only | Synthetic (`2024-04-01`) | Prototype UI demonstration | Marked `isDemoSample: true` | `DEMO_ONLY` |
