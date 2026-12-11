import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/legal_engine/local_validation_helpers.dart';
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

  final _nameCtrl = TextEditingController(text: 'Golden Crunch Digestive Biscuits');
  final _mfgCtrl = TextEditingController(text: 'HarvestBite Foods Pvt. Ltd., Pune');
  final _qtyCtrl = TextEditingController(text: '200 gm');
  final _mrpCtrl = TextEditingController(text: '45.00');
  final _dateCtrl = TextEditingController(text: '10/2026');
  final _careCtrl = TextEditingController(text: '1800-202-4411 | care@harvestbite.example');

  double? _lastScore;
  List<String> _lastIssues = [];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _mfgCtrl.dispose();
    _qtyCtrl.dispose();
    _mrpCtrl.dispose();
    _dateCtrl.dispose();
    _careCtrl.dispose();
    super.dispose();
  }

  Future<void> _runPrePrintCheck() async {
    final issues = <String>[];
    if (_nameCtrl.text.trim().isEmpty) {
      issues.add('Product name is missing.');
    }
    final mfgRes = validateManufacturer(_mfgCtrl.text);
    if (mfgRes.status != 'COMPLIANT') issues.add(mfgRes.reason);

    final qtyRes = validateNetQuantity(_qtyCtrl.text);
    if (qtyRes.status != 'COMPLIANT') issues.add(qtyRes.reason);

    final mrpRes = validateMrpAndDate('₹${_mrpCtrl.text} PKD ${_dateCtrl.text}');
    if (mrpRes.status != 'COMPLIANT') issues.add(mrpRes.reason);

    final careRes = validateConsumerCare(_careCtrl.text);
    if (careRes.status != 'COMPLIANT') issues.add(careRes.reason);

    final passed = 5 - issues.length;
    final score = ((passed / 5) * 100).roundToDouble();

    try {
      await ref.read(sellerCheckRepoProvider).saveCheck(
            sellerId: 'demo-seller-1',
            checkType: 'PRE_PRINT',
            productName: _nameCtrl.text.trim().isEmpty
                ? 'Unnamed Draft'
                : _nameCtrl.text.trim(),
            category: 'Biscuits',
            preliminaryScore: score,
            findings: issues.map((e) => {'issue': e}).toList(),
          );

      setState(() {
        _lastScore = score;
        _lastIssues = issues;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Preliminary check saved ($score/100)')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save check: $e')),
      );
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
                  return Center(child: Text('Error loading seller checks: ${snap.error}'));
                }
                if (snap.connectionState == ConnectionState.waiting && !snap.hasData) {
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
                        style: TextStyle(fontSize: 12, color: Color(0xFF7C4D00)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: ListTile(
                        title: const Text('Local Seller Checks Stored'),
                        trailing: Text('${checks.length}',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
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
                          title: Text(c.productName,
                              style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text(c.checkType),
                          trailing: Text('${c.preliminaryScore?.toStringAsFixed(0) ?? '-'} / 100'),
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
                    const SizedBox(height: 12),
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
                                'Preliminary Score: ${_lastScore!.toStringAsFixed(0)} / 100',
                                style: const TextStyle(fontWeight: FontWeight.w800),
                              ),
                              if (_lastIssues.isEmpty)
                                const Text('No preliminary issues detected.',
                                    style: TextStyle(color: PackSureColors.success))
                              else
                                ..._lastIssues.map((i) => Text('• $i')),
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
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard_rounded), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.fact_check_outlined), selectedIcon: Icon(Icons.fact_check_rounded), label: 'Label Check'),
          NavigationDestination(icon: Icon(Icons.lightbulb_outline), selectedIcon: Icon(Icons.lightbulb_rounded), label: 'Suggestions'),
          NavigationDestination(icon: Icon(Icons.bar_chart_outlined), selectedIcon: Icon(Icons.bar_chart_rounded), label: 'Trends'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}
