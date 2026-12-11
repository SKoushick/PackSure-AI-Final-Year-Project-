import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/security/local_access_controller.dart';
import '../../../core/theme/app_theme.dart';

class CustomerShell extends ConsumerStatefulWidget {
  const CustomerShell({super.key});

  @override
  ConsumerState<CustomerShell> createState() => _CustomerShellState();
}

class _CustomerShellState extends ConsumerState<CustomerShell> {
  int _tabIndex = 0;

  static const _titles = [
    'PackSure Consumer',
    'Scan & Verify',
    'Compare Products',
    'My Complaints',
    'Consumer Profile',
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
              future: db.countPendingComplaints(),
              builder: (context, snap) {
                final count = snap.data ?? 0;
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Verify Before You Buy',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Local SQLite Consumer Shell • Customer results are advisory and never official inspection decisions.',
                              style: TextStyle(fontSize: 12.5, color: PackSureColors.textSecondary),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Local Complaints Stored: $count',
                              style: const TextStyle(fontWeight: FontWeight.w700, color: PackSureColors.teal700),
                            ),
                          ],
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
