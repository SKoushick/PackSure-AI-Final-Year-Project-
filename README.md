# PackSure AI — Intelligent Packaged Commodity Inspection & Legal Metrology Compliance System (SIH26034)

> **Academic Decision-Support Notice:** PackSure AI is an offline-first final-year engineering project built for **SIH26034**. It assists with packaged commodity label inspection under the **Legal Metrology (Packaged Commodities) Rules, 2011**, and **does not** provide official government certification, binding enforcement orders, or live government portal integration.

---

## 1. Real-World Problem & Objectives

Manual inspection of packaged retail commodities for mandatory declarations (Manufacturer/Packer/Importer, Net Quantity, Maximum Retail Price, Dates, Consumer Care, Country of Origin) is time-consuming, inconsistent across channels, and difficult to audit when legal rules change over time.

**PackSure AI** aims to:
1. Capture multi-panel package images offline with real pixel-level image quality feedback.
2. Extract declarations on-device using Google ML Kit Text Recognition v2 (with manual correction and audit preservation).
3. Validate declarations against a **deterministic, versioned Legal Metrology rule engine** that never executes unverified or pending amendments.
4. Preserve immutable inspection snapshots (`SHA-256`), support **Historical Inspection Replay**, and generate offline binary PDF reports.

---

## 2. User Modules

| Role | Capabilities | Status |
|---|---|---|
| **Inspector** | 7-step offline inspection workflow, real camera + pixel IQA, ML Kit OCR (Latin/Devanagari) + Tamil manual transcription, 8-field parser, Legal Rule Engine, Legal Rule Version Viewer, Historical Inspection Replay, Case History, Citizen Complaints, binary PDF reports | Implemented & tested (automated); physical USB device testing pending |
| **Customer** | English / Hindi / Tamil UI, local label verification advisory, unit-price comparison, local complaint submission & tracking | Implemented & tested locally; external barcode/GTIN registry is simulated/demo |
| **Seller / Manufacturer** | Pre-print retail & online-listing declaration checks via `LegalRuleEngineService`, stored in isolated `SellerLabelChecks` | Implemented & tested |

---

## 3. System Architecture & Technology Stack

- **Mobile App (`mobile/`):** Flutter + Dart (Material 3, Clean Architecture, `flutter_riverpod`, `go_router`).
- **Local Database:** SQLite via **Drift ORM** (`schemaVersion => 5`, 23 normalized tables, `PRAGMA foreign_keys = ON`, verified `v1..v5 -> v5` migrations).
- **Camera & Image Quality Assessment:** `camera` + `permission_handler` + pure-Dart `package:image` (Laplacian blur variance, luminance, glare percentage, resolution, orientation).
- **On-Device OCR:** `google_mlkit_text_recognition` v2 (Latin + Devanagari native dependency; explicit manual transcription fallback for Tamil, which ML Kit v2 does not support).
- **Deterministic Legal Rule Engine:** 12 verified/approved rules under `LegalRuleExecutionGuard`; 7 pending/conflicting/expired provisions (`G.S.R. 881(E)`, `128(E)`, `312(E)`, `418(E)`, `826(E)`, `Rule 6(1)(da)`, `Rule 26(e)`) remain guarded inactive.
- **Offline PDF Reports:** `pdf` package with bundled Noto Sans (English, Hindi, Tamil), embedded evidence images, snapshot & PDF SHA-256 hashes, and `REPLAY` report separation.
- **Reference Prototype (`src/`):** Original React + TypeScript + Vite prototype preserved untouched at the repository root.

---

## 4. Historical Inspection Replay & Offline-First Integrity

- Finalized inspections store complete serialized rule definitions (`LegalRuleVersionRecord.toSnapshotJson`) and SHA-256 hashes in `InspectionSnapshots`.
- `HistoricalReplayService` enforces `AppRole.inspector`, reconstructs original OCR & corrected values, verifies rule hashes, and returns `HISTORICAL_VERSION_UNAVAILABLE` if a historical rule is missing or hash-mismatched (never substituting current rules).
- Replays create separate `isReevaluation: true` validation rows and `REPLAY` PDFs marked `HISTORICAL REPLAY — NOT AN ORIGINAL INSPECTION REPORT`, leaving original records untouched.

---

## 5. Setup & Installation

### Prerequisites
- Flutter SDK (`^3.14.3` Dart SDK) & Java JDK 17
- Android SDK (`compileSdk 37` configured in `mobile/android/app/build.gradle.kts`)

### Run Tests & Build Debug APK
```powershell
cd mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter build apk --debug
```

To install on a USB-connected Android phone (see [docs/PHASE_6D_4_ANDROID_DEVICE_TESTING_GUIDE.md](docs/PHASE_6D_4_ANDROID_DEVICE_TESTING_GUIDE.md)):
```powershell
adb devices
flutter install --debug
```

---

## 6. Testing Results & Honest Limitations

- **Automated Checks:** `flutter analyze` (`0` issues), `flutter test` (**53/53 passed**), `flutter build apk --debug` succeeded.
- **Measured Processing Latencies (Windows Dart VM, `1920 × 1080` PNG):** IQA `187–255 ms`, Field Extraction `6–9 ms`, Legal Engine `2–4 ms`, PDF Generation `386–759 ms`.
- **Known Limitations:**
  - **No Physical Android Device Validation Yet:** `adb devices` was empty during automated verification; live camera capture, native ML Kit OCR, and Android PDF share sheet require on-device testing.
  - **No Real Annotated Dataset Yet:** `0` real product images exist in the repository; no OCR CER/WER or real-world accuracy metrics are claimed.
  - **Authentication:** `LocalAccessController` is a `LOCAL_DEMO` role switcher, not production cryptographic authentication.
  - **Pending Legal Amendments:** 2025–2026 Gazette notifications remain `PENDING_VERIFICATION` / `CONFLICTING_SOURCES` and inactive until raw official PDFs are inspected.

---

## 7. Screenshots (Placeholders)

> Physical Android device screenshots have not been captured yet (`adb devices` unavailable). Add verified device captures below after running on-device validation:
- `[Placeholder: Role Selection & Inspector Dashboard]`
- `[Placeholder: Smart Camera Capture & IQA Feedback]`
- `[Placeholder: On-Device OCR Review & Legal Validation]`
- `[Placeholder: Legal Rule Version Viewer & Historical Replay]`

---

## 8. Future Scope (Phase 7+)

- Physical Android device testing and real SKU dataset collection & annotation ([docs/DATASET_COLLECTION_PROTOCOL.md](docs/DATASET_COLLECTION_PROTOCOL.md)).
- Optional FastAPI + PostgreSQL backend ([contracts/openapi.yaml](contracts/openapi.yaml)), JWT RBAC, and idempotent multi-device cloud synchronization.
- Interactive Gazette PDF verification for pending 2025–2026 amendments.
