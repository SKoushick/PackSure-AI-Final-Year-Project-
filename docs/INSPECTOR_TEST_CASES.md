# PackSure AI — Inspector Test Cases Summary

**Date:** 13 December 2026  
**Automated Suite:** `flutter test` — **56/56 Passed** • `flutter analyze` — **0 Issues** • `dart format lib test` — **47 Files Clean**

- `test/inspector_rebuild_test.dart`: `v5 -> v6` migration, profile persistence, `ComplaintRepository` transitions, `InspectorShell` live dashboard & profile UI.
- `test/phase5a_camera_iqa_test.dart`: Camera permission states (`denied`, `permanentlyDenied`, no hardware), pixel IQA thresholds, image storage/deletion.
- `test/phase5b_ocr_test.dart`: ML Kit abstraction, Tamil unsupported fallback, field extraction, confidence handling, original vs corrected preservation.
- `test/phase5c_pdf_report_test.dart`: Binary A4 PDF generation, EN/HI/TA fonts, embedded images, snapshot & PDF SHA-256, non-overwrite regeneration.
- `test/phase6b_legal_rule_engine_test.dart`: 12 verified rules, 7 blocked pending/conflicting/expired rules, Rule 26(a) exemptions.
- `test/phase6c_integration_test.dart` & `phase6c_post_audit_test.dart`: `v1..v5 -> v5` migrations, Seller isolation, PDF history.
- `test/phase6d2_viewer_replay_test.dart`: Legal Rule Version Viewer filters/guards, Historical Replay (`HISTORICAL_VERSION_UNAVAILABLE`, hash mismatch, RBAC, `REPLAY` PDF).
- `test/phase6d3_reliability_validation_test.dart`: File-backed SQLite DB close/reopen recovery, sync deduplication, missing-image PDF resilience, 1080p latency benchmarks.
- `test/widget_test.dart`: End-to-end Splash → Role Select → Inspector/Customer(EN/HI/TA)/Seller navigation & `AppFileStorage` guards.
