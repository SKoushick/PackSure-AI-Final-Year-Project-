# PackSure AI — Phase 5B: Google ML Kit On-Device OCR Implementation

**Phase:** 5B (On-Device OCR Integration)  
**Date:** 12 December 2026  

---

## 1. Selected Packages & Native Configuration

- **Flutter Plugin:** `google_mlkit_text_recognition: ^1.0.3` (uses `google_mlkit_commons: 1.0.3`, Google ML Kit Text Recognition v2).
- **Android Native Dependencies:**
  - Latin script (`com.google.mlkit:text-recognition:16.0.1`) bundled by the plugin.
  - Devanagari script (`com.google.mlkit:text-recognition-devanagari:16.0.1`) explicitly added in `mobile/android/app/build.gradle.kts` (`dependencies { implementation("com.google.mlkit:text-recognition-devanagari:16.0.1") }`).
- **Offline Operation:** All text recognition runs locally via `InputImage.fromFilePath(...)`. No images or OCR payloads are uploaded to any cloud service.

---

## 2. Script Support & Tamil Limitation

- **English / Latin (`OcrScriptMode.latin`):** Supported via `TextRecognitionScript.latin`.
- **Hindi / Devanagari (`OcrScriptMode.devanagari`):** Supported on Android via `TextRecognitionScript.devanagiri` + native Devanagari dependency.
- **Tamil (`OcrScriptMode.tamilUnsupported`):** Google ML Kit Text Recognition v2 does **not** list Tamil script as supported.
  - When Tamil is selected, `MlKitOnDeviceOcrEngine` does **not** invoke ML Kit and returns `isUnsupportedScript: true` (`MLKIT_V2_UNSUPPORTED_TAMIL`).
  - Original captured images are preserved in app-private storage.
  - `OcrReviewPanel` displays an explicit Tamil unsupported banner and enables manual transcription (`Transcribe`).
  - Unrecognized Tamil text is never treated as an empty declaration or legal violation (`UNABLE_TO_VERIFY`).
  - The app's Tamil UI localization remains completely independent of OCR script support.

---

## 3. Database Schema (v2 → v3) & Repository Architecture

- Reused `OcrExtractions`, `ExtractedDeclarations`, `InspectionImages`, and `OcrRepository`.
- **Schema v3 Migration (`app_database.dart`, `tables.dart`):** Added 5 columns to `extracted_declarations`:
  - `source_image_id` (FK to `inspection_images(id)`)
  - `ocr_confidence` (nullable `REAL` — never invented if recognizer returns `null`)
  - `field_extraction_confidence` (nullable `REAL` — kept separate from OCR confidence)
  - `extraction_status` (`HIGH_CONFIDENCE | LOW_CONFIDENCE | MANUAL_REVIEW_REQUIRED | UNABLE_TO_EXTRACT | UNSUPPORTED_SCRIPT`)
  - `script_code` (`LATIN | DEVANAGARI | TAMIL_UNSUPPORTED`)
- **Caching:** `InspectionOcrService` checks `OcrRepository.getLatestExtractionForImage(inspectionImageId, engineName)` so identical panel images are not re-processed unnecessarily unless the inspector triggers **Run On-Device ML Kit OCR** (`forceReprocess: true`) or retakes the image.
- **Lifecycle:** `MlKitOnDeviceOcrEngine` lazily initializes recognizers and disposes them via Riverpod `ref.onDispose(engine.dispose)`.
