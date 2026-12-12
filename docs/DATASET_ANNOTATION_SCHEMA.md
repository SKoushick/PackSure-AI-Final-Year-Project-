# PackSure AI (SIH26034) — Ground-Truth Dataset Annotation Schema

**Owner:** Member 2 (AI & Computer Vision) & Member 3 (Legal Ground Truth)  
**Format:** One UTF-8 JSON file per SKU (`dataset/annotations/<sku_id>.json`).

---

## 1. JSON Schema Specification

```json
{
  "sku_id": "biscuits_harvestbite_001",
  "brand_slug": "harvestbite",
  "category": "Biscuits",
  "package_type": "Pre-packed Retail Pouch",
  "sale_channel": "RETAIL",
  "split": "train | val | test",
  "panels": [
    {
      "panel_type": "BACK",
      "image_path": "dataset/raw/biscuits/harvestbite_001/back_01.jpg",
      "image_quality_label": "PASS | BLUR | GLARE | LOW_LIGHT | CROPPED | MISSING",
      "ocr_blocks": [
        {
          "field_key": "mrp | net_qty | mfg_date | best_before | manufacturer | consumer_care | country_of_origin | usp | barcode_gtin | other",
          "ground_truth_text": "M.R.P. ₹45.00 (Incl. of all taxes)",
          "normalized_value": "45.00",
          "bbox_xyxy": [120, 410, 540, 465],
          "confidence_reference": "HUMAN_CLEAR | HUMAN_PARTIAL | HUMAN_ILLEGIBLE"
        }
      ]
    }
  ],
  "legal_ground_truth": {
    "reference_date": "2026-10-01",
    "rule_26a_exempt": false,
    "expected_overall_status": "COMPLIANT | POTENTIAL_VIOLATION | UNABLE_TO_VERIFY",
    "expected_violations": [
      {
        "rule_clause": "LM-PCR-2011-R6(1)(c)",
        "reason": "Non-standard unit 'gm' printed instead of 'g'"
      }
    ]
  },
  "annotator_id": "member_2",
  "legal_reviewer_id": "member_3",
  "iaa_verified": false
}
```

---

## 2. Quality & Inter-Annotator Agreement (IAA) Rules

1. **Confidence Reference:** Annotators must label `HUMAN_ILLEGIBLE` if a human cannot read the field—these samples verify that the system returns `Unable to Verify` rather than a false violation.
2. **Legal Review:** Member 3 reviews 100% of `legal_ground_truth` labels against `docs/LEGAL_COMPLIANCE_MATRIX.md`.
3. **IAA Audit:** A second team member independently re-annotates a random `20%` sample; target Inter-Annotator Agreement is `>= 95%` *(Proposed)*.
