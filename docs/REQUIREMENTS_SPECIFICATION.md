# PackSure AI (SIH26034) — Software Requirements Specification & V1.0 Scope Freeze

**Version:** 1.0 (Phase 1 Baseline)  
**Target Standard:** Legal Metrology (Packaged Commodities) Rules, 2011 (India)

---

## 1. Purpose & Academic Boundary

PackSure AI is an **academic decision-support and compliance-assistance system** for Smart India Hackathon problem statement **SIH26034**. It assists Legal Metrology Inspectors, Consumers, and Sellers in checking packaged commodity label declarations.

### Strict V1.0 Scope Freeze (Non-Goals)
1. **No FSSAI Food-Safety Mixing:** Nutritional panels, FSSAI license validity, allergen claims, and veg/non-veg symbols are **excluded** from the Legal Metrology Rule Engine and reserved as a separate future extension.
2. **No Official Certification or Government Portal Integration:** PackSure AI does not issue official Legal Metrology certification, does not integrate with live government portals (e-Courts, DigiLocker, DoCA portals), and does not establish statutory guilt.
3. **Human-in-the-Loop Authority:** Only an authenticated human Inspector can confirm a finding or override AI suggestions; AI outputs and Risk Prioritization scores are strictly advisory.
4. **Controlled Commodity Scope (V1.0):** 6 core categories: Biscuits & Snacks, Beverages, Dairy Products, Edible Oils, Spices & Masalas, and Household/Personal Staples.

---

## 2. Functional Requirements (33 Role Capabilities)

### 2.1 Inspector Module (`INS-01` to `INS-15`)
- **INS-01 Multi-Panel Image Capture:** Capture Front, Back, and Side package panels via mobile camera or upload.
- **INS-02 Real-Time Image Quality Feedback:** Evaluate blur (Laplacian variance), glare (HSV saturation/value), brightness (Y-channel luminance), and text visibility before OCR.
- **INS-03 Missing/Unreadable Panel Detection:** Prompt targeted retakes when required panels are missing or illegible (`IMAGE_QUALITY_INSUFFICIENT`, never flagged as a legal violation).
- **INS-04 Real OCR Extraction:** Extract raw text, structured declaration fields, word bounding boxes, and confidence scores via PaddleOCR.
- **INS-05 Product & Context Identification:** Capture category, package type, net quantity, barcode/GTIN, and sale channel (`RETAIL` / `ONLINE`).
- **INS-06 Context-Aware Legal Validation:** Evaluate LM (PC) Rules, 2011 based on category, package type, net quantity, reference date, sale channel, and verified exemptions.
- **INS-07 Explainable Potential Violation Findings:** Plain-language explanation with exact Rule/Sub-rule clause, Gazette amendment reference, and official source URL.
- **INS-08 Visual Evidence Highlighting:** Color-coded bounding boxes on captured panel images linking findings to visual evidence.
- **INS-09 Human-in-the-Loop Review & Override:** Edit OCR fields; Confirm, Mark Compliant, or Override with mandatory rationale.
- **INS-10 Immutable Inspection Audit Trail:** Log every edit, override, user ID, timestamp, and frozen rule snapshot (`SHA-256`) in PostgreSQL.
- **INS-11 Physical Weight Verification:** Record post-label measured weight, scale ID, evidence photo, and compare against declared net quantity.
- **INS-12 Case History & Verified Repeat Offenders:** Searchable inspection registry flagging entities with **inspector-confirmed** prior violations only.
- **INS-13 Shared Citizen Complaints Queue:** Triage, assign, inspect, and update status on Customer-submitted complaints.
- **INS-14 Offline Inspection & Idempotent Sync:** Capture and queue inspections offline in SQLite/IndexedDB with client UUID + `Idempotency-Key` sync.
- **INS-15 Automated PDF Reports:** Generate downloadable ReportLab PDF reports with embedded evidence images, rule citations, and snapshot hash.

### 2.2 Customer Module (`CUS-01` to `CUS-09`)
- **CUS-01** Package camera capture & upload.
- **CUS-02** OCR-assisted extraction of MRP, Net Qty, Mfg/Pkd Date, Best Before, Manufacturer, and Consumer Care.
- **CUS-03** Clear visual separation of **Barcode/GTIN Registry** vs **Package Label OCR** data.
- **CUS-04** Declaration verification checklist (Pass / Warning / Missing / Unable to Verify).
- **CUS-05** Manual OCR correction explicitly tagged `UNVERIFIED` (cannot overwrite Inspector records or trigger repeat-offender counts).
- **CUS-06** Unit-price product comparison (`₹/100g`, `₹/100ml`, `₹/L`, `₹/kg`).
- **CUS-07** Geo-tagged complaint submission (with explicit consent) shared directly with Inspector queue.
- **CUS-08** Live complaint status tracking (`Submitted → Received → Assigned → Under Review → Inspection Initiated → Resolved`).
- **CUS-09** Multilingual UI & localized explanations in English, Hindi, and Tamil.

### 2.3 Seller Module (`SEL-01` to `SEL-09`)
- **SEL-01** Pre-print draft label artwork upload (PNG/JPG/PDF).
- **SEL-02** Field-by-field preliminary validation against LM (PC) Rules, 2011.
- **SEL-03** Actionable correction suggestions with before/after formatting hints.
- **SEL-04** Iterative label re-check comparing previous vs. current findings.
- **SEL-05** Online listing compliance check (e-commerce title, MRP, quantity, manufacturer vs. package label).
- **SEL-06** Transparent preliminary readiness score (0–100) with mandatory **Non-Certification Advisory Banner**.
- **SEL-07 / SEL-08** Product trends & pack-size/unit-price insights (explicitly labeled as advisory/demo when market feeds are not connected).
- **SEL-09** Seller compliance check history per account.

---

## 3. Non-Functional Requirements & Four-Tier Authority Matrix

- **Mobile-First UX:** `360×800`, `393×852`, `412×915` with `0` horizontal overflow and `≥ 48px` touch targets.
- **Security:** Server-side JWT authentication + bcrypt password hashing + strict FastAPI RBAC decorators (Customers/Sellers receive `HTTP 403` on Inspector endpoints).
- **Four-Tier Epistemic Authority Matrix:**
  1. **Tier 1 (AI-Generated Suggestion):** OCR text, confidence, preliminary score, Risk Score (advisory only).
  2. **Tier 2 (Unverified User Result):** Customer OCR edits & unverified complaints (`UNVERIFIED`).
  3. **Tier 3 (Inspector-Confirmed Finding):** Authenticated Inspector decision + rationale + immutable SHA-256 snapshot.
  4. **Tier 4 (Official Legal Determination):** Outside software scope (reserved for statutory officers & courts).
