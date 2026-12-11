# PackSure AI (SIH26034) — Dataset Collection Protocol

**Owner:** Member 2 (AI & Computer Vision) + All 4 Members (Capture)  
**Current Collected Count:** `0` real images collected yet (Protocol defined in Phase 2; no fabricated dataset sizes).

---

## 1. Commodity Categories & Proposed Target Volumes

To ensure coverage across curved, glossy, matte, and small-pack Indian retail formats:

| Category | Proposed Target SKUs | Key Visual & Legal Edge Cases |
|---|---|---|
| **Biscuits & Snacks** | 35–45 SKUs *(Proposed)* | Glossy metallized pouches, curved surfaces, small-font MRP/dates, multi-piece packs |
| **Beverages** | 25–35 SKUs *(Proposed)* | Cylindrical bottle curvature, specular glare, `ml`/`L` net quantity units |
| **Dairy Products** | 25–35 SKUs *(Proposed)* | Cold-chain condensation, short shelf-life / Best Before dates, pouches & tubs |
| **Edible Oils** | 25–30 SKUs *(Proposed)* | Dual weight/volume declarations (e.g., `1 L / 910 g`), pouches & jerry cans |
| **Spices & Masalas** | 25–35 SKUs *(Proposed)* | Small sachets (`<= 10g` Rule 26(a) boundary), dense multilingual text |
| **Household / Personal Staples & Others** | 25–35 SKUs *(Proposed)* | Soaps, detergents, toothpaste cartons; imported goods (Country of Origin check) |
| **Negative Quality Set (IQA)** | 40–60 Images *(Proposed)* | Intentional motion blur, flash glare, low light, cropped/missing panels |
| **Controlled Non-Compliant / Pre-Print** | 30–40 Labels *(Proposed)* | Controlled edited drafts with omitted MRP, Net Qty, or Consumer Care to test Recall |

---

## 2. Multi-Panel Capture Rules

1. **Minimum 3 Panels per SKU:** `FRONT` (brand & product name), `BACK` (principal declarations: MRP, Net Qty, Manufacturer, Consumer Care, Dates), and `SIDE` (batch/care/barcode crop where present).
2. **Resolution & Lighting:** Minimum `1080p` (`1920 × 1080` or smartphone rear camera native), natural or indoor retail lighting.
3. **Directory Naming:** `dataset/raw/<category>/<brand_slug>_<sku_id>/<panel>_<seq>.jpg`
4. **Privacy & Ethics:** Photograph only publicly sold retail packaging. Do **not** capture store staff faces, customer PII, or proprietary internal vendor invoices.

---

## 3. Data-Leakage-Free Splitting Strategy

- **Brand + SKU Family Grouping:** Splits (`70%` Development/Calibration, `15%` Validation, `15%` Held-Out Test) **must** be grouped by `brand_slug + product_line`.
- **Strict Invariant:** Images of the same SKU or same packaging template must **never** appear in both Validation and Held-Out Test sets.
- **Test Set Isolation:** The Held-Out Test Set (`15%`) is locked until Phase 9 evaluation and never used for regex/parser tuning.
