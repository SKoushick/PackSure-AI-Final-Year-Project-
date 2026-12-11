# PackSure AI — Implementation Gap Tracker

**Status Legend (Strict):**
`Completed and verified` | `Partially implemented` | `UI prototype only` | `Simulated` | `Not implemented` | `Blocked`

| Module | Existing Status | Required Status | Gap | Priority | Responsible Member |
|---|---|---|---|---|---|
| Mobile Design System & 3-Role UI Shell | Completed and verified | Completed and verified | Preserve existing React + TS + Vite UI; add Capacitor Android wrapper | P0 | Member 1 |
| Auth & Role-Based Access Control (RBAC) | Simulated | Completed and verified | Replace demo UI role switch with FastAPI JWT + bcrypt + server RBAC guards | P0 | Member 4 & Member 1 |
| Multi-Panel Camera Capture | Simulated | Completed and verified | Replace SVG artwork with Capacitor Camera / file upload & live panel checklist | P0 | Member 1 |
| Smart Camera Image Quality Gate (OpenCV) | Simulated | Completed and verified | Implement real OpenCV Laplacian blur, HSV glare, luminance & missing-panel IQA | P0 | Member 2 |
| Real OCR & Declaration Field Parser | Simulated | Completed and verified | Integrate PaddleOCR + geometric/regex parser returning real bboxes & confidences | P0 | Member 2 |
| Dataset Collection & Ground-Truth Annotation | Partially implemented | Completed and verified | Collection protocol, JSON schema & eval plan defined; physical SKU image capture (`160–240` SKUs) still pending | P0 | Member 2 & All |
| Legal Compliance Matrix (Gazette-Verified) | Partially implemented | Completed and verified | Core LM Act 2009 & 2017–2023 G.S.R. amendments verified; Rule 19 MPE table & 2026 `6(10k)` G.S.R. `PENDING_VERIFICATION` | P0 | Member 3 |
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
| Automated PDF Inspection Reports | Simulated | Completed and verified | Build ReportLab PDF generator with annotated evidence images & SHA-256 hash | P1 | Member 4 |
| AI/OCR & Legal Evaluation Benchmarks | Not implemented | Completed and verified | Implement CER, WER, Field P/R/F1, Compliance P/R/F1/FPR/FNR evaluation scripts | P0 | Member 2 & Member 3 |
| Android APK Build & Cloud/Docker Staging | Blocked | Completed and verified | Requires JDK/Android SDK (for APK) & Docker/cloud setup for FastAPI + Postgres | P1 | Member 4 & Member 1 |
