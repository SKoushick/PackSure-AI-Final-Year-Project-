# PackSure AI — Inspection PDF Report Format

**Format:** A4 (`595.28 × 841.89 pt`), Multi-Page Binary PDF (`%PDF-1.x`)  
**Fonts:** `NotoSans-Regular` with `NotoSansDevanagari-Regular` and `NotoSansTamil-Regular` fallbacks.

---

## Report Sections

1. **Section 1 — Report Identification:** Report title, unique Report ID, Report status (`FINALIZED` / `REGENERATED`), Inspection ID, Inspection Code, Generated timestamp (UTC), Application version (`1.0.0+1`).
2. **Section 2 — Inspection Details:** Local inspector identity (`fullName`, `inspectorId`, local role), inspection reference date, product name, category, package type, sale channel, extracted manufacturer/packer/importer (when present), and recorded location (only if linked to a complaint with location).
3. **Section 3 — Package Evidence:** Scaled Front, Back, and Side package images (or missing/corrupt fallback), IQA status, blur/luminance/glare metrics, and capture timestamps.
4. **Section 4 — OCR Extraction & Declarations:** Table of field names, original OCR values, inspector-corrected/manual values (`[Manual]`), extraction status, source image panel, OCR confidence (`N/A` when not supplied), and origin tier.
5. **Section 5 — Legal Validation:** Table of rule code, version tag, verification status (`DEMO_UNVERIFIED` / `VERIFIED`), validation status, and explanation.
6. **Section 6 — Inspector Review, Weight & Audit Trail:** Weight verification entries (declared vs measured weight, scale ID, timestamp), inspector decisions and quality override rationales, and recorded `AuditLogs`.
7. **Section 7 — Final Outcome & Cryptographic Integrity:** Explicit final status (`COMPLIANT`, `POTENTIAL_NON_COMPLIANCE`, `EXEMPT`, `UNABLE_TO_VERIFY`, `MANUAL_REVIEW_REQUIRED`), Snapshot Reference ID, Inspection Snapshot SHA-256, Rule Bundle Version, and PDF integrity note distinguishing Snapshot SHA-256 from PDF File SHA-256.
