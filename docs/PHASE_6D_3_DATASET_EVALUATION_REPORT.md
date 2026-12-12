# PackSure AI — Phase 6D-3B Real Product Dataset Evaluation Report

**Date:** 12 December 2026  
**Status:** Dataset Gap Documented (`0` Real Annotated Product Images Present)

---

## 1. Dataset Availability Check

- Inspected `docs/DATASET_COLLECTION_PROTOCOL.md`, `docs/DATASET_ANNOTATION_SCHEMA.md`, and `docs/DATASET_EVALUATION_PLAN.md`.
- Scanned the repository for real product images (`*.jpg`, `*.jpeg`, `*.png`, `*.webp` outside build/dependency directories): **`0` annotated product images exist**.
- **Scientific Integrity Statement:** Per project rules, no OCR CER/WER, Field Precision/Recall/F1, IQA rejection rate, or real-world legal validation accuracy metrics are claimed or fabricated. All numeric targets in `DATASET_EVALUATION_PLAN.md` remain **`TBD`**.

---

## 2. Prepared Evaluation Workflow & Collection Checklist

When physical SKU photos are captured on an Android device, execute evaluation as follows:

1. **Category Coverage (Target: 165–215 SKUs across 6 categories + negative IQA + pre-print controls):**
   - [ ] Biscuits and snacks (35–45 SKUs)
   - [ ] Beverages (25–35 SKUs)
   - [ ] Dairy products (25–35 SKUs)
   - [ ] Edible oils (25–30 SKUs)
   - [ ] Spices & masalas (25–35 SKUs, incl. `<= 10 g` Rule 26(a) boundary packs)
   - [ ] Packaged staples & others (25–35 SKUs)
2. **Leakage-Free Brand / SKU-Family Splitting:**
   - Group all `FRONT`, `BACK`, and `SIDE` photos by `brand_slug + product_line` before splitting `70%` dev / `15%` validation / `15%` held-out test. Never place near-identical pack photos in both train/dev and test sets.
3. **Ground-Truth Annotation (`dataset/annotations/<sku_id>.json`):**
   - Annotate `manufacturer`, `product_name`, `net_qty`, `mrp`, `mfg_date`, `best_before`, `consumer_care`, `country_of_origin`, `image_quality_label`, and `legal_ground_truth`.
4. **Metrics to Measure Once Dataset Exists:**
   - OCR CER / WER, Field-level Precision / Recall / F1, OCR confidence calibration, manual review frequency, IQA reject accuracy, and Legal Compliance Precision / Recall / F1 / FPR / FNR.
