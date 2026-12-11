# PackSure AI — Phase 5B OCR Testing & Evaluation

**Date:** 12 December 2026  

---

## 1. Test Separation

| Category | What Was Tested | Environment | Status |
|---|---|---|---|
| **Unit Tests** | English & Hindi field extraction, null-confidence preservation, low-confidence & missing-field safeguards, Tamil `UNSUPPORTED_SCRIPT` handling, corrupt/missing/0-byte image error handling | `flutter test` (Windows host, `DeclarationFieldExtractor` & `MlKitOnDeviceOcrEngine` edge paths) | Passed |
| **Integration Tests** | Multi-panel (`FRONT` + `BACK`) `InspectionOcrService` caching (`reusedCachedCount == 2`), SQLite persistence (`OcrExtractions` + `ExtractedDeclarations`), original vs corrected value preservation, Drift v2 → v3 migration | `flutter test` (`NativeDatabase.memory()` & temp SQLite file) | Passed |
| **Widget Tests** | `OcrReviewPanel` Tamil banner, separate OCR/Field confidences, Accept / Transcribe / Unreadable / Not Present actions | `flutter test` | Passed |
| **Physical Device OCR Tests** | Live camera capture + on-device Google ML Kit v2 Latin & Devanagari model execution on real packaged commodity labels | Physical Android device via `adb` | Pending (`adb devices` empty — no physical phone attached) |

---

## 2. Accuracy & Limitations

- **No Fabricated Accuracy Claims:** Because `0` physical SKU images have been benchmarked on a live Android ML Kit runtime yet, field-level precision/recall/F1 and CER/WER on held-out packaged commodity photos remain unmeasured (`PENDING_PHYSICAL_EVALUATION`).
- **Known Limitations:**
  - Google ML Kit Text Recognition v2 does not support Tamil script; Tamil labels require manual transcription.
  - Curved, crinkled, or low-contrast pouches may require multiple angles or manual correction.
  - `TextLine.confidence` is Android-only in ML Kit v2 and may be `null` on some devices/platforms; the app treats `null` as `MANUAL_REVIEW_REQUIRED`.
