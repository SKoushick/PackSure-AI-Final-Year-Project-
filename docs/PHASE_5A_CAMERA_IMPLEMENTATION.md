# PackSure AI — Phase 5A: Real Camera Integration & Storage Implementation

**Phase:** 5A (Real Camera Capture & Image Quality Gate)  
**Status:** Completed (automated tests & debug APK build verified; physical camera capture requires connected Android hardware)  
**Date:** 11 December 2026  

---

## 1. Dependencies & Android Permissions

Added to `mobile/pubspec.yaml`:
- `camera: ^0.12.2` (resolves `camera_android_camerax: 0.7.6+4` on Android)
- `permission_handler: ^13.1.1`
- `image: ^4.13.1` (pure-Dart image decoding and pixel-level IQA)

Added to `mobile/android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-feature android:name="android.hardware.camera" android:required="false" />
```
No microphone/audio permission is requested (`ResolutionPreset.high`, `enableAudio: false`). No cloud storage or network upload permissions were added.

---

## 2. Architecture & Modules Implemented

1. **Permission Gateway (`mobile/lib/features/camera/domain/camera_permission_service.dart`)**
   - `CameraAccessStatus`: `granted`, `denied`, `permanentlyDenied`, `restricted`.
   - `CameraPermissionGateway` abstraction + `DeviceCameraPermissionGateway` backed by `permission_handler`, exposed via `cameraPermissionProvider` for clean Riverpod dependency injection and widget testing.

2. **Live Camera Screen (`mobile/lib/features/camera/presentation/package_camera_screen.dart`)**
   - `PackageCameraScreen(panelType: 'FRONT' | 'BACK' | 'SIDE')` returning `CapturedPanelResult`.
   - Implements `WidgetsBindingObserver` to dispose `CameraController` on `AppLifecycleState.inactive` and re-initialize on `AppLifecycleState.resumed`.
   - Handles permission-denied (`Grant Camera Permission`), permanently-denied (`Open App Settings`), and hardware/initialization errors (`Retry Camera`).
   - Displays live `CameraPreview` with package alignment frame, captures via `takePicture()`, immediately evaluates `ImageQualityService.assessBytes()`, and presents Retake / Accept controls.

3. **App-Private Storage & SQLite Persistence**
   - `AppFileStorage` (`mobile/lib/core/storage/app_file_storage.dart`) stores captured bytes under `<ApplicationSupportDirectory>/packsure_media/<inspectionId>/` and provides `resolveRelativePath()` and `deleteRelativePath()`.
   - `InspectionRepository` (`mobile/lib/core/repositories/packsure_repositories.dart`) stores relative paths and IQA metrics (`iqaStatus`, `blurScore`, `glarePct`, `luminanceMean`) in `InspectionImages` without storing image BLOBs in SQLite.
   - `deletePanelImage()` removes the DB row, deletes the app-private file safely, and writes a `DELETED_IMAGE` audit entry to `AuditLogs`.

4. **7-Step Inspector Workflow Integration (`mobile/lib/features/inspector/presentation/inspection_flow_screen.dart`)**
   - **Step 2 (Package Capture):** Replaced simulated switches with real `PackageCameraScreen` capture for `FRONT` (required), `BACK` (required), and `SIDE` (optional), with thumbnails, Retake, and Delete.
   - **Step 3 (Image Quality Gate):** Displays real `ImageQualityReport` metrics and issues. Blocks progression to Step 4 (`OCR Preparation (Demo)`) if any captured panel has `IMAGE_QUALITY_INSUFFICIENT` or `UNABLE_TO_ASSESS`, unless the inspector explicitly checks the override box and documents a rationale (minimum 5 characters), which is logged to `InspectorReviews` (`QUALITY_OVERRIDE`).
   - **Step 4 (OCR Preparation):** Remains the clearly labelled Phase 4B/5A demo placeholder; Google ML Kit OCR is deferred to Phase 5B.

---

## 3. Scope Boundaries & Limitations

- **Not Implemented in Phase 5A:** Google ML Kit OCR, cloud synchronization, new legal rules, automatic violation decisions, and PDF generation.
- **Physical Camera Hardware:** Automated widget tests verify permission states and no-camera error handling using `CameraPermissionGateway` and `availableCamerasOverride`; live sensor capture must be verified on a physical Android phone.
