import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../domain/historical_replay_service.dart';

class HistoricalReplayScreen extends ConsumerStatefulWidget {
  const HistoricalReplayScreen({
    super.key,
    required this.inspection,
    this.initialPreview,
  });

  final Inspection inspection;
  final HistoricalReplayPreview? initialPreview;

  @override
  ConsumerState<HistoricalReplayScreen> createState() =>
      _HistoricalReplayScreenState();
}

class _HistoricalReplayScreenState
    extends ConsumerState<HistoricalReplayScreen> {
  final _reasonCtrl = TextEditingController();
  bool _showCurrentComparison = false;
  bool _isSaving = false;
  Future<HistoricalReplayPreview>? _previewFuture;

  @override
  void initState() {
    super.initState();
    _previewFuture = widget.initialPreview != null
        ? Future.value(widget.initialPreview!)
        : ref
              .read(historicalReplayServiceProvider)
              .loadAndReplay(widget.inspection.id);
  }

  void _reload() {
    _previewFuture = ref
        .read(historicalReplayServiceProvider)
        .loadAndReplay(widget.inspection.id);
  }

  @override
  void dispose() {
    _reasonCtrl.dispose();
    super.dispose();
  }

  Future<void> _confirmAndSaveReplay(HistoricalReplayPreview preview) async {
    final reason = _reasonCtrl.text.trim();
    if (reason.length < 5) {
      _toast('Enter an explicit replay reason (min 5 chars) before saving.');
      return;
    }
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Save Historical Replay?'),
        content: Text(
          'This saves a separate replay record (isReevaluation = true) for reference date ${preview.inspection.referenceDate}.\n\nOriginal evaluation, snapshot, and PDFs will NOT be modified.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Confirm & Save'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;

    setState(() => _isSaving = true);
    try {
      await ref
          .read(historicalReplayServiceProvider)
          .saveReplayEvaluation(
            inspectionId: widget.inspection.id,
            inspectorId: 'demo-inspector-1',
            replayReason: reason,
            preview: preview,
          );
      if (!mounted) return;
      setState(_reload);
      _toast('Historical replay saved separately (original preserved).');
    } catch (e) {
      _toast('Failed to save replay: $e');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _generateReplayPdf(HistoricalReplayPreview preview) async {
    final reason = _reasonCtrl.text.trim();
    if (reason.length < 5) {
      _toast('Enter an explicit replay reason (min 5 chars) for Replay PDF.');
      return;
    }
    setState(() => _isSaving = true);
    try {
      final report = await ref
          .read(historicalReplayServiceProvider)
          .generateReplayPdf(
            inspectionId: widget.inspection.id,
            inspectorId: 'demo-inspector-1',
            replayReason: reason,
            unavailableHistoricalRules: preview.missingRuleVersions,
          );
      if (!mounted) return;
      _toast(
        'Replay PDF generated (${report.fileSizeBytes ?? 0} bytes). Previous PDFs preserved.',
      );
    } catch (e) {
      _toast('Failed to generate Replay PDF: $e');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _toast(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Historical Replay • ${widget.inspection.inspectionCode}',
          style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
        ),
      ),
      body: FutureBuilder<HistoricalReplayPreview>(
        future: _previewFuture,
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Error loading replay: ${snap.error}'),
              ),
            );
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final p = snap.data!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildHeaderCard(p),
              if (p.missingRuleVersions.isNotEmpty) ...[
                const SizedBox(height: 10),
                _buildMissingVersionsBanner(p.missingRuleVersions),
              ],
              const SizedBox(height: 12),
              Text(
                'Original vs. Historical Replay (${p.comparisonRows.length} rules)',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),
              if (p.comparisonRows.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(14),
                    child: Text('No historical rules available to compare.'),
                  ),
                )
              else
                ...p.comparisonRows.map(_buildComparisonCard),
              const SizedBox(height: 10),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Compare with Current Approved Rules',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                ),
                subtitle: const Text(
                  'Advisory comparison only — NOT a historical replay',
                  style: TextStyle(fontSize: 11.5),
                ),
                value: _showCurrentComparison,
                onChanged: (v) => setState(() => _showCurrentComparison = v),
              ),
              if (_showCurrentComparison) _buildCurrentComparisonSection(p),
              const SizedBox(height: 12),
              TextField(
                controller: _reasonCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Replay Reason (required, min 5 chars)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: _isSaving
                          ? null
                          : () => _confirmAndSaveReplay(p),
                      child: const Text('Save Replay'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isSaving ? null : () => _generateReplayPdf(p),
                      child: const Text('Generate Replay PDF'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Saved Replay Rows: ${p.savedReplays.length} • Original Evaluation Rows: ${p.originalValidations.length}',
                style: const TextStyle(
                  fontSize: 11.5,
                  color: PackSureColors.textSecondary,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeaderCard(HistoricalReplayPreview p) {
    final i = p.inspection;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              i.productName,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 14.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Category: ${i.category} • Channel: ${i.saleChannel} • Ref Date: ${i.referenceDate}',
              style: const TextStyle(fontSize: 12),
            ),
            Text(
              'Original Outcome: ${i.overallStatus}',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            Text(
              p.snapshot == null
                  ? 'Snapshot: Not finalized (draft replay)'
                  : 'Snapshot Bundle: ${p.snapshot!.resolvedRuleBundleVersion}\nSHA-256: ${p.snapshot!.sha256Hash}',
              style: const TextStyle(
                fontSize: 11,
                color: PackSureColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMissingVersionsBanner(List<String> missing) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF6E6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF5D99A)),
      ),
      child: Text(
        'Unavailable Historical Versions (${missing.length}): ${missing.join(', ')}. Returned UNABLE_TO_VERIFY without substituting current rules.',
        style: const TextStyle(fontSize: 12, color: Color(0xFF7C4D00)),
      ),
    );
  }

  Widget _buildComparisonCard(ReplayComparisonRow row) {
    final changed = row.statusChanged || row.explanationChanged;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: changed ? PackSureColors.warning : PackSureColors.border,
          width: changed ? 1.4 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  row.ruleCode,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                if (changed)
                  const Text(
                    'DIFFERENCE NOTED (Not Auto-Violation)',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: PackSureColors.warning,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            _compLine(
              'Rule Version',
              row.originalVersionId,
              row.replayVersionId,
            ),
            _compLine('Reference Date', row.referenceDate, row.referenceDate),
            _compLine(
              'Evaluation Time',
              row.originalEvaluatedAt?.toIso8601String() ?? 'N/A',
              row.replayEvaluatedAt.toIso8601String(),
            ),
            _compLine('Result', row.originalStatus, row.replayStatus),
            _compLine(
              'Explanation',
              row.originalExplanation,
              row.replayExplanation,
            ),
            Text(
              'Preserved Evidence: ${row.evidenceSummary}',
              style: const TextStyle(
                fontSize: 11,
                color: PackSureColors.navy800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _compLine(String label, String orig, String replay) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: PackSureColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Text('Orig: $orig', style: const TextStyle(fontSize: 11)),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text('Replay: $replay', style: const TextStyle(fontSize: 11)),
        ),
      ],
    ),
  );

  Widget _buildCurrentComparisonSection(HistoricalReplayPreview p) {
    return Card(
      color: PackSureColors.navy50,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Comparison Using Current Approved Rules (Not Historical Replay)',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
            ),
            const SizedBox(height: 6),
            ...p.currentRuleComparison.results
                .where((r) => r.executed)
                .map(
                  (r) => Text(
                    '• ${r.ruleCode} (${r.versionTag}): ${r.status.code}',
                    style: const TextStyle(fontSize: 11.5),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
