# PackSure AI (SIH26034) — Deterministic Legal Rule Engine Design

**Phase:** Phase 3 Design Artifact (Implementation in Phase 6)  
**Core Principle:** Deterministic, versioned Python rule evaluation completely decoupled from OCR inference.

---

## 1. Versioned Rule Schema (`contracts/schemas/rule_version.schema.json`)

Every rule version stored in `legal_rule_versions` records:
- `rule_id`, `act_or_rule`, `clause_reference`, `requirement`, `required_declaration_field`
- `applicability_conditions` (category, package_type, sale_channel, qty bounds)
- `exemptions` (e.g., Rule 26 predicates)
- `effective_from`, `effective_to` (nullable)
- `gazette_notification_no`, `official_source_url`
- `verification_status` (`VERIFIED_OFFICIAL | PENDING_VERIFICATION | DEMO_ONLY`)
- `rule_version`, `approval_status` (`DRAFT | APPROVED | DEPRECATED`)

**Execution Guard:** Only rules with `verification_status = 'VERIFIED_OFFICIAL'` AND `approval_status = 'APPROVED'` may execute in production validation. Unverified or `DEMO_ONLY` rules are blocked from production enforcement.

---

## 2. Five Output Statuses & Exact Production Rules

| Output Status | Deterministic Condition |
|---|---|
| `COMPLIANT` | Rule applies to context, OCR confidence `>= threshold` (or Inspector-confirmed), and declaration satisfies deterministic predicate. |
| `POTENTIAL_NON_COMPLIANCE` | Rule applies to context, OCR confidence `>= threshold` (or Inspector-confirmed), and mandatory declaration is missing or violates format/value predicate. |
| `EXEMPT` | Context satisfies a verified statutory exemption predicate (e.g., Rule 26(a) `<= 10g/10ml` where not excluded by provisos). |
| `UNABLE_TO_VERIFY` | Image quality failed IQA (`IMAGE_QUALITY_INSUFFICIENT`), OCR confidence `< threshold`, or rule/exemption is `PENDING_VERIFICATION`. **Never converts uncertainty into a violation.** |
| `MANUAL_REVIEW_REQUIRED` | Contradictory signals (e.g., Barcode MRP != Package MRP) or edge-case ambiguity requiring Inspector review. |

---

## 3. Historical Reproducibility & SHA-256 Snapshots

1. Temporal query resolves rules active on `inspection.reference_date`:
   `WHERE effective_from <= :ref_date AND (effective_to IS NULL OR effective_to >= :ref_date) AND approval_status = 'APPROVED'`
2. On finalization, `inspection_snapshots` freezes `rule_snapshot_json` + `ocr_snapshot_json` + `sha256_hash` (`64`-char hex). Updating rules later never alters historical inspections.

---

## 4. Legal Research Update — Pan Masala Amendment (`G.S.R. 881(E)`) & Pending Items

- **New Research Update Recorded (`PENDING_VERIFICATION`):** Department of Consumer Affairs notification **`G.S.R. 881(E)` dated 3 December 2025** (effective **1 February 2026**) concerning mandatory **Retail Sale Price (MRP) and other declarations for all pan masala pack sizes**.
  - **Action Required Before Phase 6 Execution:** Retrieve and verify the exact Gazette PDF text of `G.S.R. 881(E)` and its exact statutory interaction with **Rule 26(a)** (`<= 10g/10ml` proviso excluding pan masala) before creating an active executable rule. A PIB summary alone is **not** sufficient legal authority.
- **Other `PENDING_VERIFICATION` Items:** Rule 19 / Schedule I MPE weight-tolerance tables, Rule 26(b)–(e) clauses, exact `Rule 6(1)(d)` vs `6(1)(da)` sub-clause numbering, and 2026 `Rule 6(10k)` G.S.R. number.

---

## 5. Non-Negotiable Legal & Ethical Invariants

- Never invent legal clauses, exemptions, or MPE tolerances.
- Never activate unverified rules (`PENDING_VERIFICATION` / `DEMO_ONLY`).
- Never treat low-confidence OCR or poor image quality as a violation.
- Never automatically declare a seller/manufacturer guilty or treat AI risk scores as legal proof.
