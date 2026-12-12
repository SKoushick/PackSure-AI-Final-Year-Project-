import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/database/app_database.dart';

class ReportImageEvidence {
  const ReportImageEvidence({
    required this.image,
    required this.bytes,
    required this.fileAvailable,
  });

  final InspectionImage image;
  final Uint8List? bytes;
  final bool fileAvailable;
}

class ReportValidationEntry {
  const ReportValidationEntry({
    required this.result,
    this.ruleCode,
    this.clauseReference,
    this.versionTag,
    this.verificationStatus,
    this.approvalStatus,
    this.evidenceSummary,
  });

  final ValidationResult result;
  final String? ruleCode;
  final String? clauseReference;
  final String? versionTag;
  final String? verificationStatus;
  final String? approvalStatus;
  final String? evidenceSummary;
}

class InspectionReportPayload {
  const InspectionReportPayload({
    required this.reportId,
    required this.reportStatus,
    required this.generatedAtUtc,
    required this.appVersion,
    required this.inspection,
    required this.inspectorName,
    required this.inspectorRole,
    required this.snapshot,
    required this.images,
    required this.declarations,
    required this.validations,
    required this.reviews,
    required this.weightVerifications,
    required this.auditLogs,
    this.locationText,
    this.replayReason,
    this.unavailableHistoricalRules = const [],
  });

  final String reportId;
  final String reportStatus;
  final DateTime generatedAtUtc;
  final String appVersion;
  final Inspection inspection;
  final String inspectorName;
  final String inspectorRole;
  final InspectionSnapshot? snapshot;
  final List<ReportImageEvidence> images;
  final List<ExtractedDeclaration> declarations;
  final List<ReportValidationEntry> validations;
  final List<InspectorReview> reviews;
  final List<WeightVerification> weightVerifications;
  final List<AuditLog> auditLogs;
  final String? locationText;
  final String? replayReason;
  final List<String> unavailableHistoricalRules;
}

class _LoadedPdfFonts {
  const _LoadedPdfFonts({required this.base, required this.fallbacks});

  final pw.Font base;
  final List<pw.Font> fallbacks;
}

class InspectionPdfGenerator {
  InspectionPdfGenerator({this.assetDirOverride});

  final String? assetDirOverride;

  Future<_LoadedPdfFonts> _loadFonts() async {
    Future<pw.Font?> loadTtf(String assetPath, String fileName) async {
      try {
        if (assetDirOverride != null) {
          final f = File('$assetDirOverride/$fileName');
          if (await f.exists()) {
            final bytes = await f.readAsBytes();
            return pw.Font.ttf(ByteData.sublistView(bytes));
          }
        }
        final data = await rootBundle.load(assetPath);
        return pw.Font.ttf(data);
      } catch (_) {
        // Fallback for headless dart test environments without Flutter asset bundle
        final localFile = File('assets/fonts/$fileName');
        if (await localFile.exists()) {
          final bytes = await localFile.readAsBytes();
          return pw.Font.ttf(ByteData.sublistView(bytes));
        }
        return null;
      }
    }

    final latin = await loadTtf(
      'assets/fonts/NotoSans-Regular.ttf',
      'NotoSans-Regular.ttf',
    );
    final devanagari = await loadTtf(
      'assets/fonts/NotoSansDevanagari-Regular.ttf',
      'NotoSansDevanagari-Regular.ttf',
    );
    final tamil = await loadTtf(
      'assets/fonts/NotoSansTamil-Regular.ttf',
      'NotoSansTamil-Regular.ttf',
    );

    final base = latin ?? pw.Font.helvetica();
    final fallbacks = <pw.Font>[?devanagari, ?tamil];
    return _LoadedPdfFonts(base: base, fallbacks: fallbacks);
  }

  Future<Uint8List> buildPdf(InspectionReportPayload payload) async {
    final fonts = await _loadFonts();
    final theme = pw.ThemeData.withFont(
      base: fonts.base,
      bold: fonts.base,
      italic: fonts.base,
      boldItalic: fonts.base,
      fontFallback: fonts.fallbacks,
    );

    final doc = pw.Document(
      title:
          'PackSure AI Inspection Report ${payload.inspection.inspectionCode}',
      author: payload.inspectorName,
      creator: 'PackSure AI Mobile (${payload.appVersion})',
      theme: theme,
    );

    final navy = PdfColor.fromInt(0xFF142B4A);
    final teal = PdfColor.fromInt(0xFF138A83);
    final border = PdfColor.fromInt(0xFFCBD5E1);
    final bgLight = PdfColor.fromInt(0xFFF8FAFC);
    final warnBg = PdfColor.fromInt(0xFFFEF6E6);
    final warnBorder = PdfColor.fromInt(0xFFD99A25);

    final manufacturerDecl = _findDeclValue(
      payload.declarations,
      'manufacturer',
    );
    final imagePanelById = {
      for (final e in payload.images) e.image.id: e.image.panelType,
    };

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(32, 48, 32, 44),
        header: (ctx) => pw.Container(
          margin: const pw.EdgeInsets.only(bottom: 10),
          padding: const pw.EdgeInsets.only(bottom: 6),
          decoration: pw.BoxDecoration(
            border: pw.Border(bottom: pw.BorderSide(color: navy, width: 1.2)),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'PackSure AI — Packaged Commodity Inspection Report',
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                  color: navy,
                ),
              ),
              pw.Text(
                'Report ID: ${payload.reportId}',
                style: const pw.TextStyle(
                  fontSize: 8,
                  color: PdfColors.grey700,
                ),
              ),
            ],
          ),
        ),
        footer: (ctx) => pw.Container(
          margin: const pw.EdgeInsets.only(top: 10),
          padding: const pw.EdgeInsets.only(top: 6),
          decoration: pw.BoxDecoration(
            border: pw.Border(top: pw.BorderSide(color: border, width: 0.8)),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'Offline Decision-Support Report • Not Official Government Certification',
                style: const pw.TextStyle(
                  fontSize: 8,
                  color: PdfColors.grey700,
                ),
              ),
              pw.Text(
                'Page ${ctx.pageNumber} of ${ctx.pagesCount}',
                style: const pw.TextStyle(
                  fontSize: 8,
                  color: PdfColors.grey700,
                ),
              ),
            ],
          ),
        ),
        build: (ctx) => [
          if (payload.reportStatus == 'REPLAY')
            pw.Container(
              padding: const pw.EdgeInsets.all(8),
              margin: const pw.EdgeInsets.only(bottom: 8),
              decoration: pw.BoxDecoration(
                color: PdfColor.fromInt(0xFFFDECEC),
                border: pw.Border.all(
                  color: PdfColor.fromInt(0xFFC84B4B),
                  width: 1.0,
                ),
                borderRadius: pw.BorderRadius.circular(4),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'HISTORICAL REPLAY — NOT AN ORIGINAL INSPECTION REPORT',
                    style: pw.TextStyle(
                      fontSize: 9.5,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColor.fromInt(0xFFC84B4B),
                    ),
                  ),
                  if (payload.unavailableHistoricalRules.isNotEmpty)
                    pw.Padding(
                      padding: const pw.EdgeInsets.only(top: 4),
                      child: pw.Text(
                        'INCOMPLETE / UNAVAILABLE HISTORICAL VERSIONS (${payload.unavailableHistoricalRules.join(', ')}): Evaluated as HISTORICAL_VERSION_UNAVAILABLE without substituting current rules.',
                        style: const pw.TextStyle(fontSize: 8.5),
                      ),
                    ),
                ],
              ),
            ),

          // Disclaimer Banner
          pw.Container(
            padding: const pw.EdgeInsets.all(8),
            margin: const pw.EdgeInsets.only(bottom: 12),
            decoration: pw.BoxDecoration(
              color: warnBg,
              border: pw.Border.all(color: warnBorder, width: 0.8),
              borderRadius: pw.BorderRadius.circular(4),
            ),
            child: pw.Text(
              'ACADEMIC DECISION-SUPPORT NOTICE: Generated offline on-device. Demo / unverified rules are explicitly tagged and must not be treated as official Legal Metrology certification or binding enforcement orders.',
              style: const pw.TextStyle(fontSize: 8.5),
            ),
          ),

          // Section 1: Report Identification
          _sectionHeader('1. Report Identification', navy, teal),
          _kvTable(
            [
              [
                'Report Title',
                'PackSure AI — Legal Metrology Inspection Report',
              ],
              ['Report ID', payload.reportId],
              ['Report Status', payload.reportStatus],
              if (payload.replayReason != null &&
                  payload.replayReason!.trim().isNotEmpty)
                ['Replay Reason', payload.replayReason!.trim()],
              ['Inspection ID', payload.inspection.id],
              ['Inspection Code', payload.inspection.inspectionCode],
              ['Generated At (UTC)', payload.generatedAtUtc.toIso8601String()],
              ['Application Version', payload.appVersion],
            ],
            border,
            bgLight,
          ),
          pw.SizedBox(height: 12),

          // Section 2: Inspection Details
          _sectionHeader('2. Inspection Details', navy, teal),
          _kvTable(
            [
              [
                'Local Inspector Identity',
                '${payload.inspectorName} (${payload.inspection.inspectorId}) [${payload.inspectorRole}]',
              ],
              ['Inspection Reference Date', payload.inspection.referenceDate],
              ['Product Name', payload.inspection.productName],
              [
                'Category / Package Type',
                '${payload.inspection.category} • ${payload.inspection.packageType}',
              ],
              ['Sale Channel', payload.inspection.saleChannel],
              if (manufacturerDecl != null && manufacturerDecl.isNotEmpty)
                ['Manufacturer / Packer / Importer', manufacturerDecl],
              if (payload.locationText != null &&
                  payload.locationText!.trim().isNotEmpty)
                ['Recorded Location', payload.locationText!.trim()],
            ],
            border,
            bgLight,
          ),
          pw.SizedBox(height: 12),

          // Section 3: Package Evidence
          _sectionHeader('3. Package Evidence', navy, teal),
          if (payload.images.isEmpty)
            pw.Text(
              'No package images attached to this inspection.',
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
            )
          else
            ...payload.images.map(
              (ev) => _buildImageEvidenceBlock(ev, border, bgLight),
            ),
          pw.SizedBox(height: 12),

          // Section 4: OCR Extraction
          _sectionHeader('4. OCR Extraction & Declarations', navy, teal),
          if (payload.declarations.isEmpty)
            pw.Text(
              'No OCR declarations recorded for this inspection.',
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
            )
          else
            _buildDeclarationsTable(
              payload.declarations,
              imagePanelById,
              navy,
              border,
              bgLight,
            ),
          pw.SizedBox(height: 12),

          // Section 5: Legal Validation
          _sectionHeader(
            '5. Legal Validation (Versioned Rule Engine)',
            navy,
            teal,
          ),
          if (payload.validations.any(
            (v) =>
                v.verificationStatus == 'PENDING_VERIFICATION' ||
                v.verificationStatus == 'CONFLICTING_SOURCES' ||
                v.verificationStatus == 'DEMO_ONLY',
          ))
            pw.Container(
              padding: const pw.EdgeInsets.all(6),
              margin: const pw.EdgeInsets.only(bottom: 6),
              decoration: pw.BoxDecoration(
                color: warnBg,
                border: pw.Border.all(color: warnBorder, width: 0.6),
              ),
              child: pw.Text(
                'WARNING: Pending, conflicting, or demo-only legal provisions remain INACTIVE and were not used to generate violations.',
                style: const pw.TextStyle(fontSize: 8),
              ),
            ),
          if (payload.validations.isEmpty)
            pw.Text(
              'No validation results recorded.',
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
            )
          else
            _buildValidationTable(payload.validations, navy, border, bgLight),
          pw.SizedBox(height: 12),

          // Section 6: Inspector Review & Weight Verification
          _sectionHeader(
            '6. Inspector Review, Weight & Audit Trail',
            navy,
            teal,
          ),
          if (payload.weightVerifications.isNotEmpty) ...[
            pw.Text(
              'Weight Verification Records:',
              style: pw.TextStyle(
                fontSize: 9.5,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 4),
            ...payload.weightVerifications.map(
              (w) => pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 3),
                child: pw.Text(
                  '• Declared: ${w.declaredQtyValue} ${w.declaredQtyUnit} | Measured: ${w.measuredWeightValue} ${w.measuredUnit} | Scale: ${w.scaleIdentifier} | At: ${w.measuredAt.toIso8601String()}',
                  style: const pw.TextStyle(fontSize: 8.5),
                ),
              ),
            ),
            pw.SizedBox(height: 6),
          ],
          if (payload.reviews.isEmpty)
            pw.Text(
              'No inspector review decisions or overrides recorded.',
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
            )
          else ...[
            pw.Text(
              'Inspector Decisions & Quality Overrides:',
              style: pw.TextStyle(
                fontSize: 9.5,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 4),
            ...payload.reviews.map(
              (r) => pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 3),
                child: pw.Text(
                  '• [${r.reviewedAt.toIso8601String()}] ${r.decision} (${r.previousStatus} -> ${r.newStatus}) — Rationale: ${r.rationale}',
                  style: const pw.TextStyle(fontSize: 8.5),
                ),
              ),
            ),
          ],
          if (payload.auditLogs.isNotEmpty) ...[
            pw.SizedBox(height: 6),
            pw.Text(
              'Recorded Audit Events (${payload.auditLogs.length}):',
              style: pw.TextStyle(
                fontSize: 9.5,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 4),
            ...payload.auditLogs
                .take(12)
                .map(
                  (a) => pw.Text(
                    '• ${a.createdAt.toIso8601String()} | ${a.action} (${a.entityType}:${a.entityId}) by ${a.actorId}',
                    style: const pw.TextStyle(
                      fontSize: 8,
                      color: PdfColors.grey800,
                    ),
                  ),
                ),
          ],
          pw.SizedBox(height: 12),

          // Section 7: Final Outcome & Integrity
          _sectionHeader(
            '7. Final Outcome & Cryptographic Integrity',
            navy,
            teal,
          ),
          _kvTable(
            [
              ['Final Inspection Outcome', payload.inspection.overallStatus],
              [
                'Snapshot Reference ID',
                payload.snapshot?.id ?? 'NOT_FINALIZED',
              ],
              [
                'Inspection Snapshot SHA-256',
                payload.snapshot?.sha256Hash ?? 'NOT_AVAILABLE',
              ],
              [
                'Rule Bundle Version',
                payload.snapshot?.resolvedRuleBundleVersion ?? 'N/A',
              ],
              [
                'PDF Integrity Note',
                'PDF file SHA-256 is computed over these finalized PDF bytes and persisted separately in SQLite ReportRecords (distinct from Snapshot SHA-256).',
              ],
            ],
            border,
            bgLight,
          ),
        ],
      ),
    );

    return doc.save();
  }

  String? _findDeclValue(List<ExtractedDeclaration> decls, String key) {
    for (final d in decls) {
      if (d.fieldKey == key) {
        final v = (d.correctedValue ?? d.extractedValue).trim();
        if (v.isNotEmpty) return v;
      }
    }
    return null;
  }

  pw.Widget _sectionHeader(String title, PdfColor navy, PdfColor teal) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 6),
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: pw.BoxDecoration(
        color: navy,
        border: pw.Border(left: pw.BorderSide(color: teal, width: 4)),
      ),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          color: PdfColors.white,
          fontSize: 10.5,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }

  pw.Widget _kvTable(
    List<List<String>> rows,
    PdfColor border,
    PdfColor bgLight,
  ) {
    return pw.Table(
      border: pw.TableBorder.all(color: border, width: 0.6),
      columnWidths: {
        0: const pw.FlexColumnWidth(2.2),
        1: const pw.FlexColumnWidth(4.5),
      },
      children: rows.map((row) {
        return pw.TableRow(
          children: [
            pw.Container(
              color: bgLight,
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(
                row[0],
                style: pw.TextStyle(
                  fontSize: 8.5,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(row[1], style: const pw.TextStyle(fontSize: 8.5)),
            ),
          ],
        );
      }).toList(),
    );
  }

  pw.Widget _buildImageEvidenceBlock(
    ReportImageEvidence ev,
    PdfColor border,
    PdfColor bgLight,
  ) {
    pw.MemoryImage? memImg;
    if (ev.fileAvailable && ev.bytes != null && ev.bytes!.isNotEmpty) {
      try {
        memImg = pw.MemoryImage(ev.bytes!);
      } catch (_) {
        memImg = null;
      }
    }

    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 8),
      padding: const pw.EdgeInsets.all(8),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: border, width: 0.6),
        color: bgLight,
      ),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: 120,
            height: 90,
            alignment: pw.Alignment.center,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: border, width: 0.5),
              color: PdfColors.white,
            ),
            child: memImg != null
                ? pw.Image(memImg, fit: pw.BoxFit.contain)
                : pw.Text(
                    'Image unavailable\n(missing/corrupt)',
                    textAlign: pw.TextAlign.center,
                    style: const pw.TextStyle(
                      fontSize: 7.5,
                      color: PdfColors.red700,
                    ),
                  ),
          ),
          pw.SizedBox(width: 10),
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  '${ev.image.panelType} Panel (${ev.image.id})',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 3),
                pw.Text(
                  'IQA Status: ${ev.image.iqaStatus}',
                  style: const pw.TextStyle(fontSize: 8.5),
                ),
                pw.Text(
                  'Blur: ${ev.image.blurScore?.toStringAsFixed(1) ?? 'N/A'} | Luminance: ${ev.image.luminanceMean?.toStringAsFixed(1) ?? 'N/A'} | Glare: ${ev.image.glarePct?.toStringAsFixed(1) ?? 'N/A'}%',
                  style: const pw.TextStyle(fontSize: 8),
                ),
                pw.Text(
                  'Captured At (UTC): ${ev.image.capturedAt.toIso8601String()}',
                  style: const pw.TextStyle(
                    fontSize: 8,
                    color: PdfColors.grey700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildDeclarationsTable(
    List<ExtractedDeclaration> decls,
    Map<String, String> imagePanelById,
    PdfColor navy,
    PdfColor border,
    PdfColor bgLight,
  ) {
    return pw.Table(
      border: pw.TableBorder.all(color: border, width: 0.6),
      columnWidths: {
        0: const pw.FlexColumnWidth(1.4),
        1: const pw.FlexColumnWidth(2.0),
        2: const pw.FlexColumnWidth(2.0),
        3: const pw.FlexColumnWidth(1.4),
        4: const pw.FlexColumnWidth(1.0),
      },
      children: [
        pw.TableRow(
          decoration: pw.BoxDecoration(color: navy),
          children: [
            _th('Field'),
            _th('Original OCR'),
            _th('Corrected / Reviewed'),
            _th('Status & Source'),
            _th('OCR Conf.'),
          ],
        ),
        ...decls.map((d) {
          final srcPanel = d.sourceImageId != null
              ? (imagePanelById[d.sourceImageId!] ?? d.sourceImageId!)
              : 'N/A';
          final isManual =
              d.originTier == 'USER_CORRECTION' ||
              d.originTier == 'INSPECTOR_CONFIRMED' ||
              d.scriptCode == 'TAMIL_UNSUPPORTED';
          final ocrConf = d.ocrConfidence != null
              ? '${d.ocrConfidence!.toStringAsFixed(0)}%'
              : 'N/A';
          return pw.TableRow(
            children: [
              _td(d.fieldKey),
              _td(d.extractedValue.isEmpty ? '(none)' : d.extractedValue),
              _td(
                d.correctedValue != null && d.correctedValue!.trim().isNotEmpty
                    ? '${d.correctedValue}${isManual ? ' [Manual]' : ''}'
                    : (d.originTier == 'INSPECTOR_UNREADABLE'
                          ? '[Marked Unreadable]'
                          : d.originTier == 'INSPECTOR_NOT_PRESENT'
                          ? '[Marked Not Present]'
                          : '—'),
              ),
              _td('${d.extractionStatus}\nSrc: $srcPanel\n${d.originTier}'),
              _td(ocrConf),
            ],
          );
        }),
      ],
    );
  }

  pw.Widget _buildValidationTable(
    List<ReportValidationEntry> entries,
    PdfColor navy,
    PdfColor border,
    PdfColor bgLight,
  ) {
    return pw.Table(
      border: pw.TableBorder.all(color: border, width: 0.6),
      columnWidths: {
        0: const pw.FlexColumnWidth(1.8),
        1: const pw.FlexColumnWidth(1.4),
        2: const pw.FlexColumnWidth(3.4),
      },
      children: [
        pw.TableRow(
          decoration: pw.BoxDecoration(color: navy),
          children: [
            _th('Rule, Clause & Version'),
            _th('Status & Date'),
            _th('Explanation & Evidence'),
          ],
        ),
        ...entries.map((e) {
          final ruleText =
              '${e.ruleCode ?? e.result.legalRuleVersionId}\n${e.clauseReference ?? ''}\n${e.versionTag ?? ''}\n[${e.verificationStatus ?? 'PENDING_VERIFICATION'} / ${e.approvalStatus ?? 'DRAFT'}]';
          final statusText =
              '${e.result.status}\nEval: ${e.result.evaluatedAt.toIso8601String().split('T').first}${e.result.referenceDate != null ? '\nRef: ${e.result.referenceDate}' : ''}';
          final expText =
              '${e.result.explanation}${e.evidenceSummary != null && e.evidenceSummary!.isNotEmpty ? '\nEvidence: ${e.evidenceSummary}' : ''}';
          return pw.TableRow(
            children: [_td(ruleText), _td(statusText), _td(expText)],
          );
        }),
      ],
    );
  }

  pw.Widget _th(String text) => pw.Padding(
    padding: const pw.EdgeInsets.all(5),
    child: pw.Text(
      text,
      style: pw.TextStyle(
        color: PdfColors.white,
        fontSize: 8,
        fontWeight: pw.FontWeight.bold,
      ),
    ),
  );

  pw.Widget _td(String text) => pw.Padding(
    padding: const pw.EdgeInsets.all(5),
    child: pw.Text(text, style: const pw.TextStyle(fontSize: 8)),
  );
}

final inspectionPdfGeneratorProvider = Provider<InspectionPdfGenerator>(
  (ref) => InspectionPdfGenerator(),
);
