# PackSure AI — Project Demonstration Guide (SIH26034)

## 1. Introduction
- **Project:** PackSure AI — Intelligent Packaged Commodity Inspection and Legal Metrology Compliance System (`SIH26034`).
- **Problem:** Manual inspection of packaged commodities under the **Legal Metrology (Packaged Commodities) Rules, 2011** is slow, error-prone, and lacks traceable evidence when declarations are small, multilingual, or amended over time.
- **Target Users:** Legal Metrology Inspectors (field inspection & audit), Consumers (pre-purchase verification & complaints), and Sellers/Manufacturers (pre-print & online listing checks).
- **Scope Note:** PackSure AI is an academic decision-support system; it does not claim official government certification or live enforcement integration.

## 2. Proposed Solution & System Architecture
PackSure AI is an **offline-first, local-first Flutter Android application** (`Clean Architecture`, Riverpod, GoRouter, Material 3) backed by a **23-table Drift SQLite database**:
- **Camera & IQA:** `camera` plugin + pure-Dart `package:image` pixel-level blur, luminance, glare, and resolution checks before OCR.
- **On-Device OCR:** Google ML Kit Text Recognition v2 (Latin + Devanagari) + deterministic 8-field `DeclarationFieldExtractor` + manual transcription fallback for Tamil.
- **Deterministic Legal Rule Engine:** Versioned rule catalog with `LegalRuleExecutionGuard` (enforcing `VERIFIED_OFFICIAL`, `APPROVED`, effective-date windows, and applicability), Rule 26(a) exemption evaluation, and `InspectionSnapshots` (SHA-256).
- **Offline Binary PDF Reports:** `pdf` package with bundled Noto Sans (EN/HI/TA), embedded panel images, 7 structured sections, and `REPLAY` report separation.

## 3. User Modules
- **Inspector:** 7-step inspection workflow, Case History, Citizen Complaints, Legal Rule Version Viewer, and Historical Inspection Replay.
- **Customer:** English/Hindi/Tamil interface, advisory label check, unit-price comparison, local complaint submission, and complaint tracking.
- **Seller / Manufacturer:** Pre-print retail and online listing checks using the same `LegalRuleEngineService`, stored separately in `SellerLabelChecks`.

## 4. Step-by-Step Inspector Demonstration Script
1. Launch PackSure AI and select **Legal Metrology Inspector** on the Role Selection screen (`LOCAL_DEMO`).
2. Tap **Start New Inspection**, enter product details (e.g., *HarvestBite Oat Cookies*, *Biscuits*, *Pre-packed Retail Pouch*, *RETAIL*).
3. Capture/attach `FRONT`, `BACK`, and optional `SIDE` images and review **Smart Camera IQA** feedback.
4. Run **OCR & Declaration Extraction**, inspect OCR vs. field confidence, and demonstrate manual correction while preserving original OCR text.
5. Run **Legal Validation** to show rule-by-rule outcomes (`COMPLIANT`, `POTENTIAL_NON_COMPLIANCE`, `EXEMPT`, `UNABLE_TO_VERIFY`, `MANUAL_REVIEW_REQUIRED`) and explain why pending 2025–2026 amendments remain inactive.
6. Record inspector review decision and **Finalize & Generate PDF** (producing an immutable snapshot SHA-256 and binary PDF).
7. Open **Tab 1 → Open Legal Rule Version Viewer** to demonstrate filter chips and date-specific rule evaluation.
8. Open **Tab 3 → Case History**, tap the finalized inspection, enter a **Replay Reason**, run **Historical Replay**, toggle the advisory current-rule comparison, and generate a **`REPLAY` PDF** showing the original inspection and PDF remain untouched.

## 5. Measured Results & Honest Limitations
- **Automated Verification:** `flutter analyze` (`0` issues), `flutter test` (**53/53 passed**), `flutter build apk --debug` succeeded.
- **Measured Latencies (Windows Dart VM, `1920 × 1080` PNG):** IQA `190 ms` (187–255 ms across runs), Field Extraction `6–9 ms`, Legal Engine `2–4 ms`, PDF Generation `386–759 ms`.
- **Limitations:** Physical Android device testing (`adb devices` empty) and real annotated SKU dataset collection (`0` images) are pending; `LOCAL_DEMO` role switching is not cryptographic authentication; 7 pending/conflicting 2025–2026 Gazette items remain inactive; Phase 7 cloud sync is not started.
