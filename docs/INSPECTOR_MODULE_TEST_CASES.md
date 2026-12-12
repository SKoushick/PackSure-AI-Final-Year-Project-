# PackSure AI — Inspector Module Test Cases

**Date:** 12 December 2026  
**Automated Suite Status:** **56/56 Passed** (`flutter test`), **0** `flutter analyze` issues

---

| Test ID | Workflow | Expected Behavior | Actual Behavior | Test Performed | Result |
|---|---|---|---|---|---|
| **TC-01** | Inspector Profile & Identity | Demo Inspector profile loads/updates in SQLite `Users` with designation, department, office, jurisdiction, district, state, contact, and `AuditLogs` entry | Verified in `inspector_rebuild_test.dart` (`v5->v6` & widget test) | Automated unit + widget test | **Passed** |
| **TC-02** | Inspector Dashboard | Live SQLite counts (Total, Completed, Drafts, Violations, Manual Review, Complaints), High-Priority list, Recent Activity, and Empty State CTA | Verified in `inspector_rebuild_test.dart` & `widget_test.dart` | Automated widget test | **Passed** |
| **TC-03** | Draft Creation & Resumption | Step 1 saves/updates establishment, brand, barcode, batch, jurisdiction, notes without duplicate draft creation; drafts resume in `InspectionFlowScreen` | Verified via `updateDraftInspection` & `getInspectionById` in `inspector_rebuild_test.dart` | Automated repository test | **Passed** |
| **TC-04** | Camera & IQA Gate | Permission states, `FRONT`/`BACK`/`SIDE`/`EVIDENCE` capture, delete confirmation, blur/glare/luminance/res IQA | Permission UI & pixel IQA verified in `phase5a_camera_iqa_test.dart`; physical camera sensor **NOT TESTED** | Automated unit/widget test | **Passed (Automated)**; Physical **NOT TESTED** |
| **TC-05** | OCR & Declaration Review | Latin/Devanagari extraction, Tamil manual transcription fallback, original vs corrected preservation | Verified in `phase5b_ocr_test.dart`; native Android ML Kit **NOT TESTED** | Automated unit/widget test | **Passed (Automated)**; Physical **NOT TESTED** |
| **TC-06** | Legal Engine & Safeguards | 12 verified rules execute; 7 pending/conflicting/expired rules blocked; Rule 26(a) `<=10g` `EXEMPT` | Verified in `phase6b_legal_rule_engine_test.dart` & `phase6d3_reliability_validation_test.dart` | Automated unit test | **Passed** |
| **TC-07** | Weight Verification | Declared qty + unit (`g`/`kg`/`ml`/`L`), measured weight, scale ID, remarks, `MANUAL_REVIEW_REQUIRED` basis | Verified schema & repository persistence in `v5->v6` | Automated repository/DB test | **Passed** |
| **TC-08** | Complaint Management | Search, status filter (`RECEIVED`..`CLOSED`), priority + reason, remarks, status history, audit log, inspection creation | Verified in `inspector_rebuild_test.dart` | Automated repository test | **Passed** |
| **TC-09** | Finalization & Snapshot | Pre-finalization checklist guard, immutable `InspectionSnapshots`, SHA-256 hash, non-overwrite `isReevaluation` | Verified in `phase6c_integration_test.dart` & `phase6d2_viewer_replay_test.dart` | Automated integration test | **Passed** |
| **TC-10** | PDF Generation, Open & Share | Binary A4 PDF with EN/HI/TA fonts, embedded images, `REPLAY` banner; Android `FileProvider` `openPdf`/`sharePdf` | Binary PDF verified in `phase5c_pdf_report_test.dart`; Android `FileProvider` intent **NOT TESTED** | Automated PDF test; Physical **NOT TESTED** | **Passed (Automated)**; Physical **NOT TESTED** |
| **TC-11** | Database Migrations & Restart | `v1..v5 -> v6` migrations, fresh `v6`, file-backed DB close/reopen recovery | Verified in `phase6c_post_audit_test.dart`, `phase6d3_reliability_validation_test.dart`, `inspector_rebuild_test.dart` | Automated DB test | **Passed** |
