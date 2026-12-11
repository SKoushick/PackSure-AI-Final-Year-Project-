# PackSure AI — 11-Phase Implementation Roadmap & Testing Baseline

**Planning Horizon:** Configurable 12-Week Execution Baseline (Adjustable to University Calendar)

---

## 1. Phase-by-Phase Execution Plan & Dependencies

| Phase | Weeks | Core Objectives | Key Dependencies | Exit Criteria |
|---|---|---|---|---|
| **Phase 1 — Audit & Scope Freeze** | W1 | Verify baseline, reconcile Audit 1/2/P0, freeze V1.0 SRS, assign 4-member roles, initialize Git | Existing React prototype | 5 Phase-1 docs signed off; `12/12` baseline tests + `tsc -b` + `vite build` green |
| **Phase 2 — Legal Research & Dataset** | W2–W3 | Extract Gazette-verified LM (PC) Rules 2011 + amendments; collect & annotate 160–240 multi-panel SKUs (brand-grouped 70/15/15 split) | Phase 1 Scope Freeze | `verified_rules_v1.json` (0 demo rules); 20% IAA `>= 95%`; `Dataset_Card.md` complete |
| **Phase 3 — Architecture & DB/API Contracts** | W3 | Finalize PostgreSQL 16 ER schema (Alembic 001), freeze OpenAPI 3.1 contracts (`openapi.yaml`), offline sync protocol | Phase 1 SRS + Phase 2 Matrix | Alembic DDL runs cleanly; all 4 members sign off on frozen JSON/API contracts |
| **Phase 4 — Mobile App Evolution (Capacitor)** | W4–W8 | Configure Capacitor Android APK, SQLite/IndexedDB offline store, live camera + bbox overlay, API hooks across all 3 roles + EN/HI/TA | Phase 3 API contracts | `0` data loss on refresh/role switch; `0` overflow across 4 viewports; APK builds |
| **Phase 5 — CV Image Quality & Real OCR** | W4–W6 | Implement OpenCV IQA gate (blur, glare, brightness, missing panel), CLAHE/deskew, PaddleOCR, Declaration Field Parser | Phase 2 Dataset + Phase 3 OCR JSON contract | IQA rejects blurry/glare images without flagging legal violations; PaddleOCR extracts real bboxes |
| **Phase 6 — Legal Rule Version Engine** | W4–W6 | Implement Python temporal resolver, dynamic Rule 26 evaluator, Context-Aware validator, SHA-256 immutable snapshot serializer | Phase 2 Verified Matrix + Phase 3 schemas | `>= 50` parameterized Pytest legal edge cases pass; historical date replay verified |
| **Phase 7 — FastAPI Backend & Persistence** | W4–W7 | Implement JWT Auth + RBAC, Inspection/Complaint/Seller/OCR/Rule APIs, PostgreSQL persistence, idempotent Offline Sync | Phase 3 ER + Phase 5 OCR + Phase 6 Rules | Customer complaint appears in Inspector API; duplicate sync creates `0` duplicates; RBAC returns `403` |
| **Phase 8 — Advanced Features** | W8 | Implement transparent 5-factor Risk Engine, verified repeat-offender query, Customer Compare, Seller Insights, ReportLab PDF | Phase 4 Mobile + Phase 7 Backend | PDF generates with evidence image + SHA-256 hash; Risk formula explains all 5 weights |
| **Phase 9 — Comprehensive QA & Eval** | W9 | Run Unit, API, E2E Playwright, Security RBAC, Offline Airplane-Mode tests; measure CER/WER/Field F1/Compliance F1 on held-out Test Set | Phases 4–8 feature complete | `100%` critical/high bugs closed; actual metrics recorded in `Model_Evaluation_Report.md` |
| **Phase 10 — Deployment & Hardening** | W10 | Dockerize FastAPI + PaddleOCR, provision PostgreSQL & R2/MinIO, deploy staging HTTPS, build signed APK + offline Docker fallback | Phase 9 QA sign-off | Live `/health` green; physical Android APK tested over 4G + local Docker demo fallback |
| **Phase 11 — Documentation & Viva Demo** | W11–W12 | Finalize 25 project artifacts, GitHub README, 5-min & 12-min demo scripts with 4 physical SKUs, backup video, mock vivas | Phases 9–10 complete | All 25 docs complete; 2 mock vivas rehearsed |

---

## 2. Testing Baseline (Current Verified State)

- **Frontend Unit & Integration (`Vitest`):** `12/12` tests passing (`src/utils/validation.test.ts` + `src/App.test.tsx`).
- **Type Safety (`tsc -b`):** `0` TypeScript errors.
- **Production Build (`vite build`):** Passes (`dist/` bundle generated cleanly).
- **Missing Automated Suites (To Be Built):**
  - Python `pytest` suite for FastAPI endpoints, JWT RBAC (`403` isolation), temporal rule engine (`>= 50` edge cases), and SHA-256 snapshots.
  - AI/OCR quantitative evaluation script (`CER`, `WER`, `Precision`, `Recall`, `F1`, `FPR`, `FNR`) on held-out Test Set.
  - Full-stack Playwright E2E suite wired to live FastAPI + PostgreSQL.
