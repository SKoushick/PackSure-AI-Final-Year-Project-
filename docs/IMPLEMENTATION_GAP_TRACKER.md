# PackSure AI — Implementation Gap Tracker

**Status Legend (Strict):**
`Completed and verified` | `Partially implemented` | `UI prototype only` | `Simulated` | `Not implemented` | `Blocked`

| Module | Existing Status | Required Status | Gap | Priority | Responsible Member |
|---|---|---|---|---|---|
| Mobile Design System & 3-Role UI Shell (React Ref -> Flutter) | Partially implemented | Completed and verified | Phase 4C stabilized (`6/6` tests, `0` analyzer/Drift warnings, `app-debug.apk` built); physical Android USB device testing pending user phone connection | P0 | Member 1 |
| Auth & Local Access / Optional Cloud RBAC | Simulated | Completed and verified | Implement local PIN/biometrics + `flutter_secure_storage` + `local_roles` (SQLite) & optional FastAPI JWT RBAC | P0 | Member 1 & Member 4 |
| Multi-Panel Camera Capture | Partially implemented | Completed and verified | Real `camera` + `permission_handler` Front/Back/Side capture to app-private storage + `deletePanelImage()` + `16/16` automated tests + `app-debug.apk` built; physical USB phone sensor test pending | P0 | Member 1 |
| Smart Camera Image Quality Gate (OpenCV) | Partially implemented | Completed and verified | Pure-Dart `package:image` pixel-level IQA (Laplacian blur variance, luminance, glare %, resolution, orientation) + Step 3 override guard; physical lighting validation pending; OpenCV FFI optional later | P0 | Member 2 & Member 1 |
| Real On-Device OCR & Field Parser | Partially implemented | Completed and verified | Google ML Kit Text Recognition v2 (Latin + Devanagari native dependency; Tamil manual transcription fallback), 8-field deterministic extractor, Drift v3 (`ocr_confidence` + `field_extraction_confidence`), `OcrReviewPanel` & `24/24` tests pass; physical Android ML Kit & held-out SKU benchmark pending | P0 | Member 2 & Member 1 |
| Dataset Collection & Ground-Truth Annotation | Partially implemented | Completed and verified | Collection protocol, JSON schema & eval plan defined; physical SKU image capture (`160–240` SKUs) still pending | P0 | Member 2 & All |
| Legal Compliance Matrix (Gazette-Verified) | Partially implemented | Completed and verified | Phase 6A verified Principal 2011 Rules, `G.S.R. 629(E)`, `779(E)`, `722(E)`, `881(E)` (2 Dec 2025, eff. 1 Feb 2026), `312(E)` (Rule 6(10A) eff. 1 Jul 2027), Rule 3, Rule 7–8, Rule 22 + First Schedule Table-I; `G.S.R. 418(E)`, `826(E)`, `6(1)(da)`, `26(e)` & Fifth Schedule remain `PENDING_VERIFICATION` | P0 | Member 3 |
| Legal Rule Version Engine & Temporal Resolver | Partially implemented | Completed and verified | Phase 3 DB/JSON design complete (`legal_rule_versions`, `inspection_snapshots`); Python engine implementation pending Phase 6 | P0 | Member 3 & Member 4 |
| Context-Aware Validation & Dynamic Rule 26 | Partially implemented | Completed and verified | Evaluate category, pkg type, qty, channel, date & verified Rule 26 predicates | P0 | Member 3 |
| Immutable Inspection Snapshots (SHA-256) | Partially implemented | Completed and verified | Persist frozen rule JSON + OCR payload + SHA-256 hash in PostgreSQL | P0 | Member 3 & Member 4 |
| Inspector 7-Step Workflow & Override Audit | Partially implemented | Completed and verified | Wire all 7 steps to FastAPI; enforce mandatory override reason & DB audit logs | P0 | Member 1 & Member 4 |
| Physical Weight Verification | Partially implemented | Completed and verified | Persist scale reading, photo & verified permissible error check in PostgreSQL | P1 | Member 1 & Member 4 |
| Shared Customer ↔ Inspector Complaints | Partially implemented | Completed and verified | Move from `localStorage` to PostgreSQL shared `complaints` table + status sync | P0 | Member 4 & Member 1 |
| Customer Verification, Compare & EN/HI/TA | Partially implemented | Completed and verified | Connect Scan/Verify to real OCR API; keep corrections tagged `UNVERIFIED` | P1 | Member 1 & Member 2 |
| Seller Pre-Print & Online Listing Check | Partially implemented | Completed and verified | Connect Seller draft artwork/listing to real OCR + Rule Engine with advisory banner | P1 | Member 1 & Member 3 |
| Offline-First Storage & Idempotent Sync | Partially implemented | Completed and verified | Migrate from `localStorage` to Capacitor SQLite / IndexedDB + `Idempotency-Key` API | P0 | Member 1 & Member 4 |
| Risk-Based Prioritization & Repeat Offenders | Partially implemented | Completed and verified | Implement transparent 5-factor `RiskScore` & verified-only repeat-offender query | P1 | Member 4 & Member 3 |
| Automated PDF Inspection Reports | Partially implemented | Completed and verified | Offline `pdf` (`3.13.1`) generator with bundled Noto Sans (EN/HI/TA), embedded images, 7 sections, Drift v4 (`pdf_sha256` + `snapshot_id`), non-overwrite regeneration & `27/27` tests pass; physical device viewer/share check pending | P1 | Member 1 & Member 4 |
| AI/OCR & Legal Evaluation Benchmarks | Not implemented | Completed and verified | Implement CER, WER, Field P/R/F1, Compliance P/R/F1/FPR/FNR evaluation scripts | P0 | Member 2 & Member 3 |
| Android APK Build & Cloud/Docker Staging | Blocked | Completed and verified | Requires JDK/Android SDK (for APK) & Docker/cloud setup for FastAPI + Postgres | P1 | Member 4 & Member 1 |
