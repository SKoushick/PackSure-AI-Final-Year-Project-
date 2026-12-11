# PackSure AI — Phase 5C: Offline PDF Inspection Report Implementation

**Phase:** 5C (Genuine Binary PDF Inspection Reports)  
**Date:** 12 December 2026  

---

## 1. Dependencies & Bundled Offline Fonts

- **PDF Engine:** `pdf: ^3.13.1` (pure-Dart offline binary PDF generator).
- **Bundled TTF Assets (`mobile/assets/fonts/`, declared in `mobile/pubspec.yaml`):**
  - `NotoSans-Regular.ttf` (Latin / English)
  - `NotoSansDevanagari-Regular.ttf` (Hindi / Devanagari fallback)
  - `NotoSansTamil-Regular.ttf` (Tamil manual transcription fallback)
- Zero network calls are made during font loading or PDF generation.

---

## 2. Architecture & Integrity Design

1. **Generator (`mobile/lib/features/reports/domain/inspection_pdf_generator.dart`):**
   - Generates A4 `pw.MultiPage` documents with consistent headers, footers, page numbers (`Page X of Y`), and an academic decision-support notice.
   - Embeds captured package images safely via `pw.MemoryImage` and falls back to an explicit `"Image unavailable (missing/corrupt)"` box if a local file is missing or unreadable.
2. **Database Schema v4 (`tables.dart`, `app_database.dart`):**
   - Added `snapshot_id`, `pdf_sha256`, `file_size_bytes`, and `report_status` (`FINALIZED` / `REGENERATED`) to `ReportRecords` with a `v3 → v4` migration (`from >= 2 && from < 4`).
3. **Storage & Non-Overwrite Regeneration (`app_file_storage.dart`, `packsure_repositories.dart`):**
   - `AppFileStorage.saveReportPdfArtifact()` writes each PDF to `<ApplicationSupportDirectory>/packsure_reports/<inspectionId>/report_<reportId>_<timestamp>.pdf`.
   - `ReportRepository.generatePdfReport()` computes `pdfSha256` over the finalized PDF bytes and stores it separately from `snapshotSha256`.
   - Regenerating a report creates a new `ReportRecords` row and new `.pdf` file without overwriting historical report records.
   - `verifyReportFile()` verifies file existence, `%PDF-` binary header, and `pdfSha256` match; `deleteReportRecord()` deletes the DB row, physical file, and writes a `DELETED_REPORT` audit log.
4. **Step 7 UI (`inspection_flow_screen.dart`):**
   - Finalization generates and saves a binary PDF report, displays both **Snapshot SHA-256** and **PDF File SHA-256**, and supports **Regenerate PDF (Keep History)** with a preserved report history list.
