# PackSure AI (SIH26034) — Local SQLite (Drift) & Optional PostgreSQL Schema

**Primary Local Database:** SQLite via Drift ORM (`mobile/db/001_initial_sqlite_schema.sql`, `mobile/db/drift_schema_design.dart`)  
**Optional Cloud Sync Mirror:** PostgreSQL 16 (`backend/db/001_initial_schema.sql`, `backend/alembic/versions/001_initial_schema.py`)

---

## 1. Local SQLite ER Diagram

```mermaid
erDiagram
  users ||--o{ local_roles : has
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

## 2. Local SQLite Table Summary (23 Tables)

| # | Table | PK (UUID `TEXT`) | Key Foreign Keys | Key Constraints & Indexes |
|---|---|---|---|---|
| 1 | `users` | `id` | — | `UNIQUE(email)`, `UNIQUE(phone)`, `CHECK(preferred_language IN ('en','hi','ta'))` |
| 2 | `local_roles` | `id` | `user_id -> users.id` | `UNIQUE(user_id, role_code)`, `access_mode IN ('LOCAL_DEMO','DEVICE_VERIFIED','CLOUD_AUTHENTICATED')` |
| 3 | `manufacturers` | `id` | — | `legal_name`, `address_text`, `pin_code` |
| 4 | `products` | `id` | `manufacturer_id -> manufacturers.id` | `UNIQUE(gtin_barcode)`, `category CHECK` |
| 5 | `packages` | `id` | `product_id -> products.id` | `CHECK(declared_qty_value > 0)`, `sale_channel IN ('RETAIL','ONLINE')` |
| 6 | `legal_rule_sources` | `id` | — | `gazette_notification_no`, `official_url` |
| 7 | `legal_rules` | `id` | — | `UNIQUE(rule_code)`, `clause_reference`, `required_declaration_field` |
| 8 | `legal_rule_versions` | `id` | `legal_rule_id -> legal_rules.id`, `source_id -> legal_rule_sources.id` | `UNIQUE(legal_rule_id, version_tag)`, `sha256_hash`, `idx_rule_versions_effective` |
| 9 | `complaints` | `id` | `customer_id`, `assigned_inspector_id`, `product_id` | `UNIQUE(complaint_code)`, `sync_state`, `idx_complaints_status_priority` |
| 10 | `complaint_status_history` | `id` | `complaint_id -> complaints.id`, `changed_by -> users.id` | Append-only lifecycle log |
| 11 | `inspections` | `id` | `inspector_id`, `package_id`, `source_complaint_id` | `UNIQUE(inspection_code)`, `UNIQUE(offline_client_uuid)`, `idx_inspections_inspector_created` |
| 12 | `inspection_images` | `id` | `inspection_id -> inspections.id` | `panel_type IN ('FRONT','BACK','SIDE')`, `local_file_path` (no BLOBs) |
| 13 | `ocr_extractions` | `id` | `inspection_image_id -> inspection_images.id` | `engine_name`, `raw_payload_json`, `mean_confidence` |
| 14 | `extracted_declarations` | `id` | `inspection_id`, `ocr_extraction_id` | `origin_tier IN ('AI_SUGGESTION','USER_CORRECTION','INSPECTOR_CONFIRMED')` |
| 15 | `inspection_snapshots` | `id` | `inspection_id -> inspections.id (UNIQUE)` | `sha256_hash` (length 64), `rule_snapshot_json`, `ocr_snapshot_json` |
| 16 | `validation_results` | `id` | `inspection_id`, `legal_rule_version_id`, `declaration_id` | 5-status `CHECK`, `idx_validation_results_inspection` |
| 17 | `violations` | `id` | `inspection_id`, `validation_result_id` | `confirmed_by_inspector IN (0,1)` |
| 18 | `inspector_reviews` | `id` | `inspection_id`, `violation_id`, `inspector_id` | Mandatory `rationale`, `previous_status`, `new_status` |
| 19 | `weight_verifications` | `id` | `inspection_id (UNIQUE)` | `declared_qty_value > 0`, `measured_weight_value > 0` |
| 20 | `seller_label_checks` | `id` | `seller_id -> users.id` | `disclaimer_acknowledged IN (0,1)` |
| 21 | `offline_sync_queue` | `id` | `user_id -> users.id` | `UNIQUE(idempotency_key)`, `idx_offline_sync_status` |
| 22 | `audit_logs` | `id` | `actor_id -> users.id` | `idx_audit_logs_entity` |
| 23 | `report_records` | `id` | `inspection_id`, `generated_by` | `local_pdf_path`, `snapshot_sha256` |

---

## 3. Image Storage, Migration & Backup Strategy

- **Image & PDF File Storage:** Large image binaries and PDFs are **never** stored as `BLOB`s in SQLite. Captured JPEG/PNG panels and generated PDFs are saved in Android app-private storage (`getApplicationSupportDirectory()/packsure_media/<inspection_id>/`) with only relative paths and `file_size_bytes` stored in SQLite.
- **Migration Strategy:** Drift `schemaVersion` increments deterministically with `MigrationStrategy(onUpgrade: ...)` and `PRAGMA foreign_keys = ON` enforced in `beforeOpen`.
- **Backup & Restoration:** Optional encrypted local `.zip` export (SQLite DB copy + `packsure_media/`) or optional cloud sync to PostgreSQL when online.
