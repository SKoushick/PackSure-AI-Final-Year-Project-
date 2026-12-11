import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/security/local_access_controller.dart';
import '../../../core/theme/app_theme.dart';

class InspectorShell extends ConsumerStatefulWidget {
  const InspectorShell({super.key});

  @override
  ConsumerState<InspectorShell> createState() => _InspectorShellState();
}

class _InspectorShellState extends ConsumerState<InspectorShell> {
  int _tabIndex = 0;

  static const _titles = [
    'Inspector Home',
    'Field Inspections',
    'Citizen Complaints',
    'Case History',
    'Inspector Profile',
  ];

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _titles[_tabIndex],
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const Text(
              'Local-First SQLite • Offline Ready',
              style: TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(99),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.offline_pin_rounded, size: 13, color: Color(0xFF99F6E4)),
                SizedBox(width: 4),
                Text(
                  'LOCAL',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ],
      ),
      body: _buildBody(db),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.camera_alt_outlined), selectedIcon: Icon(Icons.camera_alt_rounded), label: 'Inspections'),
          NavigationDestination(icon: Icon(Icons.report_problem_outlined), selectedIcon: Icon(Icons.report_problem_rounded), label: 'Complaints'),
          NavigationDestination(icon: Icon(Icons.work_outline_rounded), selectedIcon: Icon(Icons.work_rounded), label: 'Cases'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildBody(AppDatabase db) {
    if (_tabIndex == 0) {
      return FutureBuilder<(int, int)>(
        future: Future.wait([db.countInspections(), db.countPendingComplaints()])
            .then((vals) => (vals[0], vals[1])),
        builder: (context, snap) {
          final inspCount = snap.data?.$1 ?? 0;
          final cmpCount = snap.data?.$2 ?? 0;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [PackSureColors.navy800, PackSureColors.teal700],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Insp. R. Deshmukh (Local Demo)',
                      style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Phase 4A Shell • Connected to Drift SQLite',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: PackSureColors.teal600,
                      ),
                      onPressed: () => setState(() => _tabIndex = 1),
                      icon: const Icon(Icons.camera_alt_rounded),
                      label: const Text('Start New Inspection (Phase 4B)'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: 'SQLite Inspections',
                      value: '$inspCount',
                      color: PackSureColors.navy800,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatCard(
                      label: 'Open Complaints',
                      value: '$cmpCount',
                      color: PackSureColors.warning,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      );
    }

    if (_tabIndex == 3) {
      return FutureBuilder<List<Inspection>>(
        future: db.getAllInspections(),
        builder: (context, snap) {
          final items = snap.data ?? [];
          if (items.isEmpty) {
            return const Center(child: Text('No local inspections yet.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final item = items[i];
              return Card(
                child: ListTile(
                  title: Text(item.productName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  subtitle: Text('${item.inspectionCode} • ${item.category} • ${item.syncState}'),
                  trailing: Text(item.overallStatus, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                ),
              );
            },
          );
        },
      );
    }

    if (_tabIndex == 4) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.badge_rounded, color: PackSureColors.navy800),
              title: Text('Insp. Rajesh Deshmukh'),
              subtitle: Text('Access Mode: LOCAL_DEMO (Not government-verified)'),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              ref.read(localAccessProvider.notifier).clearRole();
              context.go('/roles');
            },
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Switch Role'),
          ),
        ],
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          '${_titles[_tabIndex]} module scaffold ready for Phase 4B feature migration.',
          textAlign: TextAlign.center,
          style: const TextStyle(color: PackSureColors.textSecondary),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, color: PackSureColors.textMuted)),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
