# PackSure AI — Google ML Kit Integration Report

**Date:** 13 December 2026  
**Plugin:** `google_mlkit_text_recognition: ^1.0.3` (`mobile/pubspec.yaml`)  
**Native Android Dependency:** `com.google.mlkit:text-recognition-devanagari:16.0.1` (`mobile/android/app/build.gradle.kts`)

---

## 1. Architecture

- **Abstraction:** `OnDeviceOcrEngine` (`mobile/lib/features/ocr/domain/ocr_engine.dart`).
- **Implementation:** `MlKitOnDeviceOcrEngine` using Google ML Kit Text Recognition v2 (`TextRecognizer(script: TextRecognitionScript.latin)` and `TextRecognitionScript.devanagiri`), with `InputImage.fromFilePath(filePath)` (native Android EXIF rotation handling), block/line bounding-box extraction, nullable line confidence mapping, and `dispose()` cleanup via Riverpod `ref.onDispose`.
- **Pipeline & Field Extraction:** `InspectionOcrService` + `DeclarationFieldExtractor` extract `manufacturer`, `product_name`, `net_qty`, `mrp`, `mfg_date`, `best_before`, `consumer_care`, and `country_of_origin`, preserving original OCR text separately from Inspector corrections (`OcrReviewPanel` + `ExtractedDeclarations`).
- **Tamil Script Handling:** Google ML Kit Text Recognition v2 does not support Tamil script (`MLKIT_V2_UNSUPPORTED_TAMIL`); the original image is preserved and manual transcription is used without generating false violations.

## 2. Verification Status

- **Automated Tests (`phase5b_ocr_test.dart`, `phase6d3_reliability_validation_test.dart`):** Passed (`56/56` suite green).
- **Physical OnePlus 6 ML Kit Inference:** **NOT TESTED** (`b7bad999` disconnected before APK installation).
