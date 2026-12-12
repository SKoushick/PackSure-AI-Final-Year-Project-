# PackSure AI — OCR Field Extraction & Review Design

**Modules:**
- `mobile/lib/features/ocr/domain/ocr_models.dart`
- `mobile/lib/features/ocr/domain/ocr_engine.dart`
- `mobile/lib/features/ocr/domain/declaration_field_extractor.dart`
- `mobile/lib/features/ocr/domain/inspection_ocr_service.dart`
- `mobile/lib/features/inspector/presentation/ocr_review_panel.dart`

---

## 1. Candidate Field Extraction

`DeclarationFieldExtractor` deterministically parses `OcrTextBlock` / `OcrTextLine` outputs across all captured panel images (`FRONT`, `BACK`, `SIDE`) for 8 Legal Metrology fields:
1. `manufacturer` — Manufacturer / packer / importer name & address (supports English anchors `Mfg. by`, `Manufactured by`, `Packed by`, `Imported by` and Hindi `निर्माता`, `पैकर`, `आयातक`, plus address/PIN continuation).
2. `product_name` — Common / generic product name (anchored or front-panel heuristic).
3. `net_qty` — Net quantity & unit (normalizes `gm`/`gms`/`grams`/`ग्राम` → `g`, `किग्रा` → `kg`, `मिली` → `ml`, `ltr`/`लीटर` → `L`).
4. `mrp` — Maximum Retail Price (`MRP`, `M.R.P.`, `₹`, `Rs.`, `अधिकतम खुदरा मूल्य`).
5. `mfg_date` — Manufacturing / packing date (`PKD`, `MFD`, `Mfg. Date`, `निर्माण तिथि`).
6. `best_before` — Best-before / use-by (`Best Before`, `Use By`, `EXP`, `सर्वोत्तम उपयोग`).
7. `consumer_care` — Consumer-care helpline / email (`Consumer Care`, `1800-...`, email, `उपभोक्ता सेवा`).
8. `country_of_origin` — Country of origin (`Country of Origin`, `Made in`, `उत्पत्ति का देश`).

---

## 2. Confidence Separation & Legal Safeguards

- **OCR Confidence (`ocrConfidence`):** Taken directly from ML Kit `TextLine.confidence * 100`. Remains `null` if unavailable — never fabricated.
- **Field Extraction Confidence (`fieldExtractionConfidence`):** Deterministic regex/anchor match score (`90–95` for anchored match, `65–76` for heuristic match, `0` for missing).
- **Status Assignment:**
  - `UNSUPPORTED_SCRIPT` — Tamil mode selected.
  - `UNABLE_TO_EXTRACT` — No text matched; value stays empty (`""`).
  - `LOW_CONFIDENCE` — `ocrConfidence < 75.0` or `fieldExtractionConfidence < 70.0`.
  - `MANUAL_REVIEW_REQUIRED` — `ocrConfidence == null` or heuristic match.
  - `HIGH_CONFIDENCE` — `ocrConfidence >= 75.0` and `fieldExtractionConfidence >= 85.0`.
- **Non-Violation Guarantee:** `evaluateDeclarationField()` in `local_validation_helpers.dart` maps `UNABLE_TO_EXTRACT`, `UNSUPPORTED_SCRIPT`, and `INSPECTOR_UNREADABLE` to `UNABLE_TO_VERIFY` — OCR uncertainty never becomes `POTENTIAL_NON_COMPLIANCE`.

---

## 3. Inspector Review Controls

`OcrReviewPanel` displays captured panel images with bounding-box overlays (`CustomPainter`), raw OCR text, original OCR value alongside inspector-reviewed value, and per-field actions:
- **Accept** (`INSPECTOR_CONFIRMED`)
- **Edit / Transcribe** (`USER_CORRECTION`)
- **Unreadable** (`INSPECTOR_UNREADABLE`)
- **Not Present** (`INSPECTOR_NOT_PRESENT`)
- **Retake** (navigates back to Step 2 camera capture for that panel)
