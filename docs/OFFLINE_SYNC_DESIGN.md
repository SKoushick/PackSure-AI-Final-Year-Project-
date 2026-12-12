# PackSure AI (SIH26034) — Offline-First & Synchronization Design

**Phase:** Phase 3 Architecture (Implementation in Phases 4 & 7)  
**Client Storage Path:** IndexedDB (via Dexie.js for Web/PWA) → Capacitor SQLite (`@capacitor-community/sqlite` for Android APK).

---

## 1. Data Stored Offline

1. **Cached Reference Bundle:** Latest downloaded `legal_rule_versions` JSON bundle (tagged with `bundle_version` and `cached_at` timestamp).
2. **Inspection Drafts:** `offline_client_uuid` (UUIDv4 generated on device), `category`, `package_type`, `sale_channel`, `reference_date`, local image blobs/URIs (`FRONT`, `BACK`, `SIDE`), local preliminary notes, and weight measurements.
3. **Complaint Drafts:** Customer complaint payload + local photo blob + `offline_client_uuid`.
4. **Sync Queue Table:** `idempotency_key`, `entity_type`, `sync_status` (`PENDING | SYNCING | SYNCED | FAILED`), `retry_count`, `last_error`, `created_at`.

---

## 2. Synchronization & Idempotency Protocol

1. **Connectivity Detection:** Capacitor Network plugin / `navigator.onLine` triggers sync automatically on reconnect or via manual `"Sync Now"`.
2. **Duplicate Prevention:**
   - Every queued mutation carries a deterministic `Idempotency-Key` header and `offline_client_uuid`.
   - Server checks `offline_sync_queue.idempotency_key` (`UNIQUE`) and `inspections.offline_client_uuid` (`UNIQUE`). Re-sending the same batch returns the existing `200 OK` server record without inserting duplicates.
3. **Server Re-Validation & Conflict Resolution:**
   - If the device used a stale cached rule bundle (e.g., `v2024.1 (Cached)` while server has newer amendments effective on `reference_date`), the server re-evaluates using the authoritative `legal_rule_versions` for `reference_date`, flags `rule_bundle_updated: true`, and preserves both the offline draft timestamp (`created_at`) and server sync timestamp (`synced_at`) in `audit_logs`.
4. **Retry Policy:** Exponential backoff (`5s`, `15s`, `60s`, max 5 automatic attempts), then transitions to `FAILED` with actionable error message and manual retry button.
