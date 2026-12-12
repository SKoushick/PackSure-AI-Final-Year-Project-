# PackSure AI (SIH26034) — Flutter Project Structure

Feature-based Clean Architecture layout for the Phase 4+ Flutter application (`mobile/`):

```text
lib/
  core/
    database/        # Drift AppDatabase, DAOs, schemaVersion & SQLite migrations
    network/         # Optional Dio HTTP client, connectivity monitor (never required offline)
    security/        # flutter_secure_storage wrapper, local PIN/biometric gate, input sanitizers
    storage/         # App-private file manager for captured panel images & generated PDFs
    theme/           # Material 3 ThemeData matching PackSure palette (#142B4A, #138A83, #F5F7FA)
    utilities/       # SHA-256 helper, unit-price normalizer, date/locale formatters
    legal_engine/    # Deterministic Dart rule evaluator, temporal resolver & bundled verified JSON loader

  features/
    authentication/  # Local role selection, PIN lock, optional cloud JWT login
    inspector/       # 7-step inspection flow, dashboard, case history, risk queue, complaint triage
    customer/        # Home, product verification, unit-price comparison, EN/HI/TA localization
    seller/          # Dashboard, pre-print label check, fix suggestions, online listing check, analytics
    camera/          # Flutter camera controller, Front/Back/Side alignment overlay & capture state
    image_quality/   # OpenCV IQA interface (blur, glare, brightness, missing panel detection)
    ocr/             # OcrProvider abstraction + Google ML Kit Text Recognition + field parser
    product_verification/ # Barcode/GTIN lookup vs OCR declaration cross-check
    complaints/      # Shared local complaint creation, status history & Inspector linking
    reports/         # Flutter pdf package generator, evidence image embedding & share/export
    offline_sync/    # Drift sync queue, idempotency keys, exponential retry & status UI
    settings/        # Language toggle (EN/HI/TA), rule-bundle version info, backup/restore

  shared/
    models/          # Shared immutable Dart data classes (Freezed/Equatable)
    widgets/         # Reusable cards, status badges, bounding-box painter, bottom sheets
    services/        # AppLogger, Notification/Toast service

  main.dart          # ProviderScope + GoRouter + AppDatabase initialization
```
