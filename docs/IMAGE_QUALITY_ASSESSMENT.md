# PackSure AI — On-Device Image Quality Assessment (IQA)

**Module:** `mobile/lib/features/image_quality/domain/image_quality_service.dart`  
**Implementation:** Pure-Dart pixel-level analysis via `package:image` (`4.13.1`) executed off the UI thread via `compute()`.

---

## 1. Why Pure-Dart Pixel Analysis Instead of OpenCV C++ NDK

- **Disk & Toolchain Constraint:** The development machine has `< 1.2 GB` free on `C:` and does not have Android NDK / CMake installed for native C++ OpenCV compilation.
- **Testability & Offline Determinism:** Pure-Dart `package:image` runs identically inside `flutter test` on Windows and on-device Android without native `.so` ABI packaging issues, while remaining behind `ImageQualityService` so an OpenCV FFI implementation can be swapped in later if required.

---

## 2. Measured Metrics & Thresholds

1. **Decode & Corruption Check:** Empty or undecodable bytes immediately return `ImageQualityVerdict.unableToAssess` (`UNABLE_TO_ASSESS`, `suitableForOcr = false`).
2. **Resolution & Orientation:** Checks `min(width, height) >= 480` and `max(width, height) >= 640`, and classifies `LANDSCAPE`, `PORTRAIT`, or `SQUARE`.
3. **Downsampling for Speed:** Resizes images larger than `512px` on the long edge before per-pixel loops.
4. **Brightness / Exposure:** Computes Rec. 601 luminance $Y = 0.299R + 0.587G + 0.114B$. Flags underexposure if mean luminance `< 45.0` and overexposure if `> 225.0`.
5. **Specular Glare:** Counts pixels where $Y > 242.0$ and chroma spread $(\max(R,G,B) - \min(R,G,B)) < 22.0$. Flags glare if percentage exceeds `6.0%`.
6. **Blur Detection (3×3 Discrete Laplacian Variance):** Computes $\nabla^2 Y = Y_{top} + Y_{bottom} + Y_{left} + Y_{right} - 4Y_{center}$ across interior pixels and takes $\mathrm{Var}(\nabla^2 Y) = E[(\nabla^2 Y)^2] - (E[\nabla^2 Y])^2$. Flags blurry images when variance `< 80.0`.

---

## 3. Verdicts & Legal Safeguard

- `goodQuality` (`PASS`): All checks pass; suitable for OCR.
- `retakeRecommended` (`IMAGE_QUALITY_INSUFFICIENT`): One or more quality thresholds failed; poor image quality is **never** treated as a legal violation.
- `unableToAssess` (`UNABLE_TO_ASSESS`): Empty, missing, or corrupt image bytes.
