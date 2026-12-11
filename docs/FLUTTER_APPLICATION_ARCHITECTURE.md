# PackSure AI (SIH26034) — Flutter Application Architecture & React Migration Mapping

**Stack:** Flutter + Dart + Material 3 + Clean Architecture + Riverpod + GoRouter + Drift (SQLite) + ML Kit + OpenCV + Flutter `pdf`.

---

## 1. Flutter Clean Architecture Layers

1. **Presentation Layer (`lib/features/<feature>/presentation/`):**
   - Material 3 Android-first screens, responsive layouts, bottom navigation (`Inspector`, `Customer`, `Seller`), bottom sheets, and `GoRouter` role-guarded routes.
   - Riverpod `Notifier` / `AsyncNotifier` controllers consuming domain use-cases.
2. **Domain Layer (`lib/features/<feature>/domain/`):**
   - Pure Dart entities, repository interfaces, and deterministic Legal Rule Engine evaluators (zero Flutter/SQLite imports).
3. **Data Layer (`lib/features/<feature>/data/` & `lib/core/`):**
   - Drift DAOs (`SQLite`), app-private `FileStorageService`, `OcrProvider` abstraction (default: `MlKitOcrProvider`), `ImageQualityService` (OpenCV FFI/platform channel), `PdfReportService`, and optional `Dio` sync client.

---

## 2. Existing React Prototype → Flutter Migration Mapping

The existing React prototype in `src/` is preserved as the behavioral reference until Flutter passes all acceptance tests.

| Existing React Feature | Existing Screen / Component | Target Flutter Screen | Flutter Widget / Service | Local Database Requirement | Test Requirement |
|---|---|---|---|---|---|
| **Splash, Welcome, Login & Role Select** | `src/screens/AuthScreens.tsx` | `SplashScreen`, `RoleSelectScreen`, `PinLockScreen` | `AuthController` (Riverpod), `GoRouter` redirect | `users`, `local_roles` (SQLite) + `flutter_secure_storage` | Widget test + role-guard test |
| **Inspector Home & Dashboard** | `src/screens/inspector/InspectorApp.tsx` | `InspectorDashboardScreen` | `InspectorStatsProvider` (SQLite queries) | Live `COUNT(*)` from `inspections` & `complaints` | DB query unit test + widget test |
| **Start Inspection (Step 1)** | `InspectorInspectionFlow.tsx` (`start`) | `StartInspectionScreen` | `InspectionDraftNotifier` | Insert `DRAFT` row in `inspections` | Form validation + Drift insert test |
| **Smart Camera & IQA (Step 2)** | `InspectorInspectionFlow.tsx` (`camera`) + `PackageArtwork.tsx` | `SmartCameraScreen` | `camera` plugin + `OpenCvIqaService` | `inspection_images` (rel path + blur/glare scores) | IQA blur/glare rejection test |
| **On-Device OCR & Edit (Step 3)** | `InspectorInspectionFlow.tsx` (`ocr`) | `OcrExtractionScreen` | `OcrProvider` (ML Kit) + `BoundingBoxOverlayPainter` | `ocr_extractions`, `extracted_declarations` | Low-confidence `UNABLE_TO_VERIFY` test |
| **Legal Validation & Rule 26 (Step 4)** | `InspectorInspectionFlow.tsx` (`validation`) + `validation.ts` | `LegalValidationScreen` | `DartLegalRuleEngine` | `legal_rule_versions`, `validation_results` | Rule 26 & `0 g` / negative qty tests |
| **Evidence Review & Override (Step 5)** | `InspectorInspectionFlow.tsx` (`evidence`) | `EvidenceReviewScreen` | `EvidenceHighlightCanvas` + `OverrideDialog` | `violations`, `inspector_reviews`, `audit_logs` | Audit trail `prev -> new` test |
| **Weight Verification (Step 6)** | `InspectorInspectionFlow.tsx` (`weight`) | `WeightVerificationScreen` | `WeightInputForm` | `weight_verifications` | Positive numeric validation test |
| **PDF Inspection Report (Step 7)** | `InspectorInspectionFlow.tsx` (`report`) | `InspectionReportScreen` | `PdfReportService` (`pdf` + `printing`/`share_plus`) | `inspection_snapshots` (SHA-256) + `report_records` | Offline PDF generation & file check |
| **Rule Engine, Risk & Offline Queue** | `InspectorApp.tsx` (`rules`, `risk`, `offline`) | `RuleLibraryScreen`, `RiskPriorityScreen`, `OfflineSyncScreen` | `RuleRepository`, `RiskScoringService`, `SyncQueueService` | `legal_rule_versions`, `offline_sync_queue` | Offline restart + duplicate sync test |
| **Customer Verify, Compare, Complaints, EN/HI/TA** | `src/screens/customer/CustomerApp.tsx` | `CustomerHomeScreen`, `CustomerScanScreen`, `CompareScreen`, `ComplaintTrackerScreen` | `ProductVerifyService`, `UnitPriceCalculator`, `AppLocalizations` | `complaints`, `complaint_status_history`, `extracted_declarations` (`USER_CORRECTION`) | EN/HI/TA localization + complaint persistence test |
| **Seller Pre-Print, Listing & Analytics** | `src/screens/seller/SellerApp.tsx` | `SellerDashboardScreen`, `PrePrintCheckScreen`, `ListingCheckScreen` | `SellerPrePrintService` (with Non-Certification banner) | `seller_label_checks` | Missing Mfg/Care test + disclaimer check |
