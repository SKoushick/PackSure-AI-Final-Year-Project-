import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/legal_engine/legal_rule_engine_service.dart';
import '../../../core/legal_engine/legal_rule_models.dart';
import '../../../core/repositories/packsure_repositories.dart';
import '../../../core/security/local_access_controller.dart';
import '../../../core/theme/app_theme.dart';

class SellerShell extends ConsumerStatefulWidget {
  const SellerShell({super.key});

  @override
  ConsumerState<SellerShell> createState() => _SellerShellState();
}

class _SellerShellState extends ConsumerState<SellerShell> {
  int _tabIndex = 0;

  final _nameCtrl = TextEditingController(
    text: 'Golden Crunch Digestive Biscuits',
  );
  final _mfgCtrl = TextEditingController(
    text: 'HarvestBite Foods Pvt. Ltd., Pune',
  );
  final _qtyCtrl = TextEditingController(text: '200 gm');
  final _mrpCtrl = TextEditingController(text: '45.00');
  final _dateCtrl = TextEditingController(text: '10/2026');
  final _careCtrl = TextEditingController(
    text: '1800-202-4411 | care@harvestbite.example',
  );
  final _originCtrl = TextEditingController(text: 'India');

  String _category = 'Biscuits';
  String _packageType = 'Pre-packed Retail Pouch';
  String _saleChannel = 'RETAIL';

  double? _lastScore;
  List<String> _lastIssues = [];
  List<LegalRuleEvaluationResult> _lastRuleResults = [];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _mfgCtrl.dispose();
    _qtyCtrl.dispose();
    _mrpCtrl.dispose();
    _dateCtrl.dispose();
    _careCtrl.dispose();
    _originCtrl.dispose();
    super.dispose();
  }

  ({double value, String unit})? _parseNetQty(String raw) {
    final m = RegExp(r'^(\d+(?:\.\d+)?)\s*([a-zA-Z]+)').firstMatch(raw.trim());
    if (m == null) return null;
    final v = double.tryParse(m.group(1)!);
    if (v == null || v <= 0) return null;
    return (value: v, unit: m.group(2)!);
  }

  Future<void> _runPrePrintCheck() async {
    final today = DateTime.now().toUtc().toIso8601String().split('T').first;
    final parsedQty = _parseNetQty(_qtyCtrl.text);

    final input = LegalValidationInput(
      inspectionId: 'seller-preview-${DateTime.now().millisecondsSinceEpoch}',
      referenceDate: today,
      productName: _nameCtrl.text.trim(),
      productCategory: _category,
      packageType: _packageType,
      saleChannel: _saleChannel,
      declaredNetQtyValue: parsedQty?.value,
      declaredNetQtyUnit: parsedQty?.unit,
      declarations: [
        LegalEvidenceReference(
          fieldKey: 'product_name',
          extractedValue: _nameCtrl.text.trim(),
          ocrConfidence: 100.0,
          originTier: 'USER_CORRECTION',
          extractionStatus: 'MANUAL_ENTRY',
        ),
        LegalEvidenceReference(
          fieldKey: 'manufacturer',
          extractedValue: _mfgCtrl.text.trim(),
          ocrConfidence: 100.0,
          originTier: 'USER_CORRECTION',
          extractionStatus: 'MANUAL_ENTRY',
        ),
        LegalEvidenceReference(
          fieldKey: 'net_qty',
          extractedValue: _qtyCtrl.text.trim(),
          ocrConfidence: 100.0,
          originTier: 'USER_CORRECTION',
          extractionStatus: 'MANUAL_ENTRY',
        ),
        LegalEvidenceReference(
          fieldKey: 'mrp',
          extractedValue:
              '₹${_mrpCtrl.text.trim()} PKD ${_dateCtrl.text.trim()}',
          ocrConfidence: 100.0,
          originTier: 'USER_CORRECTION',
          extractionStatus: 'MANUAL_ENTRY',
        ),
        LegalEvidenceReference(
          fieldKey: 'mfg_date',
          extractedValue: _dateCtrl.text.trim(),
          ocrConfidence: 100.0,
          originTier: 'USER_CORRECTION',
          extractionStatus: 'MANUAL_ENTRY',
        ),
        LegalEvidenceReference(
          fieldKey: 'consumer_care',
          extractedValue: _careCtrl.text.trim(),
          ocrConfidence: 100.0,
          originTier: 'USER_CORRECTION',
          extractionStatus: 'MANUAL_ENTRY',
        ),
        LegalEvidenceReference(
          fieldKey: 'country_of_origin',
          extractedValue: _originCtrl.text.trim(),
          ocrConfidence: 100.0,
          originTier: 'USER_CORRECTION',
          extractionStatus: 'MANUAL_ENTRY',
        ),
      ],
    );

    final evaluation = ref
        .read(legalRuleEngineProvider)
        .evaluateInspection(input: input);

    final executed = evaluation.results.where((r) => r.executed).toList();
    final issues = <String>[];
    var compliantOrExempt = 0;
    var evaluatedCount = 0;

    for (final r in executed) {
      if (r.status == LegalValidationStatus.compliant ||
          r.status == LegalValidationStatus.exempt) {
        compliantOrExempt++;
        evaluatedCount++;
      } else if (r.status == LegalValidationStatus.potentialNonCompliance) {
        evaluatedCount++;
        issues.add('${r.ruleCode} (${r.clauseReference}): ${r.reason}');
      } else if (r.status == LegalValidationStatus.unableToVerify) {
        evaluatedCount++;
        issues.add('${r.ruleCode} [UNCERTAIN]: ${r.reason}');
      }
    }

    final score = evaluatedCount == 0
        ? 0.0
        : ((compliantOrExempt / evaluatedCount) * 100).roundToDouble();
    final checkType = _saleChannel == 'ONLINE' ? 'ONLINE_LISTING' : 'PRE_PRINT';

    try {
      await ref
          .read(sellerCheckRepoProvider)
          .saveCheck(
            sellerId: 'demo-seller-1',
            checkType: checkType,
            productName: _nameCtrl.text.trim().isEmpty
                ? 'Unnamed Draft'
                : _nameCtrl.text.trim(),
            category: _category,
            preliminaryScore: score,
            findings: evaluation.results
                .map(
                  (r) => {
                    'ruleId': r.ruleId,
                    'status': r.status.code,
                    'reason': r.reason,
                  },
                )
                .toList(),
          );

      setState(() {
        _lastScore = score;
        _lastIssues = issues;
        _lastRuleResults = evaluation.results;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Preliminary $checkType assistance saved ($score/100 — Not Certification)',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to save check: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final sellerRepo = ref.watch(sellerCheckRepoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PackSure Seller',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      body: _tabIndex == 0
          ? FutureBuilder<List<SellerLabelCheck>>(
              future: sellerRepo.listChecks(),
              builder: (context, snap) {
                if (snap.hasError) {
                  return Center(
                    child: Text('Error loading seller checks: ${snap.error}'),
                  );
                }
                if (snap.connectionState == ConnectionState.waiting &&
                    !snap.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final checks = snap.data ?? [];
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF6E6),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFF5D99A)),
                      ),
                      child: const Text(
                        'Preliminary Assistance Only: Seller label checks are advisory and do NOT constitute official Legal Metrology certification.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF7C4D00),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: ListTile(
                        title: const Text('Local Seller Checks Stored'),
                        trailing: Text(
                          '${checks.length}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => setState(() => _tabIndex = 1),
                      child: const Text('Run Pre-Print Label Check'),
                    ),
                    const SizedBox(height: 12),
                    ...checks.map(
                      (c) => Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(
                            c.productName,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(c.checkType),
                          trailing: Text(
                            '${c.preliminaryScore?.toStringAsFixed(0) ?? '-'} / 100',
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            )
          : _tabIndex == 1
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'RETAIL',
                      label: Text('Pre-Print (Physical)'),
                    ),
                    ButtonSegment(
                      value: 'ONLINE',
                      label: Text('Online Listing'),
                    ),
                  ],
                  selected: {_saleChannel},
                  onSelectionChanged: (s) =>
                      setState(() => _saleChannel = s.first),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: _category,
                  decoration: const InputDecoration(
                    labelText: 'Product Category',
                    border: OutlineInputBorder(),
                  ),
                  items:
                      const [
                            'Biscuits',
                            'Snacks',
                            'Beverages',
                            'Spices',
                            'Pan Masala',
                            'Cosmetics',
                          ]
                          .map(
                            (c) => DropdownMenuItem(value: c, child: Text(c)),
                          )
                          .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _category = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: _packageType,
                  decoration: const InputDecoration(
                    labelText: 'Package Type',
                    border: OutlineInputBorder(),
                  ),
                  items:
                      const ['Pre-packed Retail Pouch', 'Multi-piece Package']
                          .map(
                            (p) => DropdownMenuItem(value: p, child: Text(p)),
                          )
                          .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _packageType = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Product Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _mfgCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Manufacturer / Packer',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _qtyCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Net Quantity',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _mrpCtrl,
                  decoration: const InputDecoration(
                    labelText: 'MRP (₹)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _dateCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Packing Date (MM/YYYY)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _careCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Consumer Care',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _originCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Country of Origin (for Online/Imported)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: _runPrePrintCheck,
                  child: const Text('Validate & Save Locally'),
                ),
                if (_lastScore != null) ...[
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Preliminary Score: ${_lastScore!.toStringAsFixed(0)} / 100 (Assistance Only — Not Official Certification)',
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 4),
                          if (_lastIssues.isEmpty)
                            const Text(
                              'No preliminary issues detected across executed rules.',
                              style: TextStyle(color: PackSureColors.success),
                            )
                          else
                            ..._lastIssues.map((i) => Text('• $i')),
                          if (_lastRuleResults.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            ..._lastRuleResults
                                .where((r) => r.executed)
                                .map(
                                  (r) => Text(
                                    '${r.ruleCode}: ${r.status.code}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: PackSureColors.textSecondary,
                                    ),
                                  ),
                                ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            )
          : _tabIndex == 4
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: OutlinedButton.icon(
                onPressed: () {
                  ref.read(localAccessProvider.notifier).clearRole();
                  context.go('/roles');
                },
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Switch Role'),
              ),
            )
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _tabIndex == 2
                      ? 'Fix Suggestions: Use standard SI symbols (g, kg, ml, L) and include MM/YYYY + consumer care.'
                      : 'Product Trends (Demo Analytics): Sample category insights only — not live market feeds.',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.fact_check_outlined),
            selectedIcon: Icon(Icons.fact_check_rounded),
            label: 'Label Check',
          ),
          NavigationDestination(
            icon: Icon(Icons.lightbulb_outline),
            selectedIcon: Icon(Icons.lightbulb_rounded),
            label: 'Suggestions',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'Trends',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
