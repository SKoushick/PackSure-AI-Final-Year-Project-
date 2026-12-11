# PackSure AI (SIH26034) — Phase 3 Architecture Decision Log

| Decision ID | Date | Decision | Alternatives Considered | Rationale & Trade-Offs | Status |
|---|---|---|---|---|---|
| **DEC-01** | 2026-12-11 | *(Superseded by DEC-07)* Preserve React + Capacitor | — | Superseded by user directive for native Android-first, offline-first Flutter architecture. | Superseded |
| **DEC-02** | 2026-12-11 | Include `inspection_snapshots` with `SHA-256` in both SQLite and PostgreSQL | Mutable `validation_results` only | Guarantees historical legal reproducibility even after future rule amendments. | Approved |
| **DEC-03** | 2026-12-11 | Create `complaints` before `inspections` in DDL | Circular FK | Allows `inspections.source_complaint_id` to reference `complaints.id` cleanly. | Approved |
| **DEC-04** | 2026-12-11 | Gate executable legal rules on `VERIFIED_OFFICIAL` + `APPROVED` | Auto-loading all rules | Prevents unverified rules (`G.S.R. 881(E)`, MPE tables) from executing until Gazette PDFs are verified. | Approved |
| **DEC-05** | 2026-12-11 | Store large images/PDFs in app-private storage, metadata/paths in SQLite | SQLite `BLOB` storage | Prevents SQLite bloat, OOM crashes, and slow queries on Android devices. | Approved |
| **DEC-06** | 2026-12-11 | Enforce `Idempotency-Key` + `offline_client_uuid` `UNIQUE` constraints | Client-only dedupe | Guarantees zero duplicate inspections or complaints on sync retries. | Approved |
| **DEC-07** | 2026-12-11 | **Pivot primary mobile stack to Flutter + Dart + SQLite (Drift) + Riverpod + GoRouter + ML Kit/OpenCV (Local-First, Cloud Optional)** | React + Capacitor | Delivers true installable Android-first offline operation without browser/server dependency; existing React prototype preserved as reference. | **Approved by User** |
