import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/repositories/packsure_repositories.dart';
import '../../../core/theme/app_theme.dart';
import '../../reports/domain/android_pdf_launcher.dart';
import 'historical_replay_screen.dart';
import 'inspection_flow_screen.dart';

class InspectionDetailScreen extends ConsumerStatefulWidget {
  const InspectionDetailScreen({super.key, required this.inspection});

  final Inspection inspection;

  @override
  ConsumerState<InspectionDetailScreen> createState() =>
      _InspectionDetailScreenState();
}

class _InspectionDetailScreenState
    extends ConsumerState<InspectionDetailScreen> {
  Future<_InspectionDetailBundle>? _future;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _future = _loadBundle();
  }

  Future<_InspectionDetailBundle> _loadBundle() async {
    final inspRepo = ref.read(inspectionRepoProvider);
    final ocrRepo = ref.read(ocrRepoProvider);
    final reportRepo = ref.read(reportRepoProvider);
    final id = widget.inspection.id;

    final latest = await inspRepo.getInspectionById(id) ?? widget.inspection;
    final images = await inspRepo.getPanelImagesForInspection(id);
    final decls = await ocrRepo.getDeclarationsForInspection(id);
    final validations = await inspRepo.getValidationsForInspection(id);
    final weight = await inspRepo.getWeightVerification(id);
    final reviews = await inspRepo.getReviewsForInspection(id);
    final snapshot = await inspRepo.getSnapshotForInspection(id);
    final reports = await reportRepo.listReportsForInspection(id);
    final audits = await inspRepo.getAuditLogsForInspection(id);

    return _InspectionDetailBundle(
      inspection: latest,
      images: images,
      declarations: decls,
      validations: validations,
      weight: weight,
      reviews: reviews,
      snapshot: snapshot,
      reports: reports,
      audits: audits,
    );
  }

  Future<void> _openPdf(ReportRecord report) async {
    final storage = ref.read(appFileStorageProvider);
    final file = await storage.resolveRelativePath(report.localPdfPath);
    final res = await AndroidPdfLauncher.openPdf(file.path);
    if (!mounted) return;
    if (!res.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(res.errorMessage ?? 'Unable to open PDF')),
      );
    }
  }

  Future<void> _sharePdf(ReportRecord report, String code) async {
    final storage = ref.read(appFileStorageProvider);
    final file = await storage.resolveRelativePath(report.localPdfPath);
    final res = await AndroidPdfLauncher.sharePdf(
      file.path,
      title: 'PackSure AI Report • $code',
    );
    if (!mounted) return;
    if (!res.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(res.errorMessage ?? 'Unable to share PDF')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Inspection • ${widget.inspection.inspectionCode}'),
      ),
      body: FutureBuilder<_InspectionDetailBundle>(
        future: _future,
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text('Error loading inspection: ${snap.error}'),
              ),
            );
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final b = snap.data!;
          final i = b.inspection;
          final storage = ref.read(appFileStorageProvider);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              i.productName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Chip(
                            label: Text(
                              i.overallStatus,
                              style: const TextStyle(fontSize: 10.5),
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${i.inspectionCode} • ${i.category} • ${i.packageType} • ${i.saleChannel}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      Text(
                        'Ref Date: ${i.referenceDate} • Sync: ${i.syncState}',
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: PackSureColors.textMuted,
                        ),
                      ),
                      if ((i.establishmentName ?? '').isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            'Establishment: ${i.establishmentName}'
                            '${(i.establishmentAddress ?? '').isNotEmpty ? ' (${i.establishmentAddress})' : ''}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      if ((i.jurisdiction ?? '').isNotEmpty ||
                          (i.district ?? '').isNotEmpty)
                        Text(
                          'Jurisdiction: ${i.jurisdiction ?? '-'} • District: ${i.district ?? '-'}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      if ((i.brandName ?? '').isNotEmpty ||
                          (i.barcode ?? '').isNotEmpty ||
                          (i.batchNumber ?? '').isNotEmpty)
                        Text(
                          'Brand: ${i.brandName ?? '-'} • Barcode: ${i.barcode ?? '-'} • Batch: ${i.batchNumber ?? '-'}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      if (i.sourceComplaintId != null)
                        Text(
                          'Linked Complaint ID: ${i.sourceComplaintId}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: PackSureColors.teal700,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              if (i.overallStatus == 'DRAFT')
                FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context)
                        .push(
                          MaterialPageRoute(
                            builder: (_) => InspectionFlowScreen(
                              existingInspectionId: i.id,
                              initialProductName: i.productName,
                              initialCategory: i.category,
                              sourceComplaintId: i.sourceComplaintId,
                              onFinished: () => Navigator.of(context).pop(),
                            ),
                          ),
                        )
                        .then((_) {
                          if (mounted) setState(_reload);
                        });
                  },
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Resume Incomplete Draft'),
                ),
              if (i.overallStatus != 'DRAFT')
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context)
                        .push(
                          MaterialPageRoute(
                            builder: (_) =>
                                HistoricalReplayScreen(inspection: i),
                          ),
                        )
                        .then((_) {
                          if (mounted) setState(_reload);
                        });
                  },
                  icon: const Icon(Icons.history_edu_rounded),
                  label: const Text('Open Historical Replay & Comparison'),
                ),
              const SizedBox(height: 14),
              Text(
                'Captured Evidence (${b.images.length})',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),
              if (b.images.isEmpty)
                const Text('No evidence images recorded.')
              else
                ...b.images.map(
                  (img) => Card(
                    margin: const EdgeInsets.only(bottom: 6),
                    child: FutureBuilder<File>(
                      future: storage.resolveRelativePath(img.localFilePath),
                      builder: (context, fSnap) {
                        final file = fSnap.data;
                        final exists = file != null && file.existsSync();
                        return ListTile(
                          leading: exists
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.file(
                                    file,
                                    width: 46,
                                    height: 46,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : const Icon(Icons.broken_image_outlined),
                          title: Text(
                            '${img.panelType} • ${img.iqaStatus}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                          subtitle: Text(
                            'Size: ${img.fileSizeBytes} bytes • Blur: ${img.blurScore?.toStringAsFixed(1) ?? '-'}',
                            style: const TextStyle(fontSize: 11.5),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Text(
                'Declarations (${b.declarations.length})',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),
              if (b.declarations.isEmpty)
                const Text('No extracted declarations yet.')
              else
                ...b.declarations.map(
                  (d) => Card(
                    margin: const EdgeInsets.only(bottom: 6),
                    child: ListTile(
                      dense: true,
                      title: Text(
                        '${d.fieldKey} (${d.originTier})',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        'OCR: "${d.extractedValue}"'
                        '${d.correctedValue != null ? '\nCorrected: "${d.correctedValue}"' : ''}',
                      ),
                    ),
                  ),
                ),
              if (b.weight != null) ...[
                const SizedBox(height: 12),
                const Text(
                  'Weight Verification',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
                const SizedBox(height: 6),
                Card(
                  child: ListTile(
                    title: Text(
                      'Declared: ${b.weight!.declaredQtyValue} ${b.weight!.declaredQtyUnit} • '
                      'Measured: ${b.weight!.measuredWeightValue} ${b.weight!.measuredUnit}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                    ),
                    subtitle: Text(
                      'Instrument: ${b.weight!.scaleIdentifier}\n'
                      'Basis: ${b.weight!.legalBasisStatus}'
                      '${(b.weight!.remarks ?? '').isNotEmpty ? '\nRemarks: ${b.weight!.remarks}' : ''}',
                      style: const TextStyle(fontSize: 11.5),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Text(
                'Generated PDF Reports (${b.reports.length})',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),
              if (b.reports.isEmpty)
                const Text('No PDF report generated yet.')
              else
                ...b.reports.map(
                  (r) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${r.reportStatus} • ${r.fileSizeBytes ?? 0} bytes',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                          Text(
                            'Generated: ${r.generatedAt.toIso8601String()}\nSHA-256: ${r.pdfSha256 ?? '-'}',
                            style: const TextStyle(fontSize: 11),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () => _openPdf(r),
                                  icon: const Icon(
                                    Icons.open_in_new_rounded,
                                    size: 16,
                                  ),
                                  label: const Text('Open PDF'),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () =>
                                      _sharePdf(r, i.inspectionCode),
                                  icon: const Icon(
                                    Icons.share_rounded,
                                    size: 16,
                                  ),
                                  label: const Text('Share PDF'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Text(
                'Audit Trail (${b.audits.length})',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),
              ...b.audits
                  .take(10)
                  .map(
                    (a) => ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        '${a.action} • ${a.actorId}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                      subtitle: Text(
                        '${a.createdAt.toIso8601String()}'
                        '${(a.note ?? '').isNotEmpty ? ' • ${a.note}' : ''}',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}

class _InspectionDetailBundle {
  const _InspectionDetailBundle({
    required this.inspection,
    required this.images,
    required this.declarations,
    required this.validations,
    required this.weight,
    required this.reviews,
    required this.snapshot,
    required this.reports,
    required this.audits,
  });

  final Inspection inspection;
  final List<InspectionImage> images;
  final List<ExtractedDeclaration> declarations;
  final List<ValidationResult> validations;
  final WeightVerification? weight;
  final List<InspectorReview> reviews;
  final InspectionSnapshot? snapshot;
  final List<ReportRecord> reports;
  final List<AuditLog> audits;
}
