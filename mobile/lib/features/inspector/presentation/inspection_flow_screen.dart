import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/legal_engine/legal_rule_engine_service.dart';
import '../../../core/legal_engine/legal_rule_models.dart';
import '../../../core/legal_engine/verified_rule_catalog.dart';
import '../../../core/repositories/packsure_repositories.dart';
import '../../../core/theme/app_theme.dart';
import '../../camera/presentation/package_camera_screen.dart';
import '../../image_quality/domain/image_quality_service.dart';
import '../../ocr/domain/inspection_ocr_service.dart';
import '../../ocr/domain/ocr_models.dart';
import '../../reports/domain/inspection_pdf_generator.dart';
import 'ocr_review_panel.dart';

class InspectionFlowScreen extends ConsumerStatefulWidget {
  const InspectionFlowScreen({
    super.key,
    this.initialProductName = 'Golden Crunch Digestive Biscuits',
    this.initialCategory = 'Biscuits',
    this.sourceComplaintId,
    required this.onFinished,
  });

  final String initialProductName;
  final String initialCategory;
  final String? sourceComplaintId;
  final VoidCallback onFinished;

  @override
  ConsumerState<InspectionFlowScreen> createState() =>
      _InspectionFlowScreenState();
}

class _InspectionFlowScreenState extends ConsumerState<InspectionFlowScreen> {
  int _step = 0; // 0..6 (7 steps)
  String? _inspectionId;
  String? _snapshotSha256;
  String? _reportRelPath;
  ReportRecord? _latestReport;
  List<ReportRecord> _reportHistory = [];
  bool _isGeneratingPdf = false;

  late final TextEditingController _productCtrl;
  late String _category;
  String _packageType = 'Pre-packed Retail Pouch';
  String _saleChannel = 'RETAIL';
  final bool _isImported = false;
  late final String _referenceDate = DateTime.now()
      .toUtc()
      .toIso8601String()
      .split('T')
      .first;
  LegalRuleBundleEvaluation? _bundleEvaluation;

  // Step 2-3: Real camera capture & pixel-level IQA state
  List<InspectionImage> _panelImages = [];
  final Map<String, ImageQualityReport> _qualityReports = {};
  bool _isCapturing = false;
  bool _qualityOverrideConfirmed = false;
  final _qualityOverrideCtrl = TextEditingController();

  // Step 4-5: On-device ML Kit OCR & extracted declarations
  OcrScriptMode _ocrScriptMode = OcrScriptMode.latin;
  bool _isRunningOcr = false;
  final Map<String, OcrRecognitionResult> _ocrResults = {};
  List<ExtractedDeclaration> _declarations = [];
  String _inspectorDecision = 'PENDING_REVIEW';
  final _rationaleCtrl = TextEditingController();
  final _weightCtrl = TextEditingController(text: '198.6');
  final _scaleCtrl = TextEditingController(text: 'Mettler-Cal-IND-402');

  static const _categories = [
    'Biscuits',
    'Snacks',
    'Beverages',
    'Edible Oils',
    'Dairy Products',
    'Spices',
    'Others',
  ];

  static const _stepTitles = [
    '1. Start Inspection',
    '2. Package Capture',
    '3. Image Quality Gate',
    '4. Declarations & OCR',
    '5. Legal Validation',
    '6. Review & Weight',
    '7. Finalize & Report',
  ];

  @override
  void initState() {
    super.initState();
    _productCtrl = TextEditingController(text: widget.initialProductName);
    _category = _categories.contains(widget.initialCategory)
        ? widget.initialCategory
        : 'Biscuits';
  }

  @override
  void dispose() {
    _productCtrl.dispose();
    _rationaleCtrl.dispose();
    _weightCtrl.dispose();
    _scaleCtrl.dispose();
    _qualityOverrideCtrl.dispose();
    super.dispose();
  }

  Future<void> _startDraft() async {
    final name = _productCtrl.text.trim();
    if (name.isEmpty) {
      _toast('Enter a product name');
      return;
    }
    final repo = ref.read(inspectionRepoProvider);
    final id = await repo.createDraftInspection(
      inspectorId: 'demo-inspector-1',
      productName: name,
      category: _category,
      packageType: _packageType,
      saleChannel: _saleChannel,
      sourceComplaintId: widget.sourceComplaintId,
    );
    setState(() {
      _inspectionId = id;
      _step = 1;
    });
    _toast('Inspection draft saved locally in SQLite');
  }

  InspectionImage? _imageForPanel(String panelType) {
    for (final img in _panelImages) {
      if (img.panelType == panelType) return img;
    }
    return null;
  }

  bool get _hasFrontAndBack =>
      _imageForPanel('FRONT') != null && _imageForPanel('BACK') != null;

  bool get _anyUnusableQuality => _panelImages.any(
    (img) =>
        img.iqaStatus == 'IMAGE_QUALITY_INSUFFICIENT' ||
        img.iqaStatus == 'UNABLE_TO_ASSESS',
  );

  Future<void> _capturePanel(String panelType) async {
    if (_isCapturing || _inspectionId == null) return;
    setState(() => _isCapturing = true);
    try {
      final result = await Navigator.of(context).push<CapturedPanelResult>(
        MaterialPageRoute(
          builder: (_) => PackageCameraScreen(panelType: panelType),
        ),
      );
      if (result == null || !mounted) return;

      final repo = ref.read(inspectionRepoProvider);
      final existing = _imageForPanel(panelType);
      if (existing != null) {
        await repo.deletePanelImage(
          imageId: existing.id,
          inspectorId: 'demo-inspector-1',
        );
      }

      await repo.savePanelImage(
        inspectionId: _inspectionId!,
        panelType: panelType,
        imageBytes: result.bytes,
        iqaStatus: result.qualityReport.verdict.dbStatus,
        blurScore: result.qualityReport.blurVariance,
        glarePct: result.qualityReport.glarePercent,
        luminanceMean: result.qualityReport.meanLuminance,
      );
      final reloaded = await repo.getPanelImagesForInspection(_inspectionId!);
      if (!mounted) return;
      setState(() {
        _panelImages = reloaded;
        _qualityReports[panelType] = result.qualityReport;
        _qualityOverrideConfirmed = false;
      });
      _toast('$panelType panel saved (${result.qualityReport.verdict.label})');
    } finally {
      if (mounted) {
        setState(() => _isCapturing = false);
      }
    }
  }

  Future<void> _deletePanel(InspectionImage img) async {
    if (_inspectionId == null) return;
    final repo = ref.read(inspectionRepoProvider);
    await repo.deletePanelImage(
      imageId: img.id,
      inspectorId: 'demo-inspector-1',
    );
    final reloaded = await repo.getPanelImagesForInspection(_inspectionId!);
    if (!mounted) return;
    setState(() {
      _panelImages = reloaded;
      _qualityReports.remove(img.panelType);
      _qualityOverrideConfirmed = false;
    });
    _toast('${img.panelType} panel deleted');
  }

  Future<void> _proceedToQualityGate() async {
    if (!_hasFrontAndBack) {
      _toast('Capture both Front and Back panels before continuing');
      return;
    }
    final iqaService = ref.read(imageQualityServiceProvider);
    final storage = ref.read(appFileStorageProvider);
    final updatedReports = Map<String, ImageQualityReport>.from(
      _qualityReports,
    );
    for (final img in _panelImages) {
      if (!updatedReports.containsKey(img.panelType)) {
        try {
          final file = await storage.resolveRelativePath(img.localFilePath);
          if (await file.exists()) {
            final bytes = await file.readAsBytes();
            updatedReports[img.panelType] = await iqaService.assessBytes(bytes);
          } else {
            updatedReports[img.panelType] = await iqaService.assessBytes(
              Uint8List(0),
            );
          }
        } catch (_) {
          updatedReports[img.panelType] = await iqaService.assessBytes(
            Uint8List(0),
          );
        }
      }
    }
    if (!mounted) return;
    setState(() {
      _qualityReports
        ..clear()
        ..addAll(updatedReports);
      _step = 2;
    });
  }

  Future<void> _proceedFromQualityGate() async {
    if (_anyUnusableQuality) {
      final reason = _qualityOverrideCtrl.text.trim();
      if (!_qualityOverrideConfirmed || reason.length < 5) {
        _toast(
          'Retake unusable images or confirm override with a reason (min 5 chars).',
        );
        return;
      }
      await ref
          .read(inspectionRepoProvider)
          .saveInspectorReview(
            inspectionId: _inspectionId!,
            inspectorId: 'demo-inspector-1',
            decision: 'QUALITY_OVERRIDE',
            previousStatus: 'IMAGE_QUALITY_INSUFFICIENT',
            newStatus: 'PROCEED_WITH_OVERRIDE',
            rationale: reason,
          );
    }
    await _runOnDeviceOcr();
  }

  Future<void> _runOnDeviceOcr({bool forceReprocess = false}) async {
    if (_inspectionId == null || _isRunningOcr) return;
    setState(() {
      _isRunningOcr = true;
      _step = 3;
    });
    try {
      final summary = await ref
          .read(inspectionOcrServiceProvider)
          .processInspectionImages(
            inspectionId: _inspectionId!,
            panelImages: _panelImages,
            scriptMode: _ocrScriptMode,
            forceReprocess: forceReprocess,
          );
      final loaded = await ref
          .read(ocrRepoProvider)
          .getDeclarationsForInspection(_inspectionId!);
      if (!mounted) return;
      setState(() {
        _ocrResults
          ..clear()
          ..addEntries(
            summary.panelResults.map((p) => MapEntry(p.imageId, p.ocr)),
          );
        _declarations = loaded;
      });
      if (_ocrScriptMode == OcrScriptMode.tamilUnsupported) {
        _toast(
          'Tamil OCR unsupported by ML Kit v2; manual transcription ready.',
        );
      } else if (summary.reusedCachedCount > 0) {
        _toast(
          'OCR complete (${summary.reusedCachedCount} cached panel result(s) reused).',
        );
      } else {
        _toast('On-device ML Kit OCR complete.');
      }
    } finally {
      if (mounted) {
        setState(() => _isRunningOcr = false);
      }
    }
  }

  Future<void> _acceptDeclaration(ExtractedDeclaration dec) async {
    final val = (dec.correctedValue ?? dec.extractedValue).trim();
    if (val.isEmpty) {
      _toast('Cannot accept an empty value; use Edit or Not Present.');
      return;
    }
    await ref
        .read(ocrRepoProvider)
        .updateDeclarationValue(
          declarationId: dec.id,
          correctedValue: val,
          originTier: 'INSPECTOR_CONFIRMED',
        );
    final reloaded = await ref
        .read(ocrRepoProvider)
        .getDeclarationsForInspection(_inspectionId!);
    if (!mounted) return;
    setState(() => _declarations = reloaded);
    _toast('Accepted ${dec.fieldKey} (INSPECTOR_CONFIRMED)');
  }

  Future<void> _markUnreadable(ExtractedDeclaration dec) async {
    await ref
        .read(ocrRepoProvider)
        .updateDeclarationValue(
          declarationId: dec.id,
          correctedValue: '',
          originTier: 'INSPECTOR_UNREADABLE',
          extractionStatus: ExtractionStatus.unableToExtract.dbValue,
        );
    final reloaded = await ref
        .read(ocrRepoProvider)
        .getDeclarationsForInspection(_inspectionId!);
    if (!mounted) return;
    setState(() => _declarations = reloaded);
    _toast('Marked ${dec.fieldKey} unreadable (UNABLE_TO_VERIFY)');
  }

  Future<void> _markNotPresent(ExtractedDeclaration dec) async {
    await ref
        .read(ocrRepoProvider)
        .updateDeclarationValue(
          declarationId: dec.id,
          correctedValue: '',
          originTier: 'INSPECTOR_NOT_PRESENT',
          extractionStatus: ExtractionStatus.manualReviewRequired.dbValue,
        );
    final reloaded = await ref
        .read(ocrRepoProvider)
        .getDeclarationsForInspection(_inspectionId!);
    if (!mounted) return;
    setState(() => _declarations = reloaded);
    _toast('Marked ${dec.fieldKey} not present on package');
  }

  Future<void> _editDeclaration(ExtractedDeclaration dec) async {
    final ctrl = TextEditingController(
      text: dec.correctedValue ?? dec.extractedValue,
    );
    final saved = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Edit ${dec.fieldKey}'),
        content: TextField(
          controller: ctrl,
          maxLines: 2,
          decoration: const InputDecoration(
            labelText: 'Corrected Value',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (saved == null || saved.isEmpty) return;

    await ref
        .read(ocrRepoProvider)
        .updateDeclarationValue(
          declarationId: dec.id,
          correctedValue: saved,
          originTier: 'USER_CORRECTION',
        );
    final reloaded = await ref
        .read(ocrRepoProvider)
        .getDeclarationsForInspection(_inspectionId!);
    setState(() => _declarations = reloaded);
    _toast('Saved correction (Origin: USER_CORRECTION)');
  }

  Future<void> _runLegalValidation() async {
    final parsedQty = _parseNetQtyFromDeclarations(_declarations);
    final measuredWeight = double.tryParse(_weightCtrl.text.trim());

    final evidenceRefs = _declarations
        .map(
          (d) => LegalEvidenceReference(
            declarationId: d.id,
            sourceImageId: d.sourceImageId,
            fieldKey: d.fieldKey,
            extractedValue: d.extractedValue,
            correctedValue: d.correctedValue,
            ocrConfidence: d.ocrConfidence,
            originTier: d.originTier,
            extractionStatus: d.extractionStatus,
            scriptCode: d.scriptCode,
          ),
        )
        .toList();

    final input = LegalValidationInput(
      inspectionId: _inspectionId!,
      referenceDate: _referenceDate,
      productName: _productCtrl.text.trim(),
      productCategory: _category,
      packageType: _packageType,
      saleChannel: _saleChannel,
      isImported: _isImported,
      declaredNetQtyValue: parsedQty?.value,
      declaredNetQtyUnit: parsedQty?.unit,
      measuredWeightValue: measuredWeight,
      measuredWeightUnit: measuredWeight != null ? 'g' : null,
      declarations: evidenceRefs,
    );

    final evaluation = ref
        .read(legalRuleEngineProvider)
        .evaluateInspection(input: input);

    await ref
        .read(inspectionRepoProvider)
        .saveEngineValidationResults(
          inspectionId: _inspectionId!,
          evaluation: evaluation,
        );

    if (!mounted) return;
    setState(() {
      _bundleEvaluation = evaluation;
      _step = 4;
    });
  }

  ({double value, String unit})? _parseNetQtyFromDeclarations(
    List<ExtractedDeclaration> decls,
  ) {
    for (final d in decls) {
      if (d.fieldKey == 'net_qty') {
        final raw = (d.correctedValue ?? d.extractedValue).trim();
        final m = RegExp(r'^(\d+(?:\.\d+)?)\s*([a-zA-Z]+)').firstMatch(raw);
        if (m != null) {
          final v = double.tryParse(m.group(1)!);
          if (v != null && v > 0) {
            return (value: v, unit: m.group(2)!);
          }
        }
      }
    }
    return null;
  }

  Future<void> _recordDecision(String decision, String newStatus) async {
    if (decision == 'OVERRIDE' && _rationaleCtrl.text.trim().length < 5) {
      _toast('Provide a rationale (min 5 chars) for an override');
      return;
    }
    final prev = _inspectorDecision;
    await ref
        .read(inspectionRepoProvider)
        .saveInspectorReview(
          inspectionId: _inspectionId!,
          inspectorId: 'demo-inspector-1',
          decision: decision,
          previousStatus: prev,
          newStatus: newStatus,
          rationale: _rationaleCtrl.text.trim().isEmpty
              ? 'Inspector decision recorded locally'
              : _rationaleCtrl.text.trim(),
        );
    setState(() => _inspectorDecision = newStatus);
    _toast('Decision saved: $newStatus');
  }

  Future<void> _finalizeAndGenerateReport() async {
    final measured = double.tryParse(_weightCtrl.text.trim());
    if (measured == null || !measured.isFinite || measured <= 0) {
      _toast('Enter a valid positive measured weight');
      return;
    }

    final inspRepo = ref.read(inspectionRepoProvider);
    await inspRepo.saveWeightVerification(
      inspectionId: _inspectionId!,
      declaredQtyValue: 200.0,
      declaredQtyUnit: 'g',
      measuredWeightValue: measured,
      measuredUnit: 'g',
      scaleIdentifier: _scaleCtrl.text.trim().isEmpty
          ? 'Unverified Scale'
          : _scaleCtrl.text.trim(),
    );

    final executedResults =
        _bundleEvaluation?.results.where((r) => r.executed).toList() ??
        const [];
    final catalogByVersion = {
      for (final rule in VerifiedRuleCatalog.allRules) rule.versionId: rule,
    };
    final ruleSnapshot = executedResults.isNotEmpty
        ? executedResults.map((r) {
            final fullDef = catalogByVersion[r.versionId]?.toSnapshotJson();
            return {
              ...?fullDef,
              'ruleId': r.ruleId,
              'ruleCode': r.ruleCode,
              'clauseReference': r.clauseReference,
              'versionId': r.versionId,
              'versionTag': r.versionTag,
              'sourceReference': r.sourceReference,
              'effectiveFrom': r.effectiveFrom,
              'effectiveTo': r.effectiveTo,
              'verificationStatus': r.verificationStatus.code,
              'approvalStatus': r.approvalStatus.code,
              'referenceDate': r.referenceDate,
              'evaluatedAtUtc': r.evaluatedAtUtc.toIso8601String(),
              'status': r.status.code,
              'executed': true,
            };
          }).toList()
        : VerifiedRuleCatalog.eligibleRules
              .map((r) => r.toSnapshotJson())
              .toList();
    final ocrSnapshot = _declarations
        .map(
          (d) => {
            'fieldKey': d.fieldKey,
            'extracted': d.extractedValue,
            'corrected': d.correctedValue,
            'ocrConfidence': d.ocrConfidence,
            'extractionStatus': d.extractionStatus,
            'originTier': d.originTier,
          },
        )
        .toList();

    final sha = await inspRepo.finalizeInspection(
      inspectionId: _inspectionId!,
      inspectorId: 'demo-inspector-1',
      finalStatus: _inspectorDecision,
      ruleBundleVersion: 'v2026.06-VERIFIED-GUARDED',
      ruleSnapshot: ruleSnapshot,
      ocrSnapshot: ocrSnapshot,
    );

    await _generatePdfReport(
      snapshotSha256: sha,
      reportStatus: 'FINALIZED',
      moveToStep7: true,
    );
  }

  Future<void> _generatePdfReport({
    required String snapshotSha256,
    required String reportStatus,
    bool moveToStep7 = false,
  }) async {
    if (_inspectionId == null || _isGeneratingPdf) return;
    setState(() => _isGeneratingPdf = true);
    try {
      final reportRepo = ref.read(reportRepoProvider);
      final record = await reportRepo.generatePdfReport(
        inspectionId: _inspectionId!,
        generatedBy: 'demo-inspector-1',
        generator: ref.read(inspectionPdfGeneratorProvider),
        reportStatus: reportStatus,
      );
      final history = await reportRepo.listReportsForInspection(_inspectionId!);
      if (!mounted) return;
      setState(() {
        _snapshotSha256 = snapshotSha256;
        _reportRelPath = record.localPdfPath;
        _latestReport = record;
        _reportHistory = history;
        if (moveToStep7) _step = 6;
      });
      _toast(
        'Offline PDF report saved locally (${record.fileSizeBytes ?? 0} bytes)',
      );
    } finally {
      if (mounted) {
        setState(() => _isGeneratingPdf = false);
      }
    }
  }

  String get saleChannelLabel => _saleChannel;

  void _toast(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _stepTitles[_step],
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (_step == 0 || _step == 6) {
              widget.onFinished();
            } else {
              setState(() => _step -= 1);
            }
          },
        ),
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: (_step + 1) / 7,
            minHeight: 5,
            color: PackSureColors.teal600,
            backgroundColor: PackSureColors.navy100,
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_step == 0) _buildStep1(),
                if (_step == 1) _buildStep2(),
                if (_step == 2) _buildStep3(),
                if (_step == 3) _buildStep4(),
                if (_step == 4) _buildStep5(),
                if (_step == 5) _buildStep6(),
                if (_step == 6) _buildStep7(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _productCtrl,
          decoration: const InputDecoration(
            labelText: 'Product Name',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: _category,
          decoration: const InputDecoration(
            labelText: 'Category',
            border: OutlineInputBorder(),
          ),
          items: _categories
              .map((c) => DropdownMenuItem(value: c, child: Text(c)))
              .toList(),
          onChanged: (v) => setState(() => _category = v ?? 'Biscuits'),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: _packageType,
          decoration: const InputDecoration(
            labelText: 'Package Type',
            border: OutlineInputBorder(),
          ),
          items: const [
            'Pre-packed Retail Pouch',
            'Rigid Carton / Box',
            'PET Bottle / Jar',
            'Tin / Canister',
          ].map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
          onChanged: (v) =>
              setState(() => _packageType = v ?? 'Pre-packed Retail Pouch'),
        ),
        const SizedBox(height: 12),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'RETAIL', label: Text('Retail Store')),
            ButtonSegment(value: 'ONLINE', label: Text('E-Commerce')),
          ],
          selected: {_saleChannel},
          onSelectionChanged: (s) => setState(() => _saleChannel = s.first),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: _startDraft,
          child: const Text('Save Draft & Open Capture'),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    const panels = ['FRONT', 'BACK', 'SIDE'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: PackSureColors.navy50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: PackSureColors.navy100),
          ),
          child: const Text(
            'Phase 5A Camera Capture: Capture Front (required), Back (required), and optional Side panels. Photos are stored in app-private storage.',
            style: TextStyle(fontSize: 12, color: PackSureColors.textSecondary),
          ),
        ),
        const SizedBox(height: 12),
        for (final panel in panels) _buildPanelCaptureCard(panel),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _hasFrontAndBack ? _proceedToQualityGate : null,
          child: const Text('Assess Image Quality'),
        ),
      ],
    );
  }

  Widget _buildPanelCaptureCard(String panel) {
    final img = _imageForPanel(panel);
    final report = _qualityReports[panel];
    final isRequired = panel == 'FRONT' || panel == 'BACK';
    final statusText = img == null
        ? (isRequired ? 'Required' : 'Optional')
        : (report?.verdict.label ?? img.iqaStatus);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _buildPanelThumbnail(img),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$panel Panel',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    statusText,
                    style: TextStyle(
                      fontSize: 12,
                      color: img == null
                          ? PackSureColors.textSecondary
                          : (img.iqaStatus == 'PASS'
                                ? PackSureColors.success
                                : PackSureColors.warning),
                    ),
                  ),
                ],
              ),
            ),
            if (img != null)
              IconButton(
                tooltip: 'Delete $panel image',
                onPressed: () => _deletePanel(img),
                icon: const Icon(Icons.delete_outline),
              ),
            FilledButton.tonal(
              onPressed: _isCapturing ? null : () => _capturePanel(panel),
              child: Text(img == null ? 'Capture' : 'Retake'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPanelThumbnail(InspectionImage? img) {
    if (img == null) {
      return Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: PackSureColors.navy50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(
          Icons.photo_camera_outlined,
          color: PackSureColors.textSecondary,
        ),
      );
    }
    return FutureBuilder<File>(
      future: ref
          .read(appFileStorageProvider)
          .resolveRelativePath(img.localFilePath),
      builder: (context, snap) {
        if (!snap.hasData) {
          return const SizedBox(width: 52, height: 52);
        }
        final file = snap.data!;
        if (!file.existsSync()) {
          return Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFFFDF0F0),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.broken_image_outlined,
              color: PackSureColors.danger,
            ),
          );
        }
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(
            file,
            width: 52,
            height: 52,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const Icon(Icons.broken_image_outlined),
          ),
        );
      },
    );
  }

  Widget _buildStep3() {
    final unusable = _anyUnusableQuality;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final img in _panelImages) _buildQualityCard(img),
        if (unusable) ...[
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF6E6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFF5D99A)),
            ),
            child: const Text(
              'Quality Gate: One or more panels failed quality checks. Poor image quality is NOT a legal violation. Retake the photo, or document an explicit override reason to proceed with UNABLE_TO_VERIFY safeguard.',
              style: TextStyle(fontSize: 12, color: Color(0xFF7C4D00)),
            ),
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text(
              'Override quality gate (inspector responsibility)',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            value: _qualityOverrideConfirmed,
            onChanged: (v) =>
                setState(() => _qualityOverrideConfirmed = v ?? false),
          ),
          TextField(
            controller: _qualityOverrideCtrl,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Override reason (required, min 5 chars)',
              border: OutlineInputBorder(),
            ),
          ),
        ],
        const SizedBox(height: 12),
        FilledButton(
          onPressed: _proceedFromQualityGate,
          child: const Text('Continue to OCR Preparation (Demo)'),
        ),
      ],
    );
  }

  Widget _buildQualityCard(InspectionImage img) {
    final report = _qualityReports[img.panelType];
    final isPass = img.iqaStatus == 'PASS';
    final statusColor = isPass
        ? PackSureColors.success
        : (img.iqaStatus == 'UNABLE_TO_ASSESS'
              ? PackSureColors.danger
              : PackSureColors.warning);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${img.panelType} Panel — ${report?.verdict.label ?? img.iqaStatus}',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: statusColor,
                  ),
                ),
                TextButton(
                  onPressed: _isCapturing
                      ? null
                      : () => _capturePanel(img.panelType),
                  child: const Text('Retake'),
                ),
              ],
            ),
            if (report != null) ...[
              Text(
                'Resolution: ${report.width}×${report.height} (${report.orientation})',
                style: const TextStyle(fontSize: 12),
              ),
              Text(
                'Blur variance: ${report.blurVariance.toStringAsFixed(1)} • Luminance: ${report.meanLuminance.toStringAsFixed(1)} • Glare: ${report.glarePercent.toStringAsFixed(1)}%',
                style: const TextStyle(
                  fontSize: 12,
                  color: PackSureColors.textSecondary,
                ),
              ),
              if (report.issues.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    report.issues.join(' • '),
                    style: TextStyle(fontSize: 12, color: statusColor),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStep4() {
    return OcrReviewPanel(
      panelImages: _panelImages,
      ocrResults: _ocrResults,
      declarations: _declarations,
      scriptMode: _ocrScriptMode,
      isProcessing: _isRunningOcr,
      onScriptChanged: (mode) => setState(() => _ocrScriptMode = mode),
      onRerunOcr: () => _runOnDeviceOcr(forceReprocess: true),
      onAccept: _acceptDeclaration,
      onEdit: _editDeclaration,
      onMarkUnreadable: _markUnreadable,
      onMarkNotPresent: _markNotPresent,
      onRequestRetake: (panelType) {
        setState(() => _step = 1);
        _capturePanel(panelType);
      },
      onProceedToValidation: _runLegalValidation,
    );
  }

  Widget _buildStep5() {
    final eval = _bundleEvaluation;
    if (eval == null) {
      return const Center(child: Text('Run Legal Validation to view results.'));
    }
    final activeResults = eval.results.where((r) => r.executed).toList();
    final inactiveResults = eval.results.where((r) => !r.executed).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: PackSureColors.navy50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: PackSureColors.navy100),
          ),
          child: Text(
            'Versioned Legal Rule Engine • Ref Date: $_referenceDate • Channel: $_saleChannel\n'
            'Executed Verified Rules: ${eval.executedRuleCount} • Guarded/Inactive Rules: ${eval.blockedRuleCount}',
            style: const TextStyle(fontSize: 12),
          ),
        ),
        const SizedBox(height: 10),
        ...activeResults.map((r) => _buildRuleResultCard(r)),
        if (inactiveResults.isNotEmpty) ...[
          const SizedBox(height: 8),
          ExpansionTile(
            title: Text(
              'Inactive / Pending / Non-Applicable Rules (${inactiveResults.length})',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            children: inactiveResults.map(_buildRuleResultCard).toList(),
          ),
        ],
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () => setState(() => _step = 5),
          child: const Text('Proceed to Review & Weight'),
        ),
      ],
    );
  }

  Widget _buildRuleResultCard(LegalRuleEvaluationResult r) {
    final Color statusColor;
    switch (r.status) {
      case LegalValidationStatus.compliant:
      case LegalValidationStatus.exempt:
        statusColor = PackSureColors.success;
      case LegalValidationStatus.potentialNonCompliance:
        statusColor = PackSureColors.danger;
      case LegalValidationStatus.unableToVerify:
      case LegalValidationStatus.manualReviewRequired:
        statusColor = PackSureColors.warning;
      case LegalValidationStatus.notApplicable:
        statusColor = PackSureColors.textSecondary;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${r.ruleCode} • ${r.clauseReference}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    r.status.code,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              '${r.versionTag} • ${r.verificationStatus.code} / ${r.approvalStatus.code}',
              style: const TextStyle(
                fontSize: 11,
                color: PackSureColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            Text(r.reason, style: const TextStyle(fontSize: 12)),
            if (r.evidenceReferences.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  'Evidence: ${r.evidenceReferences.map((e) => '${e.fieldKey}="${e.effectiveValue}" (${e.originTier})').join(', ')}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: PackSureColors.navy800,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep6() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Current Decision: $_inspectorDecision',
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _rationaleCtrl,
          decoration: const InputDecoration(
            labelText: 'Inspector Rationale / Note (Required for Override)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: PackSureColors.danger,
                ),
                onPressed: () =>
                    _recordDecision('CONFIRM_VIOLATION', 'CONFIRMED_VIOLATION'),
                child: const Text('Confirm Violation'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: PackSureColors.success,
                ),
                onPressed: () => _recordDecision('MARK_COMPLIANT', 'COMPLIANT'),
                child: const Text('Mark Compliant'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => _recordDecision('OVERRIDE', 'OVERRIDE_COMPLIANT'),
          child: const Text('Override with Rationale'),
        ),
        const Divider(height: 28),
        const Text(
          'Physical Weight Verification (Post-Label)',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _weightCtrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Measured Weight (g)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _scaleCtrl,
          decoration: const InputDecoration(
            labelText: 'Verified Scale Identifier',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _finalizeAndGenerateReport,
          child: const Text('Finalize & Save Local Report'),
        ),
      ],
    );
  }

  Widget _buildStep7() {
    final latest = _latestReport;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PDF Report Saved Locally (Offline)',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    color: PackSureColors.success,
                  ),
                ),
                const SizedBox(height: 8),
                Text('Inspection ID: $_inspectionId'),
                Text(
                  'Report ID: ${latest?.id ?? '-'} (${latest?.reportStatus ?? 'FINALIZED'})',
                ),
                Text('Decision: $_inspectorDecision'),
                Text('Snapshot ID: ${latest?.snapshotId ?? '-'}'),
                Text('Snapshot SHA-256: ${_snapshotSha256 ?? '-'}'),
                Text('PDF File SHA-256: ${latest?.pdfSha256 ?? '-'}'),
                Text('PDF Size: ${latest?.fileSizeBytes ?? 0} bytes'),
                Text('Local PDF Path: ${_reportRelPath ?? '-'}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: (_isGeneratingPdf || _snapshotSha256 == null)
              ? null
              : () => _generatePdfReport(
                  snapshotSha256: _snapshotSha256!,
                  reportStatus: 'REGENERATED',
                ),
          icon: const Icon(Icons.picture_as_pdf_outlined),
          label: Text(
            _isGeneratingPdf
                ? 'Generating PDF...'
                : 'Regenerate PDF (Keep History)',
          ),
        ),
        if (_reportHistory.length > 1) ...[
          const SizedBox(height: 12),
          Text(
            'Preserved Report History (${_reportHistory.length})',
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
          ),
          const SizedBox(height: 6),
          ..._reportHistory.map(
            (r) => Card(
              margin: const EdgeInsets.only(bottom: 6),
              child: ListTile(
                dense: true,
                title: Text(
                  '${r.reportStatus} • ${r.fileSizeBytes ?? 0} bytes',
                ),
                subtitle: Text(
                  '${r.generatedAt.toIso8601String()}\nPDF SHA: ${r.pdfSha256 ?? '-'}',
                ),
                isThreeLine: true,
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        FilledButton(
          onPressed: widget.onFinished,
          child: const Text('Return to Inspector Home'),
        ),
      ],
    );
  }
}
