# PackSure AI — Technical Architecture & Team Responsibility Matrix

**Phase:** Phase 1 Architecture Recommendation  
**Decision:** Preserve React + TypeScript + Vite Frontend and wrap with **Ionic Capacitor** (Option 1), backed by **Python FastAPI + PostgreSQL 16 + OpenCV/PaddleOCR + ReportLab**.

---

## 1. Client Architecture Decision (React/Capacitor vs. Flutter)

| Option | Rationale | Verdict |
|---|---|---|
| **Option 1: Evolve Existing React + TS + Vite + Capacitor** | Preserves all audited 3-role UI flows, `0` console errors, `0` overflow across 4 viewports, and Vitest/Playwright setup; Capacitor provides native Android Camera, SQLite, Geolocation, and Network plugins without a 3–4 week UI rewrite. | **RECOMMENDED PRIMARY PATH** |
| **Option 2: Full Rebuild in Flutter** | Discards audited React UI and delays backend/AI integration by 3–4 weeks. | Not recommended on 12-week timeline |

---

## 2. Four-Tier System Architecture

1. **Client Layer (Mobile-First):**
   - React + TypeScript + Vite + CSS (`tokens.css`) + i18next (`EN/HI/TA`)
   - Ionic Capacitor Android APK + PWA fallback
   - Offline storage: Capacitor SQLite (Android) / IndexedDB via Dexie.js (web fallback)
2. **Application & API Layer (FastAPI, Python 3.12):**
   - RESTful JSON + Multipart endpoints under `/api/v1/`
   - JWT Access/Refresh Auth + bcrypt + Role-Based Access Control (`INSPECTOR`, `CUSTOMER`, `SELLER`)
   - Pydantic v2 request/response validation + `Idempotency-Key` offline sync middleware
   - Risk Prioritization Engine (transparent 5-factor advisory formula) & ReportLab PDF generator
3. **Intelligence & Legal Layer (Python):**
   - **CV & IQA Pipeline:** `opencv-python-headless`, `numpy`, `Pillow` (Laplacian blur, HSV glare, YCrCb luminance, CLAHE/deskew preprocessing)
   - **OCR Engine:** `PaddleOCR` returning word polygons, text, and confidence scores + regex/layout Declaration Field Parser
   - **Legal Rule Version Engine:** Temporal resolver (`effective_from <= ref_date AND (effective_to IS NULL OR effective_to >= ref_date)`), dynamic Rule 26 exemption evaluator, and `SHA-256` immutable snapshot serializer
4. **Persistence & Media Layer:**
   - **PostgreSQL 16** (SQLAlchemy 2.0 + Alembic migrations) with normalized relational + `JSONB` schema (`users`, `inspections`, `inspection_snapshots`, `rule_versions`, `violation_reviews`, `complaints`, `evidence_media`, `seller_checks`, `audit_logs`)
   - **Object Storage:** MinIO (local dev) / Cloudflare R2 or Supabase Storage (staging) for panel images, annotated evidence, and ReportLab PDFs
   - **Legal Source Repo:** Gazette-verified JSON rules (`legal_data/verified_rules_v1.json`)

---

## 3. Four-Member Responsibility Matrix (Contract-First Parallel Model)

| Member | Primary Domain | Owned Modules & Deliverables | Key Dependencies |
|---|---|---|---|
| **Member 1** *(Mobile Application Developer)* | React, TypeScript, Capacitor, Offline Storage, API Wiring | `mobile/` Capacitor config, SQLite/IndexedDB offline store, live Camera + bbox overlay, API client, Inspector/Customer/Seller UI wiring, EN/HI/TA i18n, APK build | Depends on Member 4 OpenAPI contracts (`/api/v1/*`) & Member 2 IQA/OCR JSON schema |
| **Member 2** *(AI & Computer Vision Developer)* | OpenCV IQA, PaddleOCR, Field Parser, Dataset & Eval | `ai_engine/` (`iqa.py`, `preprocess.py`, `ocr_runner.py`, `field_parser.py`, `evaluate_ocr.py`), 160–240 SKU dataset + ground-truth annotations, CER/WER/F1 evaluation | Depends on Member 3 exact mandatory declaration fields & Member 1 image capture standards |
| **Member 3** *(Legal Research & Rule Engine Developer)* | Legal Metrology Compliance Matrix, Temporal Rule Engine | `legal_data/compliance_matrix.csv`, `verified_rules_v1.json`, `rule_engine/` (`version_resolver.py`, `exemptions.py`, `validator.py`, `snapshot.py`), 50+ Pytest legal edge cases | Depends on Member 2 parsed field schema & Member 4 `rule_versions` / `inspection_snapshots` DB tables |
| **Member 4** *(Backend, Database & DevOps Developer)* | FastAPI, PostgreSQL, Auth/RBAC, Sync, PDF, Deployment | `backend/` (`main.py`, `auth/`, `routers/`, `models/`, `services/pdf_report.py`, `services/risk_engine.py`), Alembic migrations, Docker Compose, staging deployment | Depends on Member 3 rule/risk schemas & Member 2 Python OCR module interface |

*Shared Responsibility:* All 4 members contribute 40–60 photographed SKUs during Weeks 2–3 following Member 2's capture protocol, and sync weekly on `develop` branch.
