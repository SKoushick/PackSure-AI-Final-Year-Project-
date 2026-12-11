# PackSure AI (SIH26034) — Phase 3 Architecture Specification

**Status:** Phase 3 Design Artifact (Implementation begins in Phases 4–7)

---

## 1. System Architecture Overview

PackSure AI uses a **4-tier contract-first architecture** that preserves the existing React + TypeScript + Vite frontend and adds Capacitor (Android), FastAPI (Python), PostgreSQL 16 (SQLAlchemy + Alembic), OpenCV + PaddleOCR, a deterministic versioned Python Legal Rule Engine, and ReportLab PDF generation.

```mermaid
flowchart LR
  subgraph Client["Mobile Client (React + TS + Vite + Capacitor)"]
    UI["3-Role UI (Inspector / Customer / Seller)"]
    LocalDB["Offline Queue (IndexedDB -> Capacitor SQLite)"]
  end
  subgraph Backend["FastAPI Application Layer (/api/v1)"]
    Auth["JWT Auth + Server RBAC"]
    APIs["Inspections / Complaints / Seller / Sync / Reports"]
  end
  subgraph Intelligence["CV, OCR & Legal Engine (Python)"]
    CV["OpenCV IQA + PaddleOCR"]
    Rules["Deterministic Versioned Rule Engine + SHA-256 Snapshot"]
  end
  subgraph Data["Persistence & Media"]
    PG[("PostgreSQL 16 (24 Tables)")]
    Obj["Object Storage (Images & ReportLab PDFs)"]
  end
  UI -->|HTTPS + Bearer JWT| Auth --> APIs
  LocalDB -->|Idempotency-Key Batch Sync| APIs
  APIs --> CV
  APIs --> Rules
  APIs --> PG
  APIs --> Obj
```

---

## 2. Existing Frontend-to-Backend Integration Mapping

The existing React modules in `src/` will be preserved and wired to `/api/v1/*` endpoints in **Phase 4 & Phase 7** (no frontend migration in Phase 3):

| Existing Frontend Module / Feature | Current Source File | Current Mechanism | Target Backend API / Service |
|---|---|---|---|
| **Auth & Role Selection** | `src/screens/AuthScreens.tsx` | Client-side `role` state | `POST /auth/login`, `POST /auth/refresh`, `POST /auth/logout`, `GET /auth/me` |
| **Inspector Dashboard & Cases** | `src/screens/inspector/InspectorApp.tsx` | `PackSureStore.tsx` (`localStorage`) | `GET /inspections`, `GET /audit-logs` |
| **Start Inspection & Camera Upload** | `src/screens/inspector/InspectorInspectionFlow.tsx` | SVG `PackageArtwork` + simulated blur/glare | `POST /inspections`, `POST /inspections/{id}/images` (OpenCV IQA) |
| **OCR Extraction & Manual Edit** | `src/screens/inspector/InspectorInspectionFlow.tsx` | Mock `ocrFields` + JS `evaluateOcrField` | `POST /inspections/{id}/ocr` (PaddleOCR), `POST /inspections/{id}/reviews` |
| **Legal Validation & Rule 26** | `src/screens/inspector/InspectorInspectionFlow.tsx` | JS `validation.ts` + `LEGAL_RULES_DEMO` | `POST /inspections/{id}/validate`, `GET /rules/versions` |
| **Evidence Review, Override & Weight** | `src/screens/inspector/InspectorInspectionFlow.tsx` | Local `auditLog` array | `POST /inspections/{id}/reviews`, `POST /inspections/{id}/weight`, `POST /inspections/{id}/finalize` |
| **PDF Inspection Report** | `src/screens/inspector/InspectorInspectionFlow.tsx` | Modal preview + simulated toast | `GET /inspections/{id}/report` (ReportLab PDF stream) |
| **Customer Verify, Compare & Complaints** | `src/screens/customer/CustomerApp.tsx` | `PackSureStore.tsx` (`localStorage`) | `POST /customer/verify`, `GET /products/{gtin}`, `POST /products/compare`, `POST /complaints`, `GET /complaints` |
| **Inspector Complaint Triage** | `src/screens/inspector/InspectorApp.tsx` | `PackSureStore.tsx` (`localStorage`) | `GET /complaints`, `PATCH /complaints/{id}/status` |
| **Seller Pre-Print, Listing & Analytics** | `src/screens/seller/SellerApp.tsx` | JS `evaluateSellerPrePrint` + static trends | `POST /seller/pre-print-check`, `POST /seller/listing-check`, `GET /seller/checks`, `GET /seller/analytics` |
| **Offline Queue & Sync** | `src/context/PackSureStore.tsx` | `localStorage` (`packsure_ai_state_v1`) | IndexedDB (Dexie) / Capacitor SQLite + `POST /sync/offline` |
