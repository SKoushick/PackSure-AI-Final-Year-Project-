# PackSure AI (SIH26034) — Offline-First & Optional Synchronization Design

**Core Principle:** `LOCAL FIRST, CLOUD OPTIONAL`. All 19 core capabilities run locally on SQLite + Drift without internet.

---

## 1. Local-First Execution Flow

```mermaid
flowchart TD
  A["Inspector / Customer / Seller Action"] --> B["Write Atomically to Local SQLite (Drift)"]
  B --> C["Save Images / PDFs to App-Private Storage"]
  C --> D["Set sync_state = LOCAL_ONLY or PENDING_SYNC"]
  D --> E{"Internet & Cloud Enabled?"}
  E -->|No| F["Display 'Saved Locally (Offline)' — NEVER 'Cloud Synced'"]
  E -->|Yes| G["Background Sync Worker (Idempotency-Key)"]
  G -->|200 OK| H["Update sync_state = SYNCED + Record server_synced_at"]
  G -->|Error / Timeout| I["Exponential Backoff Retry -> SYNC_FAILED (Local Data Intact)"]
```

---

## 2. Synchronization Rules & Conflict Handling

1. **Honest Status Indicators:** UI badges clearly distinguish `Saved Locally`, `Pending Sync`, `Synced`, and `Sync Failed`. A local save **never** displays a cloud-sync success toast.
2. **Idempotent Uploads:** Every inspection and complaint gets a device-generated `offline_client_uuid` and `Idempotency-Key`. Optional FastAPI `POST /sync/offline` deduplicates via `UNIQUE(idempotency_key)` so retries never create duplicate records.
3. **Timestamp Preservation:** Both `local_created_at` (device capture time) and `server_synced_at` (optional server receipt time) are preserved in `offline_sync_queue` and `audit_logs`.
4. **Rule-Bundle Conflict Resolution:** If an offline inspection used an older bundled rule version while a newer verified rule bundle was published on the optional server, the server flags `rule_bundle_updated: true` and preserves the original `inspection_snapshots` record rather than silently overwriting the inspector's decision.
5. **Failure Resilience:** Local inspection records, evidence images, and generated PDFs remain 100% readable and exportable even if synchronization fails permanently.
