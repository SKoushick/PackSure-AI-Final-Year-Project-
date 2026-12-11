# PackSure AI (SIH26034) — Optional Cloud Sync Backend API Contract

**OpenAPI Specification:** `contracts/openapi.yaml` (OpenAPI 3.1.0)  
**Architectural Role:** **OPTIONAL.** The Flutter mobile application operates 100% locally via SQLite + Drift without this API. The FastAPI + PostgreSQL backend exists solely for optional multi-device sync, centralized complaint sharing, backup, and verified rule-bundle distribution.

---

## 1. Standard Error Format (`contracts/schemas/common_error.schema.json`)

All `4xx`/`5xx` responses return `error_code`, `message`, `details`, `timestamp`, and `request_id`.

## 2. Optional Sync & Administration Endpoints (`/api/v1`)

| Module | Method & Path | Auth | Allowed Roles | Notes |
|---|---|---|---|---|
| **Auth** | `POST /auth/login`, `POST /auth/logout`, `POST /auth/refresh`, `GET /auth/me` | Public / JWT | All | Optional cloud account authentication |
| **Offline Sync** | `POST /sync/offline` | JWT | `INSPECTOR`, `CUSTOMER` | Requires `Idempotency-Key` header; deduplicates via `offline_client_uuid` |
| **Inspections (Cloud Backup)** | `GET /inspections`, `POST /inspections`, `POST /inspections/{id}/images`, `POST /inspections/{id}/ocr`, `POST /inspections/{id}/validate`, `POST /inspections/{id}/reviews`, `POST /inspections/{id}/weight`, `POST /inspections/{id}/finalize`, `GET /inspections/{id}/report` | JWT | `INSPECTOR` | Optional centralized backup & multi-device retrieval |
| **Complaints (Cross-Device)** | `POST /complaints`, `GET /complaints`, `PATCH /complaints/{id}/status` | JWT | `CUSTOMER` (own), `INSPECTOR` (all) | Syncs citizen complaints across devices |
| **Catalog & Verification** | `POST /customer/verify`, `GET /products/{gtin}`, `POST /products/compare` | JWT | `CUSTOMER`, `INSPECTOR`, `SELLER` | Optional cloud GTIN registry lookup |
| **Seller (Cloud History)** | `POST /seller/pre-print-check`, `POST /seller/listing-check`, `GET /seller/checks`, `GET /seller/analytics` | JWT | `SELLER` | Optional cloud backup of preliminary checks |
| **Rules & Audit** | `GET /rules/versions`, `GET /inspections/{id}/validation-results`, `GET /audit-logs` | JWT | All / `INSPECTOR` | Distributes `VERIFIED_OFFICIAL` rule bundles |
