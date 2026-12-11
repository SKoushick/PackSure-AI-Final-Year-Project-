# PackSure AI (SIH26034) — Second-Level Accuracy & SIH Demonstration Readiness Report

**Audit Date:** 11 December 2026  
**Scope:** Deep-dive audit of Legal Metrology rule accuracy, OCR/image processing, 10-scenario validation matrix, data persistence, security/access control, and Smart India Hackathon (SIH26034) demonstration readiness.  
**Policy:** Zero unverified claims; every finding below is backed by direct code inspection and executed tests (`audit_l2.mjs`, `App.test.tsx`, `tsc -b`, `vite build`).

---

## 1. Features Genuinely Implemented

- **Mobile-First Multi-Role Shell (`src/styles/tokens.css`, `src/components/MobileShell.tsx`):** `393 × 852 px` Android frame, responsive across `360×800`, `412×915`, and desktop viewports with `0` horizontal overflow, `BottomNav`, `MobileHeader`, and accessible native `<dialog>` sheets/modals.
- **7-Step Connected Inspector Workflow (`src/screens/inspector/InspectorInspectionFlow.tsx`):** Carries product metadata, edited OCR fields, audit log entries, inspector decision, and physical weight measurement from Step 1 through Step 7 (Report).
- **Non-Punitive Low-Confidence Safeguard:** Fields with low OCR confidence (e.g., `62%` Consumer Care on `Golden Crunch Digestive Biscuits`) are marked `Unable to Verify` and never auto-confirmed as legal violations.
- **Post-Label Weight Verification Without Invented Tolerances:** Records declared vs. measured weight difference (`parsed - declaredQtyValue`), validates positive numeric input, and explicitly avoids inventing legal Maximum Permissible Error (MPE) tolerances.
- **Dynamic Seller Pre-Print & Listing Checks (`src/screens/seller/SellerApp.tsx`):** Computes preliminary score from product name, SI unit (`g|kg|ml|L` excluding `gm`), and positive MRP; compares Online Listing MRP/Qty against Package MRP/Qty.
- **Consumer Unit-Price Normalization & Localization (`src/screens/customer/CustomerApp.tsx`):** Normalizes unit prices (`₹/100g`, `₹/100ml`, `₹/L`, `₹/kg`), distinguishes Barcode Registry vs. Package OCR, marks user OCR corrections `Unverified`, and switches UI strings across `EN / HI / TA`.

---

## 2. Features That Are Simulations

- **Camera Capture & Smart Camera Feedback:** Uses SVG-rendered sample artwork (`src/components/PackageArtwork.tsx`) with simulated `Blur` and `Glare` toggles; does **not** invoke `navigator.mediaDevices.getUserMedia`.
- **OCR Extraction & Bounding Boxes:** Reads pre-authored `ocrFields` arrays from `src/data/mockData.ts` rather than running Tesseract, PaddleOCR, or a Vision API.
- **Legal Rule Version Engine (`LEGAL_RULES_DEMO`):** Displays 4 sample demo rule records (`v2024.2`, `v2023.1`, etc.) with `isDemoSample: true`.
- **Offline Mode & Sync Queue:** Simulates offline state and sync status transitions in React memory (`offlineQueue`); no IndexedDB, SQLite, or background sync worker exists.
- **PDF Report Export:** Renders an in-app `<dialog>` preview and shows a download toast; no `.pdf` binary is generated.
- **Authentication & Demo Login:** Accepts any/pre-filled credentials and routes to Role Selection in React state.
- **Seller Market Trends & Pack-Size Suggestions:** Hardcoded sample analytics explicitly labeled `Simulated Demo Data`.

---

## 3. Legal Validation Gaps

Direct inspection of `src/data/mockData.ts`, `src/screens/inspector/InspectorInspectionFlow.tsx`, and `src/screens/seller/SellerApp.tsx` identified the following legal accuracy gaps:

1. **Synthetic Rule Versions & Missing Clauses (`DEMO`):**
   - `LEGAL_RULES_DEMO` uses synthetic version tags (`v2024.2`, `v2024.1`, `v2023.1`, `v2021.1`, `v2020.4`, `v2019.2`, `v2018.0`) and synthetic effective dates (`2024-04-01`, `2023-01-01`) rather than official Gazette notification references (e.g., G.S.R. amendment citations).
   - `LM-PCR-2011-R6(1)(a)` (Manufacturer/Packer name & address) is cited on `ocrFields` in `mockData.ts` **but is missing** from `LEGAL_RULES_DEMO` in the Rule Engine screen.
2. **Hardcoded Small-Pack Exemption (`Rule 26`):**
   - In `InspectorInspectionFlow.tsx` (lines 772–780), `Rule 26 Small-Pack Exemption` is **hardcoded** to `"Not Applicable"` (`"Exemptions apply only to packages ≤ 10g/10ml"`). It does **not** dynamically evaluate `declaredQtyValue <= 10` if an inspector inspects a `5 g` or `10 ml` sachet.
3. **Historical Rule Version Snapshots:**
   - `INITIAL_CASES` stores `ruleVersionUsed: 'v2024.2'` as a display string, and offline cases store `'v2024.1 (Cached)'`, **but** clicking a historical case does not open or reconstruct the historical rule text from that version.
4. **Incomplete Rule Evaluation on Un-edited & Edited Fields:**
   - Un-edited fields in `Validation` simply display pre-authored `status` from `SAMPLE_PRODUCTS` rather than running a live rule evaluator.
   - `handleSaveFieldEdit` in `InspectorInspectionFlow.tsx` marks `"0 g"` as `Passed` (**false negative**, verified in `audit_l2.mjs`: `SCENARIO_ZERO_GRAM: FALSE_NEGATIVE_PASSED`) and unconditionally marks any non-empty edit to `mfg`, `care`, or `mrp` as `Passed`.
   - Seller `Pre-Print Label Check` gives `100 / 100` when Product Name, `200 g`, and MRP are valid (**false negative**, verified in `audit_l2.mjs`: `SELLER_PREPRINT_WITH_200G: 100/100`), because it does not check Manufacturer Address, Packing Date, Consumer Care, or `"Inclusive of all taxes"` wording.

---

## 4. OCR and Dataset Limitations

- **No Real Image Processing:** Zero calls to `getUserMedia`, Canvas pixel analysis, Tesseract.js, or cloud OCR endpoints exist in `src/`.
- **No Ground-Truth Evaluation Dataset:** Because all OCR outputs are pre-authored mock fields (`SAMPLE_PRODUCTS` in `src/data/mockData.ts`), **field-level Precision, Recall, and F1 cannot be measured** on this prototype. Any claim of OCR accuracy percentages (e.g., `94%`, `62%`) in the UI is **simulated sample metadata**, not a measured benchmark.
- **Image Variations:** Blur and glare are CSS visual overlays (`filter: blur(2.4px)` and linear-gradient glare) toggled by demo buttons; rotated images and skew correction are not implemented.

---

## 5. Persistence and Backend Limitations

Empirical verification in headless Chrome (`audit_l2.mjs`) confirmed:

- **Storage Mechanism:** `0` usage of `localStorage`, `sessionStorage`, `IndexedDB`, or backend APIs. All state lives in React `useState` hooks.
- **Page Refresh (`page.reload()`):** Wipes all created inspections, complaints, audit logs, and offline queue items, returning the app to the Splash screen.
- **In-Session Role Switching (`NEW_CASE_AFTER_ROLE_SWITCH: false`):** Switching from Inspector → Customer → Inspector **unmounts** `InspectorApp` and resets `cases` and `offlineQueue` to `INITIAL_CASES` / `INITIAL_OFFLINE_QUEUE`.
- **Cross-Role Isolation (`CustomerApp` ↔ `InspectorApp`):** Complaints submitted by a Customer are stored in `CustomerApp`'s local state and do **not** appear in Inspector's `Complaints` tab.
- **Duplicate Sync Prevention (`OFFLINE_QUEUE_COUNT_AFTER_DOUBLE_SYNC: 1`):** Clicking `Sync Now` repeatedly does not duplicate items in-memory, and `onSaveCase` deduplicates by `inspectionId`.

---

## 6. Security and Access Control

- **UI Routing Only (No Authorization):** Role selection (`role === 'inspector' | 'customer' | 'seller'` in `src/App.tsx`) is purely client-side React state. There is no authentication token, session cookie, or server-side RBAC.
- **Direct Screen Access:** Because there are no URL routes (single-page state machine), users cannot deep-link to restricted screens via URL, **but** any user can switch to Inspector, Customer, or Seller at will via Demo Login or `Switch Role`.
- **Hardcoded Demo Defaults:** `AuthScreens.tsx` pre-populates `employeeId = 'LM-INSP-2048'` and `password = '••••••••••'` for convenience. No real API keys, cloud secrets, or PII databases are exposed in the repo.

---

## 7. Validation Test Matrix Results (10 Scenarios)

| # | Scenario | Expected Behavior | Observed Result | Verdict |
|---|---|---|---|---|
| 1 | Correct & complete label (`Royal Aroma Turmeric 100g`) | All fields `Passed` | All 4 fields `Passed` | **PASS** (Sample data) |
| 2 | Missing mandatory declarations (Seller Pre-Print without Mfg/Date/Care) | Flag missing mandatory declarations | Scored `100 / 100` when `200 g` entered | **FAIL (False Negative)** |
| 3 | Incorrect quantity unit (`200 gm`) | Flag non-standard SI unit | Flagged `Possible Violation` (`R6(1)(c)`) | **PASS** |
| 4 | Invalid or missing MRP (`0` / `-5` in Seller Pre-Print; `0 g` in OCR edit) | Flag invalid MRP & zero qty | Seller flags invalid MRP; Inspector OCR edit `"0 g"` passed | **PARTIAL (False Negative on `0 g`)** |
| 5 | Missing manufacturer details (Inspector edits `mfg` to `"N/A"`) | Flag incomplete manufacturer | Marked `Passed` unconditionally on non-empty edit | **FAIL (False Negative)** |
| 6 | Missing / unclear consumer care (`62%` OCR confidence) | Do not auto-confirm violation | Marked `Unable to Verify` | **PASS** |
| 7 | Exempt package category (`≤ 10g / 10ml`, Rule 26) | Mark eligible declarations `Exempt` | Hardcoded `Not Applicable` regardless of quantity | **FAIL (Logic Gap)** |
| 8 | Low-confidence OCR (`62%`) + blurry side panel | Prompt retake; no violation proof | Camera prompts retake; Evidence Review protects field | **PASS** |
| 9 | Contradictory declarations (Mustard Oil MRP `₹195` vs Barcode `₹190`) | Flag for manual review | Inspector: `Needs Manual Review`; Customer: `Price Difference` | **PASS** |
| 10 | Corrected OCR value (`200 gm` → `200 g`) | Re-evaluate to `Passed` + audit log | Status updated to `Passed` & logged in Audit History | **PASS** |

---

## 8. Critical Issues to Resolve Before SIH Demonstration

1. **[P0 — Demo Reliability] Lift Shared State & Add `localStorage` Persistence:** Lift `cases`, `complaints`, and `offlineQueue` to `App.tsx` (or a React Context) backed by `localStorage` so that:
   - Complaints raised by a **Customer** immediately appear in the **Inspector** Complaints tab during a live demo!
   - Switching roles or refreshing the browser does **not** erase newly created inspections or offline queue items.
2. **[P0 — Legal Accuracy] Fix Validation False Negatives & Rule 26 Exemption:**
   - Reject `"0 g"` / non-positive quantities in `handleSaveFieldEdit` and check `mfg`/`care`/`mrp` formats instead of unconditionally marking any non-empty edit as `Passed`.
   - Evaluate `declaredQtyValue <= 10` dynamically for Rule 26 exemption.
   - Add `LM-PCR-2011-R6(1)(a)` to `LEGAL_RULES_DEMO` so every cited rule ID exists in the Rule Engine.
   - Add Manufacturer, Packing Date, and Consumer Care checks to Seller Pre-Print validation.
3. **[P1 — Transparency] Label All Demo Elements Clearly:** Keep explicit `DEMO / SAMPLE DATA` badges on `LEGAL_RULES_DEMO`, `SAMPLE_PRODUCTS`, and Seller Trends so judges never mistake simulated OCR/rules for live Gazette/Vision outputs.

---

## 9. Recommended Next Development Phase (Post-Prototype)

1. **Phase 1 (Live Demo Polish):** Shared `localStorage` state across roles + `jsPDF` real PDF export + optional `getUserMedia` camera capture.
2. **Phase 2 (Real OCR & Legal Engine):** Integrate PaddleOCR / Google Cloud Vision on a FastAPI backend, build a 50+ real Indian commodity label ground-truth dataset to benchmark field-level Precision/Recall/F1, and encode verified Legal Metrology (Packaged Commodities) Rules, 2011 clauses with official Gazette amendment dates.
3. **Phase 3 (Production Backend & Security):** PostgreSQL + Supabase/FastAPI with JWT RBAC, IndexedDB offline-first sync (`Workbox` / `Dexie.js`), and server-side audit trails.

---

## 10. Final Readiness Verdict

**Verdict: READY AS AN INTERACTIVE UI/UX CONCEPT PROTOTYPE — NOT YET READY AS A PRODUCTION OR LIVE-DATA SYSTEM.**

For the **SIH26034 presentation**, the UI/UX, 3-role mobile architecture, Smart Camera Feedback, and Evidence-Based Violation Review are strong and bug-free at the UI level. However, before live judging, you should **lift `cases` and `complaints` into shared `localStorage`-backed state** (so cross-role demos work seamlessly) and **fix the 3 validation false negatives** (`0 g`, Rule 26 dynamic check, and Seller mandatory fields), while being transparent with judges that OCR and legal rule records are currently simulated demo datasets.
