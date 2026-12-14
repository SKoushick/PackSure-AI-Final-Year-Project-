# PackSure AI — Intelligent Packaged Commodity Inspection & Legal Metrology Compliance System (SIH26034)

> **Academic Decision-Support Notice:** PackSure AI is an offline-first final-year engineering project built for **Smart India Hackathon (SIH26034)**. It assists with packaged commodity label inspection under the **Legal Metrology (Packaged Commodities) Rules, 2011**, and **does not** provide official government certification, binding enforcement orders, or live government portal integration.

---

## 1. Real-World Problem & Solution

Inspecting packaged retail commodities for mandatory declarations (Manufacturer/Packer/Importer, Common/Generic Product Name, Net Quantity & Unit, Maximum Retail Price, Manufacturing/Packing Date, Best Before / Use By, Consumer Care, and Country of Origin) is manual, time-consuming, and difficult to audit when legal rules change over time.

**PackSure AI** solves this with an **Android-first, offline-first Flutter application** (`mobile/`) that:
1. Captures multi-panel package photographs (`FRONT`, `BACK`, `SIDE`, `EVIDENCE`) with real pixel-level Image Quality Assessment (IQA).
2. Runs **on-device Google ML Kit Text Recognition v2** (Latin & Devanagari) with bounding-box overlays, preserved raw OCR text, and manual correction workflows.
3. Evaluates declarations through a **deterministic, versioned Legal Metrology rule engine** that never executes pending, conflicting, or unverified amendments.
4. Stores immutable `SHA-256` inspection snapshots and supports **Historical Inspection Replay** using the exact rule definitions active at the inspection's reference date.
5. Generates **offline binary PDF inspection reports** with embedded evidence photos and Android `FileProvider` open/share support.

---

## 2. User Roles

| Role | Capabilities | Verification Status |
|---|---|---|
| **Legal Metrology Inspector** | 7-step inspection workflow, live camera capture + pixel IQA, on-device ML Kit OCR (Latin/Devanagari) + Tamil manual fallback, 8-field parser & manual correction, versioned Legal Rule Engine, Legal Rule Version Viewer, Historical Inspection Replay, Case History, Citizen Complaints, weight verification, binary PDF export | Automated tests passing; Camera, IQA, and Latin OCR physically verified on OnePlus 6 (`b7bad999`); Hindi/Tamil/PDF end-to-end physical checks tracked below |
| **Consumer / Citizen** | English / Hindi / Tamil UI, local label verification advisory, unit-price comparison, local complaint submission & tracking | Automated widget/integration tests passing; external GTIN/barcode registry is local demo data |
| **Product Seller / Packer** | Preliminary pre-print & e-commerce declaration checks via `LegalRuleEngineService`, stored in isolated `SellerLabelChecks` (never creates/modifies Inspector records) | Automated integration tests passing |

---

## 3. System Architecture & Technology Stack

| Component | Technology | Purpose |
|---|---|---|
| **Mobile UI & Navigation** | Flutter (`3.50.3`), Dart (`3.14.3`), Material 3, `flutter_riverpod`, `go_router` | Offline-first Android application with clean feature-based architecture |
| **Local Database** | SQLite + **Drift ORM** (`schemaVersion = 6`, `sqlite3_flutter_libs`) | 23 normalized tables, `PRAGMA foreign_keys = ON`, forward-only `v1..v6` migrations |
| **Camera & IQA** | `camera`, `permission_handler`, `package:image` | Live Android camera capture, EXIF orientation baking, Laplacian blur variance, luminance, glare %, resolution checks |
| **On-Device OCR** | `google_mlkit_text_recognition` v2 + `com.google.mlkit:text-recognition-devanagari:16.0.1` | Offline Latin & Devanagari recognition with bounding boxes and confidence scores; explicit manual transcription for Tamil |
| **Legal Rule Engine** | Pure Dart deterministic engine (`LegalRuleEngineService`) | 12 verified/approved rules under `LegalRuleExecutionGuard`; 7 pending/conflicting provisions guarded inactive |
| **PDF Reports** | `pdf` package + bundled Noto Sans (EN/HI/TA) + `MainActivity.kt` `FileProvider` | Offline binary PDF reports (`ORIGINAL` vs `REPLAY`) with `SHA-256` hashes and native Android open/share |
| **Reference Prototype** | React + TypeScript + Vite (`src/`) | Original web prototype preserved untouched at repository root |
| **Optional Future Backend** | Python, FastAPI, PostgreSQL, SQLAlchemy, Alembic (`backend/`) | Optional future multi-device sync schema; mobile app does not depend on it |

---

## 4. Verification Matrix (Automated vs Physical Device)

- **Automated Test Suite (`mobile/test/`):** `flutter analyze` (`0` issues) and `flutter test` (**57/57** tests passed) covering Drift `v1..v6` migrations, camera permissions, pixel IQA, ML Kit OCR engine & field extractor, legal rule execution guards, seller/inspector isolation, historical replay integrity, and binary PDF generation.
- **Physical Device Verification (OnePlus 6 `ONEPLUS A6000`, Android 11, `arm64-v8a`, serial `b7bad999`):**
  - **PASS:** App launch, Role Selection, Inspector Dashboard, Draft Creation & Resume, Runtime Camera Permission, Real `FRONT`/`BACK`/`SIDE`/`EVIDENCE` Capture, Preview/Retake/Accept, App-Private File Storage, Real-Image IQA + Poor-Quality Warning + Missing-Image Resilience, On-Device ML Kit Latin OCR (`MLKIT_V2_LATIN` with 22 text blocks & bounding boxes persisted to SQLite).
  - **PENDING (Physical Device):** End-to-end physical tap-through of manual OCR correction persistence, Hindi/Devanagari OCR on physical Hindi packaging, Tamil manual transcription fallback on physical device, and on-device PDF viewer/share sheet.

---

## 5. Installation & Setup

### Prerequisites
- **Flutter SDK:** `3.50.3` (Dart `3.14.3`)
- **Java JDK:** `17`
- **Android SDK:** `compileSdk 37` with Android platform-tools (`adb`)
- **Physical Android Device (recommended):** Android smartphone with USB debugging enabled (verified baseline: OnePlus 6, Android 11, `arm64-v8a`)

### Clone & Build

```bash
git clone https://github.com/SKoushick/PackSure-AI-Final-Year-Project-.git
cd PackSure-AI-Final-Year-Project-/mobile

flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

### Build & Install Android APK

```bash
# Debug APK (for USB testing)
flutter build apk --debug

# Release APK (uses debug signing fallback unless android/key.properties is configured)
flutter build apk --release

# Install on a connected Android device
adb devices
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

> **Environment Configuration:** The mobile app runs 100% offline and requires no `.env` file or API keys. See [.env.example](.env.example) only if working on the optional `backend/` schema.

---

## 6. Database, OCR & Security Notes

- **Database & Migrations:** Drift SQLite (`schemaVersion = 6`) initializes automatically on first launch (`packsure_ai_local.sqlite` in app-private storage) with local demo seed data and foreign-key enforcement.
- **OCR Language Limitations:** Google ML Kit Text Recognition v2 supports **Latin** and **Devanagari** (`com.google.mlkit:text-recognition-devanagari:16.0.1`) and **does not support Tamil script**. For Tamil labels, PackSure AI explicitly flags `MLKIT_V2_UNSUPPORTED_TAMIL`, preserves the original image, and provides manual transcription.
- **Safeguards:**
  - Low-confidence OCR suggestions (`LOW_CONFIDENCE`, `MANUAL_REVIEW_REQUIRED`, `UNABLE_TO_EXTRACT`) are never silently promoted to verified legal compliance.
  - Physical weight verification requires manual entry on a calibrated scale (`weight_verifications`) and is never inferred from OCR or images.
  - Historical Inspection Replay uses serialized rule snapshots and fails safely (`HISTORICAL_VERSION_UNAVAILABLE`) rather than substituting current rules.
- **Security & Privacy:** `LocalAccessController` provides a `LOCAL_DEMO` role switcher for academic demonstration — it is **not** production cryptographic authentication. All inspection images, SQLite records, and PDFs remain in Android app-private storage.

---

## 7. Known Limitations & Future Scope

- **No Real Annotated Dataset Yet:** No curated ground-truth commodity image dataset is bundled; OCR precision/recall/F1 metrics on diverse lighting and curved packaging are pending dataset collection (see `docs/DATASET_COLLECTION_PROTOCOL.md`).
- **Pending Gazette Amendments:** 7 provisions (`G.S.R. 881(E)`, `128(E)`, `312(E)`, `418(E)`, `826(E)`, `Rule 6(1)(da)`, `Rule 26(e)`) remain guarded inactive until verified against official Gazette PDFs.
- **Future Scope:** Optional FastAPI + PostgreSQL sync (`backend/`), production role-based authentication, Bluetooth weighing-scale integration, and a curated multi-script packaged commodity benchmark dataset.

---

## 8. Documentation & License

- Mobile setup & troubleshooting: [mobile/README.md](mobile/README.md)
- Architecture & database docs: [docs/FLUTTER_APPLICATION_ARCHITECTURE.md](docs/FLUTTER_APPLICATION_ARCHITECTURE.md), [docs/DATABASE_SCHEMA.md](docs/DATABASE_SCHEMA.md), [docs/LEGAL_COMPLIANCE_MATRIX.md](docs/LEGAL_COMPLIANCE_MATRIX.md)
- License: [MIT License](LICENSE)
