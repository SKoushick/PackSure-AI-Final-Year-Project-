import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/legal_engine/local_validation_helpers.dart';
import '../../../core/repositories/packsure_repositories.dart';
import '../../../core/theme/app_theme.dart';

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
  String? _backImageId;
  String? _snapshotSha256;
  String? _reportRelPath;

  late final TextEditingController _productCtrl;
  late String _category;
  String _packageType = 'Pre-packed Retail Pouch';
  String _saleChannel = 'RETAIL';

  // Step 2-3: Simulated camera & IQA state
  bool _frontCaptured = true;
  bool _backCaptured = true;
  bool _sideCaptured = true;
  bool _sideBlurry = true;
  bool _glareDetected = false;

  // Step 4-5: Extracted declarations (Demo/Simulated OCR interface)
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

  Future<void> _saveCapturedPanels() async {
    if (!_frontCaptured || !_backCaptured) {
      _toast('Capture both Front and Back panels before continuing');
      return;
    }
    final repo = ref.read(inspectionRepoProvider);
    final inspId = _inspectionId!;
    await repo.savePanelImage(
      inspectionId: inspId,
      panelType: 'FRONT',
      imageBytes: utf8.encode('DEMO_FRONT_PANEL_PLACEHOLDER'),
      iqaStatus: 'PASS',
      blurScore: 142.0,
      glarePct: 1.5,
      luminanceMean: 128.0,
    );
    final backId = await repo.savePanelImage(
      inspectionId: inspId,
      panelType: 'BACK',
      imageBytes: utf8.encode('DEMO_BACK_PANEL_PLACEHOLDER'),
      iqaStatus: _glareDetected ? 'IMAGE_QUALITY_INSUFFICIENT' : 'PASS',
      blurScore: 135.0,
      glarePct: _glareDetected ? 9.2 : 1.8,
      luminanceMean: 130.0,
    );
    if (_sideCaptured) {
      await repo.savePanelImage(
        inspectionId: inspId,
        panelType: 'SIDE',
        imageBytes: utf8.encode('DEMO_SIDE_PANEL_PLACEHOLDER'),
        iqaStatus: _sideBlurry ? 'IMAGE_QUALITY_INSUFFICIENT' : 'PASS',
        blurScore: _sideBlurry ? 48.0 : 128.0,
        glarePct: 2.0,
        luminanceMean: 120.0,
      );
    }
    setState(() {
      _backImageId = backId;
      _step = 2;
    });
  }

  Future<void> _runSimulatedOcr() async {
    final ocrRepo = ref.read(ocrRepoProvider);
    final inspId = _inspectionId!;
    await ocrRepo.saveSimulatedOcrExtraction(
      inspectionId: inspId,
      inspectionImageId: _backImageId!,
      fields: [
        (
          fieldKey: 'manufacturer',
          value: 'HarvestBite Foods Pvt. Ltd., Plot 14, MIDC Pune - 411026',
          confidence: 94.0,
          bbox: {'x': 4, 'y': 21, 'w': 49, 'h': 25},
        ),
        (
          fieldKey: 'consumer_care',
          value: '1800-202-4411 | care@harvestbite.example',
          confidence: _sideBlurry ? 62.0 : 88.0,
          bbox: {'x': 4, 'y': 49, 'w': 49, 'h': 25},
        ),
        (
          fieldKey: 'net_qty',
          value: '200 gm',
          confidence: 91.0,
          bbox: {'x': 56, 'y': 21, 'w': 40, 'h': 22},
        ),
        (
          fieldKey: 'mrp',
          value: '₹45.00 (Incl. of all taxes) • PKD 10/2026',
          confidence: 96.0,
          bbox: {'x': 56, 'y': 46, 'w': 40, 'h': 28},
        ),
      ],
    );
    final loaded = await ocrRepo.getDeclarationsForInspection(inspId);
    setState(() {
      _declarations = loaded;
      _step = 3;
    });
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

    await ref.read(ocrRepoProvider).updateDeclarationValue(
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
    final rules = await ref.read(legalRuleRepoProvider).listRuleVersions();
    final ruleByField = <String, LegalRuleVersion>{};
    for (final r in rules) {
      if (r.versionTag.contains('DEMO')) {
        if (r.legalRuleId == 'rule-r6-1a') ruleByField['manufacturer'] = r;
        if (r.legalRuleId == 'rule-r6-1c') ruleByField['net_qty'] = r;
        if (r.legalRuleId == 'rule-r6-1e') ruleByField['mrp'] = r;
        if (r.legalRuleId == 'rule-r6-2') ruleByField['consumer_care'] = r;
      }
    }

    final results =
        <({String ruleVersionId, String? declarationId, String status, String explanation})>[];
    for (final dec in _declarations) {
      final effectiveVal = dec.correctedValue ?? dec.extractedValue;
      final effectiveConf = dec.correctedValue != null ? 100.0 : dec.confidence;
      final res = evaluateDeclarationField(
        dec.fieldKey,
        effectiveVal,
        confidence: effectiveConf,
      );
      final rv = ruleByField[dec.fieldKey];
      if (rv != null) {
        results.add((
          ruleVersionId: rv.id,
          declarationId: dec.id,
          status: res.status,
          explanation: '${res.reason} [${rv.verificationStatus}]',
        ));
      }
    }

    await ref.read(inspectionRepoProvider).saveValidationResults(
          inspectionId: _inspectionId!,
          results: results,
        );
    setState(() => _step = 4);
  }

  Future<void> _recordDecision(String decision, String newStatus) async {
    if (decision == 'OVERRIDE' && _rationaleCtrl.text.trim().length < 5) {
      _toast('Provide a rationale (min 5 chars) for an override');
      return;
    }
    final prev = _inspectorDecision;
    await ref.read(inspectionRepoProvider).saveInspectorReview(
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

    final rules = await ref.read(legalRuleRepoProvider).listRuleVersions();
    final ruleSnapshot = rules
        .map((r) => {
              'ruleId': r.legalRuleId,
              'versionTag': r.versionTag,
              'verificationStatus': r.verificationStatus,
              'effectiveFrom': r.effectiveFrom,
            })
        .toList();
    final ocrSnapshot = _declarations
        .map((d) => {
              'fieldKey': d.fieldKey,
              'extracted': d.extractedValue,
              'corrected': d.correctedValue,
              'confidence': d.confidence,
              'originTier': d.originTier,
            })
        .toList();

    final sha = await inspRepo.finalizeInspection(
      inspectionId: _inspectionId!,
      inspectorId: 'demo-inspector-1',
      finalStatus: _inspectorDecision,
      ruleBundleVersion: 'v2024.2-DEMO',
      ruleSnapshot: ruleSnapshot,
      ocrSnapshot: ocrSnapshot,
    );

    final reportBody = '''
PACKSURE AI — LOCAL INSPECTION REPORT (OFFLINE)
Inspection ID: $_inspectionId
Product: ${_productCtrl.text.trim()} ($_category)
Package Type: $_packageType ($saleChannelLabel)
Inspector Decision: $_inspectorDecision
Measured Weight: $measured g (Scale: ${_scaleCtrl.text.trim()})
Rule Bundle: v2024.2-DEMO (Demo Bundle — Not Official Gazette Certification)
Snapshot SHA-256: $sha
''';
    final record = await ref.read(reportRepoProvider).generateLocalReport(
          inspectionId: _inspectionId!,
          generatedBy: 'demo-inspector-1',
          snapshotSha256: sha,
          reportBody: reportBody,
        );

    setState(() {
      _snapshotSha256 = sha;
      _reportRelPath = record.localPdfPath;
      _step = 6;
    });
    _toast('Inspection finalized & saved locally (SQLite)');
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
            'Phase 4B Camera Interface (Simulated Panel Capture): Real Camera + OpenCV IQA + ML Kit OCR will be wired in Phase 5.',
            style: TextStyle(fontSize: 12, color: PackSureColors.textSecondary),
          ),
        ),
        const SizedBox(height: 12),
        SwitchListTile(
          title: const Text('Front Panel Captured'),
          value: _frontCaptured,
          onChanged: (v) => setState(() => _frontCaptured = v),
        ),
        SwitchListTile(
          title: const Text('Back Panel Captured'),
          value: _backCaptured,
          onChanged: (v) => setState(() => _backCaptured = v),
        ),
        SwitchListTile(
          title: const Text('Side Panel Captured'),
          value: _sideCaptured,
          onChanged: (v) => setState(() => _sideCaptured = v),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _saveCapturedPanels,
          child: const Text('Save Panels & Assess Quality'),
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SwitchListTile(
          title: const Text('Simulate Side-Panel Blur'),
          subtitle: const Text('Lowers consumer-care OCR confidence to 62%'),
          value: _sideBlurry,
          onChanged: (v) => setState(() => _sideBlurry = v),
        ),
        SwitchListTile(
          title: const Text('Simulate Specular Glare'),
          value: _glareDetected,
          onChanged: (v) => setState(() => _glareDetected = v),
        ),
        if (_sideBlurry || _glareDetected)
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF6E6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFF5D99A)),
            ),
            child: const Text(
              'Quality Guidance: Poor image quality is NOT a legal violation. Retake or proceed with UNABLE_TO_VERIFY safeguard.',
              style: TextStyle(fontSize: 12, color: Color(0xFF7C4D00)),
            ),
          ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: _runSimulatedOcr,
          child: const Text('Run Demo OCR Extraction'),
        ),
      ],
    );
  }

  Widget _buildStep4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Extracted Declarations (Simulated OCR Interface)',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
        const SizedBox(height: 8),
        ..._declarations.map((dec) {
          final value = dec.correctedValue ?? dec.extractedValue;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              title: Text(
                '${dec.fieldKey.toUpperCase()} (${dec.confidence.toStringAsFixed(0)}%)',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
              subtitle: Text('$value\nOrigin: ${dec.originTier}'),
              isThreeLine: true,
              trailing: TextButton(
                onPressed: () => _editDeclaration(dec),
                child: const Text('Edit'),
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: _runLegalValidation,
          child: const Text('Run Local Legal Validation'),
        ),
      ],
    );
  }

  Widget _buildStep5() {
    final rule26 = evaluateRule26Exemption(
      qtyValue: 200.0,
      qtyUnit: 'g',
      category: _category,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: PackSureColors.navy50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'Rule 26 Check (Demo): ${rule26.status}\n${rule26.reason}',
            style: const TextStyle(fontSize: 12),
          ),
        ),
        const SizedBox(height: 12),
        ..._declarations.map((dec) {
          final val = dec.correctedValue ?? dec.extractedValue;
          final conf = dec.correctedValue != null ? 100.0 : dec.confidence;
          final res = evaluateDeclarationField(dec.fieldKey, val, confidence: conf);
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
                      Text(dec.fieldKey.toUpperCase(),
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      Chip(
                        label: Text(res.status, style: const TextStyle(fontSize: 10)),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(res.reason, style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () => setState(() => _step = 5),
          child: const Text('Proceed to Review & Weight'),
        ),
      ],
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
                onPressed: () =>
                    _recordDecision('MARK_COMPLIANT', 'COMPLIANT'),
                child: const Text('Mark Compliant'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () =>
              _recordDecision('OVERRIDE', 'OVERRIDE_COMPLIANT'),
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
                  'Saved Locally in SQLite (Offline)',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    color: PackSureColors.success,
                  ),
                ),
                const SizedBox(height: 8),
                Text('Inspection ID: $_inspectionId'),
                Text('Decision: $_inspectorDecision'),
                Text('Snapshot SHA-256: ${_snapshotSha256 ?? '-'}'),
                Text('Local Report Path: ${_reportRelPath ?? '-'}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: widget.onFinished,
          child: const Text('Return to Inspector Home'),
        ),
      ],
    );
  }
}
