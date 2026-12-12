import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/legal_engine/legal_rule_execution_guard.dart';
import '../../../core/legal_engine/legal_rule_models.dart';
import '../../../core/legal_engine/verified_rule_catalog.dart';
import '../../../core/theme/app_theme.dart';

enum RuleViewerFilter {
  all('All'),
  verifiedApproved('Verified & Approved'),
  pending('Pending Verification'),
  conflicting('Conflicting Sources'),
  inactive('Inactive'),
  expired('Expired');

  const RuleViewerFilter(this.label);
  final String label;
}

class LegalRuleViewerScreen extends ConsumerStatefulWidget {
  const LegalRuleViewerScreen({super.key, this.initialReferenceDate});

  final String? initialReferenceDate;

  @override
  ConsumerState<LegalRuleViewerScreen> createState() =>
      _LegalRuleViewerScreenState();
}

class _LegalRuleViewerScreenState extends ConsumerState<LegalRuleViewerScreen> {
  RuleViewerFilter _filter = RuleViewerFilter.all;
  String _searchQuery = '';
  late String _selectedDate;
  String _selectedChannel = 'RETAIL';

  static const _presetDates = [
    '2017-06-01',
    '2020-01-01',
    '2024-06-01',
    '2026-12-12',
  ];

  @override
  void initState() {
    super.initState();
    _selectedDate =
        widget.initialReferenceDate ??
        DateTime.now().toUtc().toIso8601String().split('T').first;
  }

  List<LegalRuleVersionRecord> _filteredRules() {
    final q = _searchQuery.trim().toLowerCase();
    return VerifiedRuleCatalog.allRules.where((r) {
      if (q.isNotEmpty) {
        final hay =
            '${r.definition.ruleCode} ${r.definition.clauseReference} ${r.requirementText} ${r.versionTag}'
                .toLowerCase();
        if (!hay.contains(q)) return false;
      }
      switch (_filter) {
        case RuleViewerFilter.all:
          return true;
        case RuleViewerFilter.verifiedApproved:
          return r.verificationStatus ==
                  LegalVerificationStatus.verifiedOfficial &&
              r.approvalStatus == LegalApprovalStatus.approved;
        case RuleViewerFilter.pending:
          return r.verificationStatus ==
              LegalVerificationStatus.pendingVerification;
        case RuleViewerFilter.conflicting:
          return r.verificationStatus ==
              LegalVerificationStatus.conflictingSources;
        case RuleViewerFilter.inactive:
          return r.verificationStatus !=
                  LegalVerificationStatus.verifiedOfficial ||
              r.approvalStatus != LegalApprovalStatus.approved;
        case RuleViewerFilter.expired:
          if (r.verificationStatus == LegalVerificationStatus.expired) {
            return true;
          }
          if (r.effectiveTo != null) {
            final exp = DateTime.tryParse(r.effectiveTo!);
            final sel = DateTime.tryParse(_selectedDate);
            if (exp != null && sel != null && sel.isAfter(exp)) return true;
          }
          return false;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final rules = _filteredRules();
    const guard = LegalRuleExecutionGuard();
    final previewInput = LegalValidationInput(
      inspectionId: 'rule-viewer-preview',
      referenceDate: _selectedDate,
      productName: 'Preview Commodity',
      productCategory: 'Biscuits',
      packageType: 'Pre-packed Retail Pouch',
      saleChannel: _selectedChannel,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Legal Rule Version Viewer',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xFFFEF6E6),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: const Text(
              'Read-Only Legal Library: Pending, conflicting, expired & demo rules cannot be activated from the UI.',
              style: TextStyle(fontSize: 11.5, color: Color(0xFF7C4D00)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
            child: TextField(
              decoration: const InputDecoration(
                isDense: true,
                hintText: 'Search rule code, clause, or requirement...',
                prefixIcon: Icon(Icons.search_rounded),
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _searchQuery = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _presetDates.contains(_selectedDate)
                        ? _selectedDate
                        : null,
                    decoration: const InputDecoration(
                      isDense: true,
                      labelText: 'Inspect Effective Date',
                      border: OutlineInputBorder(),
                    ),
                    hint: Text(_selectedDate),
                    items: _presetDates
                        .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _selectedDate = v);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'RETAIL', label: Text('Retail')),
                    ButtonSegment(value: 'ONLINE', label: Text('Online')),
                  ],
                  selected: {_selectedChannel},
                  onSelectionChanged: (s) =>
                      setState(() => _selectedChannel = s.first),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Row(
              children: RuleViewerFilter.values
                  .map(
                    (f) => Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text(
                          f.label,
                          style: const TextStyle(fontSize: 11),
                        ),
                        selected: _filter == f,
                        onSelected: (_) => setState(() => _filter = f),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            child: rules.isEmpty
                ? const Center(child: Text('No legal rules match your filter.'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 20),
                    itemCount: rules.length,
                    itemBuilder: (ctx, i) {
                      final r = rules[i];
                      final gate = guard.evaluateGate(
                        ruleVersion: r,
                        input: previewInput,
                      );
                      return _buildRuleCard(r, gate);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildRuleCard(LegalRuleVersionRecord r, RuleGuardDecision gate) {
    final isVerified =
        r.verificationStatus == LegalVerificationStatus.verifiedOfficial;
    final badgeColor = isVerified && gate.allowed
        ? PackSureColors.success
        : (r.verificationStatus == LegalVerificationStatus.conflictingSources
              ? PackSureColors.danger
              : PackSureColors.warning);

    final execLabel = gate.allowed
        ? (r.definition.isAdvisoryOnly
              ? 'ADVISORY / MANUAL_REVIEW'
              : 'ACTIVE ON $_selectedDate')
        : 'INACTIVE (${gate.blockedStatus?.code ?? 'GUARDED'})';

    final pubDateText = isVerified
        ? r.effectiveFrom
        : 'Pending Official Gazette PDF verification';

    final sourcePageNote = isVerified
        ? 'Verified statutory clause (${r.definition.sourceId})'
        : 'Official PDF not yet retrieved/inspected — Page & paragraph pending';

    final appText = [
      if (r.applicability.saleChannels.isNotEmpty)
        'Channels: ${r.applicability.saleChannels.join(', ')}'
      else
        'Channels: ALL',
      if (r.applicability.productCategories.isNotEmpty)
        'Categories: ${r.applicability.productCategories.join(', ')}',
      if (r.applicability.requiresImported) 'Imported commodities only',
    ].join(' • ');

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
        title: Row(
          children: [
            Expanded(
              child: Text(
                '${r.definition.ruleCode} • ${r.definition.clauseReference}',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13.5,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                r.verificationStatus.code,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: badgeColor,
                ),
              ),
            ),
          ],
        ),
        subtitle: Text(
          '${r.versionTag} • Approval: ${r.approvalStatus.code}\n$execLabel',
          style: const TextStyle(
            fontSize: 11.5,
            color: PackSureColors.textSecondary,
          ),
        ),
        children: [
          _kv('Title / Act', r.definition.actOrRuleName),
          _kv('Description', r.requirementText),
          _kv('Version ID', '${r.versionId} (${r.versionTag})'),
          _kv('Publication Date', pubDateText),
          _kv('Effective From', r.effectiveFrom),
          _kv('Effective To', r.effectiveTo ?? 'Open-ended'),
          _kv('Verification Status', r.verificationStatus.code),
          _kv('Approval Status', r.approvalStatus.code),
          _kv('Applicability', appText),
          _kv('Exemptions', r.exemptionsDescription),
          _kv('Official Source', r.definition.sourceReference),
          _kv('Source Page / Para', sourcePageNote),
          _kv('Execution Status', execLabel),
          if (!gate.allowed && gate.blockReason != null)
            _kv('Guard Reason', gate.blockReason!),
        ],
      ),
    );
  }

  Widget _kv(String k, String v) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            k,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: PackSureColors.textSecondary,
            ),
          ),
        ),
        Expanded(child: Text(v, style: const TextStyle(fontSize: 11.5))),
      ],
    ),
  );
}
