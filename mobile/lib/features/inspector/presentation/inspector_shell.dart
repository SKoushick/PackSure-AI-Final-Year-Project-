import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/repositories/packsure_repositories.dart';
import '../../../core/security/local_access_controller.dart';
import '../../../core/theme/app_theme.dart';
import 'inspection_detail_screen.dart';
import 'inspection_flow_screen.dart';
import 'legal_rule_viewer_screen.dart';

class InspectorShell extends ConsumerStatefulWidget {
  const InspectorShell({super.key});

  @override
  ConsumerState<InspectorShell> createState() => _InspectorShellState();
}

class _InspectorShellState extends ConsumerState<InspectorShell> {
  int _tabIndex = 0;
  String _caseSearch = '';
  String _caseFilter = 'All';
  String _caseJurisdiction = 'All';
  String _caseDateFilter = '';
  String _complaintSearch = '';
  String _complaintStatusFilter = 'All';

  static const _titles = [
    'Inspector Home',
    'Field Tools & Rules',
    'Citizen Complaints',
    'Case History',
    'Inspector Profile',
  ];

  void _openInspectionFlow({
    String? existingInspectionId,
    String initialProductName = 'Golden Crunch Digestive Biscuits',
    String initialCategory = 'Biscuits',
    String? sourceComplaintId,
  }) {
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => InspectionFlowScreen(
              existingInspectionId: existingInspectionId,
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

  void _openInspectionDetail(Inspection item) {
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => InspectionDetailScreen(inspection: item),
          ),
        )
        .then((_) {
          if (mounted) setState(() {});
        });
  }

  Future<void> _showComplaintDetailSheet(
    Complaint c,
    ComplaintRepository cmpRepo,
  ) async {
    String selectedStatus = c.currentStatus;
    String selectedPriority = c.priority;
    final noteCtrl = TextEditingController();
    final history = await cmpRepo.getComplaintHistory(c.id);
    if (!mounted) {
      noteCtrl.dispose();
      return;
    }

    const statuses = [
      'RECEIVED',
      'UNDER_REVIEW',
      'INSPECTION_REQUIRED',
      'INVESTIGATION_IN_PROGRESS',
      'RESOLVED',
      'REJECTED',
      'CLOSED',
    ];
    const priorities = ['Low', 'Medium', 'High', 'Critical'];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.of(ctx).viewInsets.bottom + 16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      '${c.complaintCode} • ${c.productName}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Category: ${c.category} • Store: ${c.storeLocation}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(
                      'Complainant ID: ${c.customerId} • Sync: ${c.syncState}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: PackSureColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Reason: ${c.reason}\nDetails: ${c.description}',
                      style: const TextStyle(fontSize: 12.5),
                    ),
                    if ((c.evidenceImageRelPath ?? '').isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          'Evidence Ref: ${c.evidenceImageRelPath}',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                    const Divider(height: 20),
                    DropdownButtonFormField<String>(
                      initialValue: statuses.contains(selectedStatus)
                          ? selectedStatus
                          : statuses.first,
                      decoration: const InputDecoration(
                        labelText: 'Update Complaint Status',
                        border: OutlineInputBorder(),
                      ),
                      items: statuses
                          .map(
                            (s) => DropdownMenuItem(value: s, child: Text(s)),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setModalState(() => selectedStatus = v);
                      },
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      initialValue: priorities.contains(selectedPriority)
                          ? selectedPriority
                          : 'Medium',
                      decoration: const InputDecoration(
                        labelText: 'Priority',
                        border: OutlineInputBorder(),
                      ),
                      items: priorities
                          .map(
                            (p) => DropdownMenuItem(value: p, child: Text(p)),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) {
                          setModalState(() => selectedPriority = v);
                        }
                      },
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: noteCtrl,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Remarks / Priority Reason (Required)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.of(ctx).pop();
                              _openInspectionFlow(
                                initialProductName: c.productName,
                                initialCategory: c.category,
                                sourceComplaintId: c.id,
                              );
                            },
                            child: const Text('Start Inspection'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton(
                            onPressed: () async {
                              final note = noteCtrl.text.trim();
                              if (note.length < 4) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Enter remarks/reason (min 4 chars).',
                                    ),
                                  ),
                                );
                                return;
                              }
                              await cmpRepo.updateComplaintManagement(
                                complaintId: c.id,
                                actorId: 'demo-inspector-1',
                                newStatus: selectedStatus,
                                newPriority: selectedPriority,
                                assignedInspectorId: 'demo-inspector-1',
                                note: note,
                              );
                              if (!ctx.mounted) return;
                              Navigator.of(ctx).pop();
                              if (mounted) setState(() {});
                            },
                            child: const Text('Save Update'),
                          ),
                        ),
                      ],
                    ),
                    if (history.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        'Status History (${history.length})',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                        ),
                      ),
                      ...history
                          .take(5)
                          .map(
                            (h) => ListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                '${h.previousStatus ?? 'NEW'} → ${h.newStatus}',
                                style: const TextStyle(fontSize: 12),
                              ),
                              subtitle: Text(
                                '${h.changedAt.toIso8601String()} • ${h.note ?? ''}',
                                style: const TextStyle(fontSize: 11),
                              ),
                            ),
                          ),
                    ],
                  ],
                ),
              ),
            );
          },
        );
      },
    );
    noteCtrl.dispose();
  }

  Future<void> _showEditProfileDialog(
    User profile,
    InspectorProfileRepository repo,
  ) async {
    final nameCtrl = TextEditingController(text: profile.fullName);
    final desigCtrl = TextEditingController(
      text: profile.designation ?? 'Inspector of Legal Metrology (DEMO)',
    );
    final deptCtrl = TextEditingController(
      text: profile.department ?? 'Department of Legal Metrology (Demo)',
    );
    final officeCtrl = TextEditingController(
      text: profile.officeName ?? 'Pune Divisional Metrology Office (DEMO)',
    );
    final jurCtrl = TextEditingController(
      text: profile.jurisdiction ?? 'Pune Division - Zone A',
    );
    final distCtrl = TextEditingController(text: profile.district ?? 'Pune');
    final stateCtrl = TextEditingController(
      text: profile.stateName ?? 'Maharashtra',
    );
    final phoneCtrl = TextEditingController(text: profile.phone ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Demo Inspector Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Inspector Name'),
              ),
              TextField(
                controller: desigCtrl,
                decoration: const InputDecoration(labelText: 'Designation'),
              ),
              TextField(
                controller: deptCtrl,
                decoration: const InputDecoration(labelText: 'Department'),
              ),
              TextField(
                controller: officeCtrl,
                decoration: const InputDecoration(labelText: 'Office Name'),
              ),
              TextField(
                controller: jurCtrl,
                decoration: const InputDecoration(labelText: 'Jurisdiction'),
              ),
              TextField(
                controller: distCtrl,
                decoration: const InputDecoration(labelText: 'District'),
              ),
              TextField(
                controller: stateCtrl,
                decoration: const InputDecoration(labelText: 'State'),
              ),
              TextField(
                controller: phoneCtrl,
                decoration: const InputDecoration(labelText: 'Contact Phone'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (saved == true && nameCtrl.text.trim().isNotEmpty) {
      await repo.updateInspectorProfile(
        id: profile.id,
        fullName: nameCtrl.text.trim(),
        designation: desigCtrl.text.trim(),
        department: deptCtrl.text.trim(),
        officeName: officeCtrl.text.trim(),
        jurisdiction: jurCtrl.text.trim(),
        district: distCtrl.text.trim(),
        stateName: stateCtrl.text.trim(),
        phone: phoneCtrl.text.trim(),
        email: profile.email,
      );
      if (mounted) setState(() {});
    }
    nameCtrl.dispose();
    desigCtrl.dispose();
    deptCtrl.dispose();
    officeCtrl.dispose();
    jurCtrl.dispose();
    distCtrl.dispose();
    stateCtrl.dispose();
    phoneCtrl.dispose();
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
                  'OFFLINE',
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
    final profileRepo = ref.watch(inspectorProfileRepoProvider);

    if (_tabIndex == 0) {
      return FutureBuilder<(List<Inspection>, List<Complaint>, User?)>(
        future:
            Future.wait([
              inspRepo.listInspections(),
              cmpRepo.listComplaints(),
              profileRepo.getInspectorProfile(),
            ]).then(
              (vals) => (
                vals[0] as List<Inspection>,
                vals[1] as List<Complaint>,
                vals[2] as User?,
              ),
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
          final profile = snap.data?.$3;

          final completed = inspections
              .where((i) => i.overallStatus != 'DRAFT')
              .length;
          final drafts = inspections
              .where((i) => i.overallStatus == 'DRAFT')
              .length;
          final pendingManual = inspections
              .where(
                (i) =>
                    i.overallStatus == 'PENDING_REVIEW' ||
                    i.overallStatus == 'MANUAL_REVIEW_REQUIRED',
              )
              .length;
          final violations = inspections
              .where((i) => i.overallStatus == 'CONFIRMED_VIOLATION')
              .length;
          final openComplaints = complaints
              .where(
                (c) =>
                    c.currentStatus != 'Resolved' &&
                    c.currentStatus != 'RESOLVED' &&
                    c.currentStatus != 'CLOSED' &&
                    c.currentStatus != 'REJECTED',
              )
              .length;
          final highPriorityComplaints = complaints
              .where(
                (c) =>
                    (c.priority == 'High' || c.priority == 'Critical') &&
                    c.currentStatus != 'RESOLVED' &&
                    c.currentStatus != 'CLOSED',
              )
              .toList();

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
                    Text(
                      profile?.fullName ?? 'Insp. R. Deshmukh (Local Demo)',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${profile?.jurisdiction ?? 'Local Jurisdiction'} • DEMO Account',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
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
                      label: 'Total Inspections',
                      value: '${inspections.length}',
                      color: PackSureColors.navy800,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatCard(
                      label: 'Completed',
                      value: '$completed',
                      color: PackSureColors.success,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatCard(
                      label: 'Drafts',
                      value: '$drafts',
                      color: PackSureColors.teal700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: 'Violations',
                      value: '$violations',
                      color: PackSureColors.danger,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatCard(
                      label: 'Manual Review',
                      value: '$pendingManual',
                      color: PackSureColors.warning,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatCard(
                      label: 'Complaints (${complaints.length})',
                      value: '$openComplaints',
                      color: PackSureColors.navy800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => setState(() => _tabIndex = 2),
                      icon: const Icon(Icons.report_problem_outlined, size: 16),
                      label: const Text('Complaints'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const LegalRuleViewerScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.gavel_rounded, size: 16),
                      label: const Text('Rule Viewer'),
                    ),
                  ),
                ],
              ),
              if (highPriorityComplaints.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  'High-Priority Complaints (${highPriorityComplaints.length})',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),
                ...highPriorityComplaints
                    .take(3)
                    .map(
                      (c) => Card(
                        margin: const EdgeInsets.only(bottom: 6),
                        child: ListTile(
                          dense: true,
                          title: Text(
                            '${c.complaintCode} • ${c.productName}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text('${c.priority} • ${c.currentStatus}'),
                          onTap: () => _showComplaintDetailSheet(c, cmpRepo),
                        ),
                      ),
                    ),
              ],
              const SizedBox(height: 16),
              const Text(
                'Recent Inspection Activity',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
              ),
              const SizedBox(height: 6),
              if (inspections.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Text(
                          'No inspections recorded locally yet.',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),
                        FilledButton(
                          onPressed: () => _openInspectionFlow(),
                          child: const Text('Create First Inspection'),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...inspections
                    .take(5)
                    .map(
                      (item) => Card(
                        margin: const EdgeInsets.only(bottom: 6),
                        child: ListTile(
                          dense: true,
                          title: Text(
                            item.productName,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            '${item.inspectionCode} • ${item.overallStatus}',
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => _openInspectionDetail(item),
                        ),
                      ),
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
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const LegalRuleViewerScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.gavel_rounded),
                label: const Text('Open Legal Rule Version Viewer'),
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
                'Offline Sync Queue (${queue.length} queued locally)',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Cloud synchronization is not enabled in this offline build. Local records are preserved safely.',
                style: TextStyle(
                  fontSize: 11.5,
                  color: PackSureColors.textMuted,
                ),
              ),
            ],
          );
        },
      );
    }

    if (_tabIndex == 2) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search complaints by code, product, store...',
                prefixIcon: Icon(Icons.search_rounded),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _complaintSearch = v),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              children:
                  const [
                        'All',
                        'Submitted',
                        'RECEIVED',
                        'UNDER_REVIEW',
                        'INSPECTION_REQUIRED',
                        'INVESTIGATION_IN_PROGRESS',
                        'RESOLVED',
                        'REJECTED',
                        'CLOSED',
                      ]
                      .map(
                        (s) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(
                              s,
                              style: const TextStyle(fontSize: 11),
                            ),
                            selected: _complaintStatusFilter == s,
                            onSelected: (_) =>
                                setState(() => _complaintStatusFilter = s),
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Complaint>>(
              future: cmpRepo.listComplaints(
                query: _complaintSearch,
                status: _complaintStatusFilter,
              ),
              builder: (context, snap) {
                if (snap.hasError) {
                  return Center(
                    child: Text(
                      'Error loading local complaints: ${snap.error}',
                    ),
                  );
                }
                if (snap.connectionState == ConnectionState.waiting &&
                    !snap.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final items = snap.data ?? [];
                if (items.isEmpty) {
                  return const Center(
                    child: Text('No matching citizen complaints in SQLite.'),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    final c = items[i];
                    return Card(
                      child: InkWell(
                        onTap: () => _showComplaintDetailSheet(c, cmpRepo),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${c.complaintCode} • ${c.priority}',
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
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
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
                                    onPressed: () =>
                                        _showComplaintDetailSheet(c, cmpRepo),
                                    child: const Text('Review / Update'),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: FilledButton(
                                      onPressed: () => _openInspectionFlow(
                                        initialProductName: c.productName,
                                        initialCategory: c.category,
                                        sourceComplaintId: c.id,
                                      ),
                                      child: const Text('Start Inspection'),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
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

    if (_tabIndex == 3) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search by product, ID, establishment, district...',
                prefixIcon: Icon(Icons.search_rounded),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _caseSearch = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      isDense: true,
                      hintText: 'Date (YYYY-MM-DD)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) => setState(() => _caseDateFilter = v),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _caseJurisdiction,
                    isExpanded: true,
                    isDense: true,
                    decoration: const InputDecoration(
                      labelText: 'Jurisdiction',
                      border: OutlineInputBorder(),
                    ),
                    items:
                        const [
                              'All',
                              'Pune Division - Zone A',
                              'Mumbai Suburban',
                              'Nagpur Central',
                            ]
                            .map(
                              (j) => DropdownMenuItem(
                                value: j,
                                child: Text(
                                  j,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _caseJurisdiction = v);
                    },
                  ),
                ),
              ],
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
                jurisdiction: _caseJurisdiction,
                datePrefix: _caseDateFilter,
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
                          '${item.inspectionCode} • ${item.category} • ${item.syncState}'
                          '${(item.establishmentName ?? '').isNotEmpty ? '\n${item.establishmentName}' : ''}',
                        ),
                        trailing: Text(
                          item.overallStatus,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        onTap: () => _openInspectionDetail(item),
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

    return FutureBuilder<User?>(
      future: profileRepo.getInspectorProfile(),
      builder: (context, snap) {
        final profile = snap.data;
        if (snap.connectionState == ConnectionState.waiting && !snap.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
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
                      children: [
                        const Icon(
                          Icons.badge_rounded,
                          color: PackSureColors.navy800,
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                profile?.fullName ??
                                    'Insp. R. Deshmukh (Local Demo)',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                'ID: ${profile?.id ?? 'demo-inspector-1'} • DEMO PROFILE',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: PackSureColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 18),
                    Text(
                      'Designation: ${profile?.designation ?? 'Inspector of Legal Metrology (DEMO)'}',
                    ),
                    Text(
                      'Department: ${profile?.department ?? 'Department of Legal Metrology (Demo)'}',
                    ),
                    Text(
                      'Office: ${profile?.officeName ?? 'Pune Divisional Metrology Office (DEMO)'}',
                    ),
                    Text(
                      'Jurisdiction: ${profile?.jurisdiction ?? 'Pune Division - Zone A'}',
                    ),
                    Text(
                      'District / State: ${profile?.district ?? 'Pune'}, ${profile?.stateName ?? 'Maharashtra'}',
                    ),
                    Text(
                      'Contact: ${profile?.phone ?? '+91-20-2555-0142 (DEMO)'} • ${profile?.email ?? 'inspector.demo@packsure.local'}',
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Permissions: INSPECTOR (Create/Review/Finalize/Replay/Rule Viewer) • Access Mode: LOCAL_DEMO (Not official government authentication)',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: PackSureColors.warning,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            if (profile != null)
              FilledButton.tonalIcon(
                onPressed: () => _showEditProfileDialog(profile, profileRepo),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Edit Demo Profile'),
              ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () {
                ref.read(localAccessProvider.notifier).clearRole();
                context.go('/roles');
              },
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Logout / Switch Role'),
            ),
          ],
        );
      },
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
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: PackSureColors.textMuted,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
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
