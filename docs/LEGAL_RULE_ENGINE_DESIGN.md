# PackSure AI (SIH26034) — Deterministic Dart Legal Rule Engine Design

**Phase:** Phase 3 Design Artifact (Implementation in Phase 6)  
**Core Principle:** Deterministic, versioned **Dart** rule engine bundled inside the Flutter app (`lib/core/legal_engine/`), operating 100% offline with SHA-256 integrity verification.

---

## 1. Bundled Offline Rule Architecture

- **Local Asset Bundle:** Verified rules (`assets/rules/verified_rules_v1.json`) are bundled with the APK and seeded into SQLite `legal_rule_versions` on first launch.
- **Every Rule Version Records:** `rule_id`, `act_or_rule`, `clause_reference`, `requirement`, `required_declaration_field`, `applicability_conditions_json`, `exemptions_json`, `effective_from`, `effective_to`, `gazette_notification_no`, `official_source_url`, `verification_status`, `rule_version`, `approval_status`, and `sha256_hash`.
- **Safe Online Rule Update Mechanism:** When internet is available, the app can check `GET /rules/versions` for newer `VERIFIED_OFFICIAL` + `APPROVED` rule bundles, verify the bundle `SHA-256` signature, and insert new rows into `legal_rule_versions` **without overwriting** historical versions.

---

## 2. Five Output Statuses & Execution Guard

- **Execution Guard:** Only rules with `verification_status == 'VERIFIED_OFFICIAL'` AND `approval_status == 'APPROVED'` execute. Any `PENDING_VERIFICATION` or `DEMO_ONLY` rule returns `UNABLE_TO_VERIFY`.
- **Statuses:**
  1. `COMPLIANT`: Context matches, OCR confidence `>= threshold` (or Inspector-confirmed), and declaration passes deterministic predicate.
  2. `POTENTIAL_NON_COMPLIANCE`: Context matches, OCR confidence `>= threshold` (or Inspector-confirmed), and mandatory declaration is missing or invalid.
  3. `EXEMPT`: Context satisfies a verified statutory exemption predicate (e.g., Rule 26(a) `<= 10g/10ml` excluding tobacco/pan masala).
  4. `UNABLE_TO_VERIFY`: Image failed OpenCV IQA, OCR confidence `< threshold`, or rule/exemption is `PENDING_VERIFICATION`. **Never converts OCR uncertainty into a violation.**
  5. `MANUAL_REVIEW_REQUIRED`: Contradictory signals (e.g., Barcode MRP != Package MRP) or edge-case ambiguity.

---

## 3. Historical Reproducibility & `G.S.R. 881(E)` Research Update

- **Historical Snapshots:** Every finalized inspection stores an immutable `inspection_snapshots` row (`resolved_rule_bundle_version`, `rule_snapshot_json`, `ocr_snapshot_json`, `sha256_hash`). Importing newer rules never alters past inspections.
- **Pan Masala Amendment (`G.S.R. 881(E)` dated 3 December 2025, effective 1 February 2026):** Recorded as `PENDING_VERIFICATION` in `docs/LEGAL_COMPLIANCE_MATRIX.md`. Its exact Gazette PDF text and interaction with `Rule 26(a)` must be verified before activating an executable Dart rule.
- **Other `PENDING_VERIFICATION` Items:** Rule 19 / Schedule I MPE weight-tolerance tables, `Rule 26(b)–(e)`, and exact `Rule 6(1)(d)` vs `6(1)(da)` sub-clause numbering.
