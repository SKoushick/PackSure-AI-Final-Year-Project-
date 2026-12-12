# PackSure AI — Inspector Module Implementation Plan (Phases 2–11)

**Date:** 12 December 2026  
**Target Device:** Connected `OnePlus6` (`b7bad999`) via ADB

---

## Execution Order

1. **Phase 2 (Database & State Foundation):**
   - Forward-only Drift `v5 -> v6` migration adding `establishment_name`, `establishment_address`, `district`, `jurisdiction`, `seller_or_manufacturer`, `brand_name`, `barcode`, `batch_number`, `inspection_location`, `inspection_notes` to `Inspections`, plus `remarks` and `legal_basis_status` to `WeightVerifications`, plus `InspectorProfiles` or `Users` metadata columns (`designation`, `department`, `office_name`, `jurisdiction`, `district`, `state`).
   - Add `v1..v6 -> v6` and `v5 -> v6` migration tests and fix isolated in-memory DB test lifecycle.
2. **Phase 3 (Inspector Identity & Dashboard):**
   - `InspectorProfile` provider & editable Demo Profile screen in Tab 5.
   - Live SQLite-computed Dashboard metrics, Recent Activity, High-Priority cases, Quick Actions, and Empty State CTA in Tab 1.
3. **Phase 4–5 (Inspection Creation, Draft Resume, Camera & OCR):**
   - Full Step 1 form + draft creation/update/resume in `InspectionFlowScreen`.
   - `EVIDENCE` panel support + delete confirmation dialog in Step 2.
4. **Phase 6–8 (Legal Review, Weight Verification, Complaints, Finalize & Android PDF Open/Share):**
   - Dynamic declared quantity/unit + unit selector + remarks + `MANUAL_REVIEW_REQUIRED` in Step 6 Weight Verification.
   - Full Complaint Detail & Status/Priority Management sheet in Tab 2.
   - Pre-finalization checklist summary in Step 6.
   - Android `FileProvider` + `MainActivity.kt` `MethodChannel` (`openPdf` / `sharePdf`) wired into Step 7 and Inspection Detail.
5. **Phase 9 (Inspection History & Offline Behavior):**
   - `InspectionDetailScreen` from Tab 3 (resumes `DRAFT`s, views evidence/audit/PDFs, opens `HistoricalReplayScreen`).
   - Date & jurisdiction filters in Tab 3.
6. **Phase 10–11 (Physical OnePlus 6 Validation & Final Audit):**
   - Run `flutter pub get`, `dart format`, `flutter analyze`, `flutter test`, `flutter build apk --debug`.
   - Install & test end-to-end on `b7bad999` (`OnePlus6`), collect `adb logcat`, fix any runtime issues, and write final documentation.
