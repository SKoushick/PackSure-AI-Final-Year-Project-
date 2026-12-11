# PackSure AI (SIH26034) — Database Schema Design (`001_initial_schema`)

**Database Engine:** PostgreSQL 16  
**ORM / Migrations:** SQLAlchemy 2.0 (`backend/app/models/schema.py`) + Alembic (`backend/alembic/versions/001_initial_schema.py`) + Raw DDL (`backend/db/001_initial_schema.sql`)

---

## 1. Entity-Relationship Diagram

```mermaid
erDiagram
  users ||--o{ user_roles : has
  roles ||--o{ user_roles : grants
  manufacturers ||--o{ products : produces
  products ||--o{ packages : packaged_as
  users ||--o{ inspections : conducts
  packages ||--o{ inspections : inspected_in
  complaints ||--o{ inspections : triggers
  inspections ||--o{ inspection_images : captures
  inspection_images ||--o{ ocr_extractions : runs
  inspections ||--o{ extracted_declarations : stores
  legal_rule_sources ||--o{ legal_rule_versions : cites
  legal_rules ||--o{ legal_rule_versions : versions
  inspections ||--|| inspection_snapshots : freezes
  inspections ||--o{ validation_results : evaluates
  legal_rule_versions ||--o{ validation_results : applies
  validation_results ||--o{ violations : flags
  inspections ||--o{ inspector_reviews : logs
  inspections ||--|| weight_verifications : measures
  users ||--o{ complaints : submits
  complaints ||--o{ complaint_status_history : tracks
  users ||--o{ seller_label_checks : runs
  users ||--o{ offline_sync_queue : queues
  users ||--o{ audit_logs : performs
  inspections ||--o{ report_records : exports
```

---

## 2. Normalized Table Specifications (24 Tables)

| # | Table | Purpose | PK | Key Foreign Keys | Key Constraints & Indexes | Retention Policy |
|---|---|---|---|---|---|---|
| 1 | `users` | Account identity & language pref | `id` (UUID) | — | `UNIQUE(email)`, `UNIQUE(phone)`, `CHECK(preferred_language IN ('en','hi','ta'))` | Active + soft-delete (`is_active`) |
| 2 | `roles` | RBAC role definitions | `id` (SMALLSERIAL) | — | `UNIQUE(code)`, `CHECK(code IN ('INSPECTOR','CUSTOMER','SELLER','ADMIN'))` | Static reference |
| 3 | `user_roles` | Many-to-many user-role map | `(user_id, role_id)` | `users.id`, `roles.id` | Composite PK prevents duplicate role grants | Audit on change |
| 4 | `manufacturers` | Manufacturer/packer registry | `id` (UUID) | — | `legal_name`, `address_text`, `pin_code` | Retained for repeat-offender ref |
| 5 | `products` | Commodity catalog & GTIN | `id` (UUID) | `manufacturers.id` | `UNIQUE(gtin_barcode)`, `CHECK(category IN (...))` | Retained indefinitely |
| 6 | `packages` | SKU packaging variants | `id` (UUID) | `products.id` | `CHECK(declared_qty_value > 0)`, `CHECK(sale_channel IN ('RETAIL','ONLINE'))` | Retained indefinitely |
| 7 | `legal_rule_sources` | Official Gazette / DoCA sources | `id` (UUID) | — | `gazette_notification_no`, `official_url`, `published_date` | Permanent legal provenance |
| 8 | `legal_rules` | Canonical rule identifiers | `id` (UUID) | — | `UNIQUE(rule_code)`, `clause_reference`, `required_declaration_field` | Permanent |
| 9 | `legal_rule_versions` | Temporal rule versions & JSON predicates | `id` (UUID) | `legal_rules.id`, `legal_rule_sources.id` | `UNIQUE(legal_rule_id, version_tag)`, `CHECK(effective_to >= effective_from)`, `idx_rule_versions_effective` | Immutable once `APPROVED` |
| 10 | `complaints` | Shared Citizen complaint queue | `id` (UUID) | `users.id` (customer, inspector), `products.id` | `UNIQUE(complaint_code)`, `idx_complaints_status_priority`, `idx_complaints_customer` | Retained 5+ years (academic policy) |
| 11 | `complaint_status_history` | Append-only complaint lifecycle log | `id` (UUID) | `complaints.id`, `users.id` | Tracks `previous_status -> new_status` | Append-only |
| 12 | `inspections` | Core inspection header & context | `id` (UUID) | `users.id`, `packages.id`, `complaints.id` | `UNIQUE(inspection_code)`, `UNIQUE(offline_client_uuid)`, `idx_inspections_inspector_created` | Retained permanently |
| 13 | `inspection_images` | Multi-panel images & OpenCV IQA metrics | `id` (UUID) | `inspections.id` | `CHECK(panel_type IN ('FRONT','BACK','SIDE'))`, `CHECK(iqa_status IN ('PASS','IMAGE_QUALITY_INSUFFICIENT'))` | Object storage lifecycle |
| 14 | `ocr_extractions` | Raw PaddleOCR JSON & latency | `id` (UUID) | `inspection_images.id` | `raw_payload_json` (JSONB), `mean_confidence` | Preserved for reproducibility |
| 15 | `extracted_declarations` | Parsed fields, bboxes & origin tier | `id` (UUID) | `inspections.id`, `ocr_extractions.id` | `CHECK(origin_tier IN ('AI_SUGGESTION','USER_CORRECTION','INSPECTOR_CONFIRMED'))` | Preserved with inspection |
| 16 | `inspection_snapshots` | Frozen rule + OCR JSON + SHA-256 | `id` (UUID) | `inspections.id` (`UNIQUE`) | `sha256_hash CHAR(64)`, `rule_snapshot_json`, `ocr_snapshot_json` | Immutable (never updated) |
| 17 | `validation_results` | Per-rule deterministic evaluation | `id` (UUID) | `inspections.id`, `legal_rule_versions.id`, `extracted_declarations.id` | `CHECK(status IN ('COMPLIANT','POTENTIAL_NON_COMPLIANCE','EXEMPT','UNABLE_TO_VERIFY','MANUAL_REVIEW_REQUIRED'))`, `idx_validation_results_inspection` | Immutable post-finalize |
| 18 | `violations` | Flagged potential violations | `id` (UUID) | `inspections.id`, `validation_results.id` | `confirmed_by_inspector BOOLEAN`, `severity` | Retained permanently |
| 19 | `inspector_reviews` | Human-in-the-loop decisions & overrides | `id` (UUID) | `inspections.id`, `violations.id`, `users.id` | Mandatory `rationale`, `previous_status`, `new_status` | Append-only |
| 20 | `weight_verifications` | Post-label scale measurement | `id` (UUID) | `inspections.id` (`UNIQUE`) | `CHECK(declared_qty_value > 0)`, `CHECK(measured_weight_value > 0)` | Retained permanently |
| 21 | `seller_label_checks` | Seller pre-print & listing advisory history | `id` (UUID) | `users.id` | `disclaimer_acknowledged BOOLEAN`, `findings_json` | Retained 2+ years |
| 22 | `offline_sync_queue` | Server-side idempotency & sync log | `id` (UUID) | `users.id` | `UNIQUE(idempotency_key)`, `idx_offline_sync_user_status` | Prune synced payloads after 90d |
| 23 | `audit_logs` | System-wide immutable audit trail | `id` (UUID) | `users.id` | `idx_audit_logs_entity` | Append-only |
| 24 | `report_records` | Generated ReportLab PDF metadata | `id` (UUID) | `inspections.id`, `users.id` | `snapshot_sha256 CHAR(64)`, `storage_key` | Retained with inspection |
