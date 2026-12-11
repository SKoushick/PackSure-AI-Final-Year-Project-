import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/repositories/packsure_repositories.dart';
import '../../../core/security/local_access_controller.dart';
import '../../../core/theme/app_theme.dart';

enum CustomerLang { en, hi, ta }

const Map<CustomerLang, Map<String, String>> _strings = {
  CustomerLang.en: {
    'greeting': 'Verify Before You Buy',
    'subtitle': 'Local verification • Results are advisory, not official inspection decisions.',
    'scan': 'Verify Product Label',
    'compare': 'Unit Price Comparison',
    'raise': 'Raise Local Complaint',
    'track': 'Track Complaints',
  },
  CustomerLang.hi: {
    'greeting': 'खरीदने से पहले जांचें',
    'subtitle': 'स्थानीय सत्यापन • परिणाम केवल सलाह हैं, आधिकारिक निरीक्षण निर्णय नहीं।',
    'scan': 'उत्पाद लेबल सत्यापित करें',
    'compare': 'यूनिट मूल्य तुलना',
    'raise': 'स्थानीय शिकायत दर्ज करें',
    'track': 'शिकायत ट्रैक करें',
  },
  CustomerLang.ta: {
    'greeting': 'வாங்கும் முன் சரிபார்க்கவும்',
    'subtitle': 'உள்ளூர் சரிபார்ப்பு • முடிவுகள் ஆலோசனை மட்டுமே, அதிகாரப்பூர்வ ஆய்வு அல்ல.',
    'scan': 'லேபிளைச் சரிபார்க்கவும்',
    'compare': 'அலகு விலை ஒப்பீடு',
    'raise': 'உள்ளூர் புகார் பதிவு செய்க',
    'track': 'புகார்களைக் கண்காணிக்கவும்',
  },
};

class CustomerShell extends ConsumerStatefulWidget {
  const CustomerShell({super.key});

  @override
  ConsumerState<CustomerShell> createState() => _CustomerShellState();
}

class _CustomerShellState extends ConsumerState<CustomerShell> {
  int _tabIndex = 0;
  CustomerLang _lang = CustomerLang.en;

  final _prodCtrl = TextEditingController(text: 'Golden Crunch Digestive Biscuits');
  final _locCtrl = TextEditingController(text: 'MG Road Mart, Pune');
  final _reasonCtrl = TextEditingController(text: 'MRP Mismatch / Overcharging');
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _prodCtrl.dispose();
    _locCtrl.dispose();
    _reasonCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  String _unitPrice(Package pkg) {
    final mrp = pkg.declaredMrp ?? 0;
    if (pkg.declaredQtyUnit == 'g' || pkg.declaredQtyUnit == 'ml') {
      final per100 = (mrp / pkg.declaredQtyValue) * 100;
      return '₹${per100.toStringAsFixed(2)} / 100${pkg.declaredQtyUnit}';
    }
    return '₹${(mrp / pkg.declaredQtyValue).toStringAsFixed(2)} / ${pkg.declaredQtyUnit}';
  }

  Future<void> _submitComplaint() async {
    final prodName = _prodCtrl.text.trim();
    final loc = _locCtrl.text.trim();
    if (prodName.isEmpty || loc.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product name and store location are required')),
      );
      return;
    }

    try {
      await ref.read(complaintRepoProvider).submitComplaint(
            customerId: 'demo-customer-1',
            productName: prodName,
            category: 'Biscuits',
            storeLocation: loc,
            reason: _reasonCtrl.text.trim().isEmpty
                ? 'General Label Discrepancy'
                : _reasonCtrl.text.trim(),
            description: _descCtrl.text.trim().isEmpty
                ? 'Customer local complaint'
                : _descCtrl.text.trim(),
          );
      _descCtrl.clear();
      if (!mounted) return;
      setState(() => _tabIndex = 3);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Complaint saved locally in SQLite')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save complaint: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = _strings[_lang]!;
    final prodRepo = ref.watch(productRepoProvider);
    final cmpRepo = ref.watch(complaintRepoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PackSure Consumer',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        actions: [
          TextButton(
            onPressed: () => setState(() {
              _lang = _lang == CustomerLang.en
                  ? CustomerLang.hi
                  : _lang == CustomerLang.hi
                      ? CustomerLang.ta
                      : CustomerLang.en;
            }),
            child: Text(
              _lang.name.toUpperCase(),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      body: _tabIndex == 0
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t['greeting']!,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 6),
                        Text(t['subtitle']!,
                            style: const TextStyle(fontSize: 12.5, color: PackSureColors.textSecondary)),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => setState(() => _tabIndex = 1),
                          child: Text(t['scan']!),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )
          : _tabIndex == 1
              ? FutureBuilder<List<Product>>(
                  future: prodRepo.listProducts(),
                  builder: (context, snap) {
                    if (snap.hasError) {
                      return Center(child: Text('Error loading products: ${snap.error}'));
                    }
                    if (snap.connectionState == ConnectionState.waiting && !snap.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final products = snap.data ?? [];
                    if (products.isEmpty) {
                      return const Center(child: Text('No local products cached yet.'));
                    }
                    return ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        const Text(
                          'Local Product Verification (SQLite Catalog vs Demo OCR)',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 8),
                        ...products.map(
                          (p) => Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              title: Text(p.productName,
                                  style: const TextStyle(fontWeight: FontWeight.w700)),
                              subtitle: Text(
                                  '${p.brandName} • GTIN: ${p.gtinBarcode ?? 'N/A'}\nLocal Record (Unverified until Inspector review)'),
                              isThreeLine: true,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                )
              : _tabIndex == 2
                  ? FutureBuilder<List<Package>>(
                      future: prodRepo.listPackages(),
                      builder: (context, snap) {
                        if (snap.hasError) {
                          return Center(child: Text('Error loading packages: ${snap.error}'));
                        }
                        if (snap.connectionState == ConnectionState.waiting && !snap.hasData) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        final pkgs = snap.data ?? [];
                        if (pkgs.isEmpty) {
                          return const Center(child: Text('No packages available to compare.'));
                        }
                        return ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            Text(t['compare']!,
                                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                            const SizedBox(height: 8),
                            ...pkgs.map(
                              (pkg) => Card(
                                margin: const EdgeInsets.only(bottom: 10),
                                child: ListTile(
                                  title: Text('${pkg.declaredQtyValue} ${pkg.declaredQtyUnit} • MRP ₹${pkg.declaredMrp ?? 0}'),
                                  subtitle: Text(pkg.packageType),
                                  trailing: Chip(label: Text(_unitPrice(pkg))),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    )
                  : _tabIndex == 3
                      ? FutureBuilder<List<Complaint>>(
                          future: cmpRepo.listComplaints(),
                          builder: (context, snap) {
                            final items = snap.data ?? [];
                            return ListView(
                              padding: const EdgeInsets.all(16),
                              children: [
                                Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        Text(t['raise']!,
                                            style: const TextStyle(fontWeight: FontWeight.w700)),
                                        const SizedBox(height: 8),
                                        TextField(
                                          controller: _prodCtrl,
                                          decoration: const InputDecoration(
                                            labelText: 'Product',
                                            border: OutlineInputBorder(),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        TextField(
                                          controller: _locCtrl,
                                          decoration: const InputDecoration(
                                            labelText: 'Store Location',
                                            border: OutlineInputBorder(),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        TextField(
                                          controller: _descCtrl,
                                          decoration: const InputDecoration(
                                            labelText: 'Description',
                                            border: OutlineInputBorder(),
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        FilledButton(
                                          onPressed: _submitComplaint,
                                          child: const Text('Submit Complaint Locally'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(t['track']!,
                                    style: const TextStyle(fontWeight: FontWeight.w700)),
                                const SizedBox(height: 8),
                                ...items.map(
                                  (c) => Card(
                                    margin: const EdgeInsets.only(bottom: 8),
                                    child: ListTile(
                                      title: Text('${c.complaintCode} • ${c.productName}'),
                                      subtitle: Text('${c.storeLocation} • ${c.syncState}'),
                                      trailing: Chip(label: Text(c.currentStatus)),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        )
                      : ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            OutlinedButton.icon(
                              onPressed: () {
                                ref.read(localAccessProvider.notifier).clearRole();
                                context.go('/roles');
                              },
                              icon: const Icon(Icons.logout_rounded),
                              label: const Text('Switch Role'),
                            ),
                          ],
                        ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.qr_code_scanner_outlined), selectedIcon: Icon(Icons.qr_code_scanner_rounded), label: 'Scan'),
          NavigationDestination(icon: Icon(Icons.compare_arrows_outlined), selectedIcon: Icon(Icons.compare_arrows_rounded), label: 'Compare'),
          NavigationDestination(icon: Icon(Icons.message_outlined), selectedIcon: Icon(Icons.message_rounded), label: 'Complaints'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}
