import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/security/local_access_controller.dart';
import '../../../core/theme/app_theme.dart';

class SellerShell extends ConsumerStatefulWidget {
  const SellerShell({super.key});

  @override
  ConsumerState<SellerShell> createState() => _SellerShellState();
}

class _SellerShellState extends ConsumerState<SellerShell> {
  int _tabIndex = 0;

  static const _titles = [
    'Seller Dashboard',
    'Pre-Print Label Check',
    'Fix Suggestions',
    'Product Trends',
    'Seller Profile',
  ];

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_tabIndex],
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      body: _tabIndex == 0
          ? FutureBuilder<int>(
              future: db.countSellerChecks(),
              builder: (context, snap) {
                final count = snap.data ?? 0;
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
                        title: const Text('Local Seller Label Checks'),
                        trailing: Text(
                          '$count',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  ],
                );
              },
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
                  child: Text(
                    '${_titles[_tabIndex]} module ready for Phase 4B.',
                    style: const TextStyle(color: PackSureColors.textSecondary),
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
