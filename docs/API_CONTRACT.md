# PackSure AI (SIH26034) — API Contract Specification

**OpenAPI Specification:** `contracts/openapi.yaml` (OpenAPI 3.1.0)  
**Schemas:** `contracts/schemas/common_error.schema.json`, `rule_version.schema.json`, `inspection_snapshot.schema.json`  
**Base URL:** `/api/v1`

---

## 1. Standard Error Format

All `4xx`/`5xx` responses return `ErrorResponse` (`contracts/schemas/common_error.schema.json`):
```json
{
  "error_code": "RBAC_FORBIDDEN",
  "message": "Inspector role required for this operation.",
  "details": [],
  "timestamp": "2026-12-11T12:30:00Z",
  "request_id": "req_9f8c2a10"
}
```

---

## 2. Endpoint Summary

| Module | Method & Path | Auth | Allowed Roles | Pagination / Validation Notes |
|---|---|---|---|---|
| **Auth** | `POST /auth/login` | Public | All | Email + password (`minLength: 8`) -> JWT pair |
| **Auth** | `POST /auth/logout` | JWT | All | Revokes refresh token (`204`) |
| **Auth** | `POST /auth/refresh` | Refresh JWT | All | Exchanges refresh token for new access token |
| **Auth** | `GET /auth/me` | JWT | All | Returns user profile, roles & `preferred_language` |
| **Inspector** | `GET /inspections` | JWT | `INSPECTOR` | `page`, `limit (1..100)`, `status`, `q` |
| **Inspector** | `POST /inspections` | JWT | `INSPECTOR` | `category`, `package_type`, `sale_channel`, `reference_date`, `offline_client_uuid` |
| **Inspector** | `POST /inspections/{id}/images` | JWT | `INSPECTOR` | Multipart `FRONT|BACK|SIDE` (`<= 10MB`, JPEG/PNG); runs OpenCV IQA |
| **Inspector** | `POST /inspections/{id}/ocr` | JWT | `INSPECTOR` | Runs PaddleOCR; returns extracted fields, bboxes, confidences |
| **Inspector** | `POST /inspections/{id}/validate` | JWT | `INSPECTOR` | Runs temporal Legal Rule Engine; returns 5-status results |
| **Inspector** | `POST /inspections/{id}/reviews` | JWT | `INSPECTOR` | `decision` + mandatory `rationale (minLength: 5)` |
| **Inspector** | `POST /inspections/{id}/weight` | JWT | `INSPECTOR` | Positive `declared_qty_value` & `measured_weight_value` + `scale_identifier` |
| **Inspector** | `POST /inspections/{id}/finalize` | JWT | `INSPECTOR` | Freezes `inspection_snapshots` with `SHA-256` hash |
| **Inspector** | `GET /inspections/{id}/report` | JWT | `INSPECTOR` | Streams `application/pdf` ReportLab report |
| **Customer** | `POST /customer/verify` | JWT | `CUSTOMER` | Package verification (Barcode vs OCR) |
| **Customer** | `GET /products/{gtin}` | JWT | `CUSTOMER`, `INSPECTOR`, `SELLER` | Registered product metadata (`404` if unknown) |
| **Customer** | `POST /products/compare` | JWT | `CUSTOMER` | Normalized unit-price comparison |
| **Shared** | `GET /complaints` | JWT | `CUSTOMER` (own), `INSPECTOR` (all) | Paginated `page`, `limit` |
| **Customer** | `POST /complaints` | JWT | `CUSTOMER` | Creates shared complaint (`Submitted`) |
| **Inspector** | `PATCH /complaints/{id}/status` | JWT | `INSPECTOR` | Updates status + appends `complaint_status_history` |
| **Seller** | `POST /seller/pre-print-check` | JWT | `SELLER` | Returns preliminary score + non-certification disclaimer |
| **Seller** | `POST /seller/listing-check` | JWT | `SELLER` | Compares e-commerce listing vs package declarations |
| **Seller** | `GET /seller/checks` | JWT | `SELLER` | Paginated seller check history |
| **Seller** | `GET /seller/analytics` | JWT | `SELLER` | Aggregated seller compliance metrics |
| **Shared** | `GET /rules/versions` | JWT | All | Filters by `reference_date` & `category` |
| **Shared** | `GET /inspections/{id}/validation-results` | JWT | `INSPECTOR` (or owning `CUSTOMER`) | Returns frozen validation results |
| **Shared** | `POST /sync/offline` | JWT | `INSPECTOR`, `CUSTOMER` | Requires `Idempotency-Key` header |
| **Shared** | `GET /audit-logs` | JWT | `INSPECTOR`, `ADMIN` | Paginated immutable audit trail |
