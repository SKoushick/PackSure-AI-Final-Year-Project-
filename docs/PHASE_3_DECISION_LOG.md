# PackSure AI (SIH26034) — Phase 3 Architecture Decision Log

| Decision ID | Date | Decision | Alternatives Considered | Rationale & Trade-Offs | Status |
|---|---|---|---|---|---|
| **DEC-01** | 2026-12-11 | Preserve React + TS + Vite frontend and wrap with Ionic Capacitor | Full rewrite in Flutter | Preserves audited UI (`0` console errors, `12/12` tests), saves 3–4 weeks, and provides native Camera/SQLite plugins. | Approved by User |
| **DEC-02** | 2026-12-11 | Use 24 normalized PostgreSQL tables including `inspection_snapshots` | Storing only mutable `validation_results` | `inspection_snapshots` with `JSONB` + `SHA-256` guarantees historical legal reproducibility even after future rule amendments. | Proposed (Phase 3) |
| **DEC-03** | 2026-12-11 | Separate `complaints` creation before `inspections` in DDL | Circular FK | Allows `inspections.source_complaint_id` to reference `complaints.id` cleanly with zero circular FK deadlocks. | Proposed (Phase 3) |
| **DEC-04** | 2026-12-11 | Gate executable legal rules on `VERIFIED_OFFICIAL` + `APPROVED` | Auto-loading all rules | Prevents unverified rules (including `G.S.R. 881(E)` and MPE tables) from executing until Gazette PDFs are verified. | Proposed (Phase 3) |
| **DEC-05** | 2026-12-11 | IndexedDB (Dexie.js) first for web/PWA offline, Capacitor SQLite for APK | SQLite-only | Allows immediate browser testing in Phase 4 without blocking on Android SDK setup, while sharing the same `OfflineQueue` contract. | Proposed (Phase 3) |
| **DEC-06** | 2026-12-11 | Enforce `Idempotency-Key` + `offline_client_uuid` `UNIQUE` constraints | Client-only dedupe | Guarantees zero duplicate inspections or complaints on network retries during offline sync. | Proposed (Phase 3) |
