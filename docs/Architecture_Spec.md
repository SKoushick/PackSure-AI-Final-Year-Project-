# PackSure AI (SIH26034) — Local-First Flutter Architecture Specification

**Status:** Phase 3 Approved Architecture (Flutter + Dart, Local-First, Cloud Optional)  
**Reference Prototype Preserved:** Existing React + TypeScript + Vite prototype in `src/` remains intact as a functional reference until Flutter implementation passes all acceptance tests.

---

## 1. Core Architectural Principle: LOCAL FIRST, CLOUD OPTIONAL

PackSure AI is an **Android-first Flutter mobile application** designed to operate end-to-end on a smartphone **without requiring internet connectivity, a web browser, or a cloud server**.

```mermaid
flowchart TB
  subgraph Device["Android Smartphone (Flutter + Dart + Material 3)"]
    UI["3-Role UI (Inspector / Customer / Seller)"]
    State["Riverpod State + GoRouter Navigation"]
    Cam["Camera + OpenCV IQA + ML Kit OCR"]
    Rules["Dart Deterministic Legal Rule Engine (Bundled Verified Rules)"]
    PDF["Flutter PDF Generator + Local Share/Export"]
    DB[("SQLite + Drift ORM (23 Tables)")]
    FS["App-Private Storage (Panel Images & PDFs)"]
    Sync["Optional Cloud Sync Worker (Idempotency-Key)"]
  end
  subgraph Cloud["Optional Backend (Future Sync / Backup Only)"]
    API["FastAPI + JWT RBAC (/api/v1)"]
    PG[("PostgreSQL 16")]
  end
  UI --> State
  State --> Cam --> Rules --> DB
  Cam --> FS
  State --> PDF --> FS
  DB --> Sync
  Sync -.->|Optional HTTPS when Online| API --> PG
```

---

## 2. Local-Only vs. Cloud-Optional Feature Boundary

| Category | Features | Connectivity Required? |
|---|---|---|
| **Local-First Core (19 Capabilities)** | Role selection & local access, 7-step Inspector workflow, Camera capture, OpenCV IQA, ML Kit OCR, Manual OCR correction, Declaration extraction, Bundled Legal Rule validation, Potential violation review, Inspector confirmation/override, Weight verification, Inspection history, Customer local verification, Customer local complaint creation/tracking, Seller pre-print & listing check, Seller compliance history, Local PDF report generation, Offline inspection queue, Local audit history | **NO (100% Offline)** |
| **Cloud-Optional Sync** | Multi-device inspection/complaint upload, centralized inspector complaint triage across devices, downloading approved rule-bundle updates, centralized backup | **YES (Optional)** |

**Strict UI Honesty Invariant:** The app must **never** display a `"Cloud Synced"` message when a record was only saved locally in SQLite (`sync_state = 'LOCAL_ONLY'` or `'PENDING_SYNC'`).

---

## 3. On-Device Camera, IQA & OCR Workflow

```mermaid
flowchart LR
  A["Camera Capture (Front/Back/Side)"] --> B["OpenCV IQA Gate (Blur, Glare, Brightness)"]
  B -->|Fail| C["Retake Prompt (IMAGE_QUALITY_INSUFFICIENT — Never a Violation)"]
  C --> A
  B -->|Pass| D["Preprocessing (Perspective / Contrast)"]
  D --> E["On-Device OCR (Google ML Kit Abstraction)"]
  E --> F["Confidence & Field Extraction (MRP, Net Qty, Dates, Care, Mfg, Origin)"]
  F -->|Confidence < Threshold| G["UNABLE_TO_VERIFY / MANUAL_REVIEW_REQUIRED"]
  F -->|Confidence >= Threshold| H["User / Inspector Correction (Origin Tagged)"]
  G --> H
  H --> I["Dart Legal Rule Engine + SHA-256 Snapshot"]
  I --> J["Inspector Review -> SQLite + Drift -> Flutter PDF"]
```
