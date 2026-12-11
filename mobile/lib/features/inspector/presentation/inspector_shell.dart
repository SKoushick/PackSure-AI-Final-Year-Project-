import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/repositories/packsure_repositories.dart';
import '../../../core/security/local_access_controller.dart';
import '../../../core/theme/app_theme.dart';
import 'inspection_flow_screen.dart';

class InspectorShell extends ConsumerStatefulWidget {
  const InspectorShell({super.key});

  @override
  ConsumerState<InspectorShell> createState() => _InspectorShellState();
}

class _InspectorShellState extends ConsumerState<InspectorShell> {
  int _tabIndex = 0;
  String _caseSearch = '';
  String _caseFilter = 'All';

  static const _titles = [
    'Inspector Home',
    'Field Tools & Rules',
    'Citizen Complaints',
    'Case History',
    'Inspector Profile',
  ];

  void _openInspectionFlow({
    String initialProductName = 'Golden Crunch Digestive Biscuits',
    String initialCategory = 'Biscuits',
    String? sourceComplaintId,
  }) {
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => InspectionFlowScreen(
              initialProductName: initialProductName,
              initialCategory: initialCategory,
              sourceComplaintId: sourceComplaintId,
              onFinished: () => Navigator.of(context).pop(),
            ),
          ),
        )
        .then((_) {
          if (mounted) setState(() {});
        });
  }

  @override
  Widget build(BuildContext context) {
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
                Icon(
                  Icons.offline_pin_rounded,
                  size: 13,
                  color: Color(0xFF99F6E4),
                ),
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
      body: _buildBody(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.camera_alt_outlined),
            selectedIcon: Icon(Icons.camera_alt_rounded),
            label: 'Inspections',
          ),
          NavigationDestination(
            icon: Icon(Icons.report_problem_outlined),
            selectedIcon: Icon(Icons.report_problem_rounded),
            label: 'Complaints',
          ),
          NavigationDestination(
            icon: Icon(Icons.work_outline_rounded),
            selectedIcon: Icon(Icons.work_rounded),
            label: 'Cases',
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

  Widget _buildBody() {
    final inspRepo = ref.watch(inspectionRepoProvider);
    final cmpRepo = ref.watch(complaintRepoProvider);
    final ruleRepo = ref.watch(legalRuleRepoProvider);
    final syncRepo = ref.watch(offlineSyncRepoProvider);

    if (_tabIndex == 0) {
      return FutureBuilder<(List<Inspection>, List<Complaint>)>(
        future:
            Future.wait([inspRepo.listInspections(), cmpRepo.listComplaints()])
                .then(
                  (vals) =>
                      (vals[0] as List<Inspection>, vals[1] as List<Complaint>),
                ),
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Error loading local dashboard: ${snap.error}'),
              ),
            );
          }
          if (snap.connectionState == ConnectionState.waiting &&
              !snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final inspections = snap.data?.$1 ?? [];
          final complaints = snap.data?.$2 ?? [];
          final openComplaints = complaints
              .where((c) => c.currentStatus != 'Resolved')
              .length;
          final violations = inspections
              .where((i) => i.overallStatus == 'CONFIRMED_VIOLATION')
              .length;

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
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Offline-First SQLite • 7-Step Inspection Workflow',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: PackSureColors.teal600,
                      ),
                      onPressed: () => _openInspectionFlow(),
                      icon: const Icon(Icons.camera_alt_rounded),
                      label: const Text('Start New Inspection'),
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
                      value: '${inspections.length}',
                      color: PackSureColors.navy800,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatCard(
                      label: 'Confirmed Violations',
                      value: '$violations',
                      color: PackSureColors.danger,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: 'Open Complaints',
                      value: '$openComplaints',
                      color: PackSureColors.warning,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: _StatCard(
                      label: 'Sync Mode',
                      value: 'Local',
                      color: PackSureColors.teal700,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      );
    }

    if (_tabIndex == 1) {
      return FutureBuilder<
        (List<LegalRuleVersion>, List<OfflineSyncQueueData>)
      >(
        future: Future.wait([ruleRepo.listRuleVersions(), syncRepo.listQueue()])
            .then(
              (v) => (
                v[0] as List<LegalRuleVersion>,
                v[1] as List<OfflineSyncQueueData>,
              ),
            ),
        builder: (context, snap) {
          final rules = snap.data?.$1 ?? [];
          final queue = snap.data?.$2 ?? [];
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              FilledButton.icon(
                onPressed: () => _openInspectionFlow(),
                icon: const Icon(Icons.add_a_photo_rounded),
                label: const Text('Launch 7-Step Inspection'),
              ),
              const SizedBox(height: 16),
              const Text(
                'Bundled Legal Rule Versions (SQLite)',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
              ),
              const SizedBox(height: 8),
              ...rules.map(
                (r) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(
                      '${r.versionTag} • ${r.verificationStatus}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      '${r.requirementText}\nEffective: ${r.effectiveFrom}',
                      style: const TextStyle(fontSize: 11.5),
                    ),
                    isThreeLine: true,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Offline Sync Queue (${queue.length} queued)',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          );
        },
      );
    }

    if (_tabIndex == 2) {
      return FutureBuilder<List<Complaint>>(
        future: cmpRepo.listComplaints(),
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(
              child: Text('Error loading local complaints: ${snap.error}'),
            );
          }
          if (snap.connectionState == ConnectionState.waiting &&
              !snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snap.data ?? [];
          if (items.isEmpty) {
            return const Center(
              child: Text('No citizen complaints in SQLite.'),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final c = items[i];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            c.complaintCode,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                          Chip(
                            label: Text(
                              c.currentStatus,
                              style: const TextStyle(fontSize: 10),
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                      Text(
                        c.productName,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '${c.storeLocation} • ${c.reason}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: PackSureColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          OutlinedButton(
                            onPressed: c.currentStatus == 'Resolved'
                                ? null
                                : () async {
                                    await cmpRepo.updateStatus(
                                      complaintId: c.id,
                                      actorId: 'demo-inspector-1',
                                      newStatus: 'Resolved',
                                      note: 'Resolved locally by inspector',
                                    );
                                    setState(() {});
                                  },
                            child: Text(
                              c.currentStatus == 'Resolved'
                                  ? 'Resolved'
                                  : 'Resolve',
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton(
                              onPressed: () => _openInspectionFlow(
                                initialProductName: c.productName,
                                initialCategory: c.category,
                                sourceComplaintId: c.id,
                              ),
                              child: const Text('Convert to Inspection'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      );
    }

    if (_tabIndex == 3) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search cases by product, ID, category...',
                prefixIcon: Icon(Icons.search_rounded),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _caseSearch = v),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              children: ['All', 'CONFIRMED_VIOLATION', 'COMPLIANT', 'DRAFT']
                  .map(
                    (f) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(f, style: const TextStyle(fontSize: 11)),
                        selected: _caseFilter == f,
                        onSelected: (_) => setState(() => _caseFilter = f),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Inspection>>(
              future: inspRepo.listInspections(
                query: _caseSearch,
                status: _caseFilter,
              ),
              builder: (context, snap) {
                if (snap.hasError) {
                  return Center(
                    child: Text('Error loading case history: ${snap.error}'),
                  );
                }
                if (snap.connectionState == ConnectionState.waiting &&
                    !snap.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final items = snap.data ?? [];
                if (items.isEmpty) {
                  return const Center(
                    child: Text('No matching local inspections.'),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    final item = items[i];
                    return Card(
                      child: ListTile(
                        title: Text(
                          item.productName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        subtitle: Text(
                          '${item.inspectionCode} • ${item.category} • ${item.syncState}',
                        ),
                        trailing: Text(
                          item.overallStatus,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        onTap: () async {
                          final snapshot = await inspRepo
                              .getSnapshotForInspection(item.id);
                          if (!context.mounted) return;
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: Text('Snapshot • ${item.inspectionCode}'),
                              content: Text(
                                snapshot == null
                                    ? 'Draft not yet finalized.'
                                    : 'Bundle: ${snapshot.resolvedRuleBundleVersion}\nSHA-256: ${snapshot.sha256Hash}',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  child: const Text('Close'),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      );
    }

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
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: PackSureColors.textMuted,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
