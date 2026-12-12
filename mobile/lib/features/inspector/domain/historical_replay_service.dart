import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/legal_engine/legal_rule_engine_service.dart';
import '../../../core/legal_engine/legal_rule_models.dart';
import '../../../core/legal_engine/verified_rule_catalog.dart';
import '../../../core/repositories/packsure_repositories.dart';
import '../../../core/security/local_access_controller.dart';
import '../../reports/domain/inspection_pdf_generator.dart';

class UnauthorizedReplayException implements Exception {
  UnauthorizedReplayException(this.message);
  final String message;

  @override
  String toString() => 'UnauthorizedReplayException: $message';
}

class ReplayComparisonRow {
  const ReplayComparisonRow({
    required this.ruleId,
    required this.ruleCode,
    required this.originalVersionId,
    required this.replayVersionId,
    required this.referenceDate,
    required this.originalEvaluatedAt,
    required this.replayEvaluatedAt,
    required this.originalStatus,
    required this.replayStatus,
    required this.originalExplanation,
    required this.replayExplanation,
    required this.evidenceSummary,
    required this.statusChanged,
    required this.explanationChanged,
  });

  final String ruleId;
  final String ruleCode;
  final String originalVersionId;
  final String replayVersionId;
  final String referenceDate;
  final DateTime? originalEvaluatedAt;
  final DateTime replayEvaluatedAt;
  final String originalStatus;
  final String replayStatus;
  final String originalExplanation;
  final String replayExplanation;
  final String evidenceSummary;
  final bool statusChanged;
  final bool explanationChanged;
}

class HistoricalReplayPreview {
  const HistoricalReplayPreview({
    required this.inspection,
    required this.snapshot,
    required this.originalDeclarations,
    required this.originalValidations,
    required this.savedReplays,
    required this.historicalEvaluation,
    required this.currentRuleComparison,
    required this.comparisonRows,
    required this.missingRuleVersions,
  });

  final Inspection inspection;
  final InspectionSnapshot? snapshot;
  final List<ExtractedDeclaration> originalDeclarations;
  final List<ValidationResult> originalValidations;
  final List<ValidationResult> savedReplays;
  final LegalRuleBundleEvaluation historicalEvaluation;
  final LegalRuleBundleEvaluation currentRuleComparison;
  final List<ReplayComparisonRow> comparisonRows;
  final List<String> missingRuleVersions;
}

class HistoricalReplayService {
  HistoricalReplayService({
    required this.db,
    required this.inspectionRepo,
    required this.ocrRepo,
    required this.reportRepo,
    required this.engine,
    required this.pdfGenerator,
    this.activeRole = AppRole.inspector,
  });

  final AppDatabase db;
  final InspectionRepository inspectionRepo;
  final OcrRepository ocrRepo;
  final ReportRepository reportRepo;
  final LegalRuleEngineService engine;
  final InspectionPdfGenerator pdfGenerator;
  final AppRole? activeRole;

  void _requireInspectorRole(AppRole? actorRole) {
    final effective = actorRole ?? activeRole;
    if (effective != AppRole.inspector) {
      throw UnauthorizedReplayException(
        'Historical replay is restricted to INSPECTOR role (received: ${effective?.code ?? 'NONE'}).',
      );
    }
  }

  Future<HistoricalReplayPreview> loadAndReplay(
    String inspectionId, {
    AppRole? actorRole,
  }) async {
    _requireInspectorRole(actorRole);
    final inspection = await (db.select(
      db.inspections,
    )..where((t) => t.id.equals(inspectionId))).getSingle();
    final snapshot = await inspectionRepo.getSnapshotForInspection(
      inspectionId,
    );
    final declarations = await ocrRepo.getDeclarationsForInspection(
      inspectionId,
    );
    final allValidations =
        await (db.select(db.validationResults)
              ..where((t) => t.inspectionId.equals(inspectionId))
              ..orderBy([(t) => OrderingTerm.desc(t.evaluatedAt)]))
            .get();
    final weights = await (db.select(
      db.weightVerifications,
    )..where((t) => t.inspectionId.equals(inspectionId))).get();

    final originals = allValidations.where((v) => !v.isReevaluation).toList();
    final replays = allValidations.where((v) => v.isReevaluation).toList();

    final input = _reconstructInput(
      inspection: inspection,
      snapshot: snapshot,
      declarations: declarations,
      weights: weights,
    );

    final (:historicalRules, :missingVersions) = _resolveHistoricalRules(
      snapshot: snapshot,
      originalValidations: originals,
    );

    final historicalEval = engine.evaluateHistoricalSnapshot(
      historicalInput: input,
      historicalRules: historicalRules,
    );

    // Append explicit unavailable results for any missing or hash-mismatched historical versions
    final missingResults = missingVersions.map((verId) {
      return LegalRuleEvaluationResult(
        ruleId: verId,
        ruleCode: verId,
        clauseReference: 'HISTORICAL_VERSION_UNAVAILABLE',
        versionId: verId,
        versionTag: verId,
        sourceReference: 'Snapshot definition unavailable or hash mismatch',
        verificationStatus: LegalVerificationStatus.pendingVerification,
        approvalStatus: LegalApprovalStatus.draft,
        effectiveFrom: inspection.referenceDate,
        effectiveTo: null,
        referenceDate: inspection.referenceDate,
        evaluatedAtUtc: DateTime.now().toUtc(),
        inputValuesUsed: {'missingVersionId': verId},
        status: LegalValidationStatus.unableToVerify,
        explanation:
            'HISTORICAL_VERSION_UNAVAILABLE: Historical rule version "$verId" is unavailable or failed hash verification; manual review required.',
        reason: 'HISTORICAL_VERSION_UNAVAILABLE: Historical rule definition could not be reproduced without substituting current rules.',
        evidenceReferences: const [],
        executed: false,
      );
    }).toList();

    final combinedHistorical = LegalRuleBundleEvaluation(
      results: [...historicalEval.results, ...missingResults],
      executedRuleCount: historicalEval.executedRuleCount,
      blockedRuleCount: historicalEval.blockedRuleCount + missingResults.length,
      bundleSha256: historicalEval.bundleSha256,
      bundleSnapshotJson: historicalEval.bundleSnapshotJson,
    );

    final currentComparison = engine.evaluateInspection(input: input);

    final rows = _buildComparisonRows(
      referenceDate: inspection.referenceDate,
      originals: originals,
      replayResults: combinedHistorical.results,
    );

    return HistoricalReplayPreview(
      inspection: inspection,
      snapshot: snapshot,
      originalDeclarations: declarations,
      originalValidations: originals,
      savedReplays: replays,
      historicalEvaluation: combinedHistorical,
      currentRuleComparison: currentComparison,
      comparisonRows: rows,
      missingRuleVersions: missingVersions,
    );
  }

  Future<void> saveReplayEvaluation({
    required String inspectionId,
    required String inspectorId,
    required String replayReason,
    required HistoricalReplayPreview preview,
    AppRole? actorRole,
  }) async {
    _requireInspectorRole(actorRole);
    final trimmed = replayReason.trim();
    if (trimmed.length < 5) {
      throw ArgumentError(
        'An explicit replay reason (minimum 5 characters) is required.',
      );
    }

    // Never overwrite original evaluations or snapshot; save with isReevaluation: true.
    // Exclude missing synthetic version IDs so we don't insert fake rules or violate FKs;
    // missingRuleVersions are recorded in AuditLogs below.
    final persistableResults = preview.historicalEvaluation.results
        .where((r) => !preview.missingRuleVersions.contains(r.versionId))
        .toList();
    final persistableEval = LegalRuleBundleEvaluation(
      results: persistableResults,
      executedRuleCount: preview.historicalEvaluation.executedRuleCount,
      blockedRuleCount: preview.historicalEvaluation.blockedRuleCount,
      bundleSha256: preview.historicalEvaluation.bundleSha256,
      bundleSnapshotJson: preview.historicalEvaluation.bundleSnapshotJson,
    );
    await inspectionRepo.saveEngineValidationResults(
      inspectionId: inspectionId,
      evaluation: persistableEval,
      isReevaluation: true,
    );

    await inspectionRepo.saveInspectorReview(
      inspectionId: inspectionId,
      inspectorId: inspectorId,
      decision: 'HISTORICAL_REPLAY',
      previousStatus: preview.inspection.overallStatus,
      newStatus: preview.inspection.overallStatus,
      rationale: trimmed,
    );

    await db
        .into(db.auditLogs)
        .insert(
          AuditLogsCompanion.insert(
            id: '${DateTime.now().microsecondsSinceEpoch}-replay',
            actorId: inspectorId,
            actorRole: 'INSPECTOR',
            entityType: 'INSPECTION',
            entityId: inspectionId,
            action: 'HISTORICAL_REPLAY_SAVED',
            note: Value(trimmed),
            newStateJson: Value(
              jsonEncode({
                'referenceDate': preview.inspection.referenceDate,
                'executedRules': preview.historicalEvaluation.executedRuleCount,
                'missingVersions': preview.missingRuleVersions,
              }),
            ),
            createdAt: DateTime.now().toUtc(),
          ),
        );
  }

  Future<ReportRecord> generateReplayPdf({
    required String inspectionId,
    required String inspectorId,
    required String replayReason,
    List<String> unavailableHistoricalRules = const [],
    AppRole? actorRole,
  }) async {
    _requireInspectorRole(actorRole);
    final trimmed = replayReason.trim();
    if (trimmed.length < 5) {
      throw ArgumentError(
        'An explicit replay reason (minimum 5 characters) is required.',
      );
    }
    return reportRepo.generatePdfReport(
      inspectionId: inspectionId,
      generatedBy: inspectorId,
      generator: pdfGenerator,
      reportStatus: 'REPLAY',
      replayReason: trimmed,
      unavailableHistoricalRules: unavailableHistoricalRules,
    );
  }

  LegalValidationInput _reconstructInput({
    required Inspection inspection,
    required InspectionSnapshot? snapshot,
    required List<ExtractedDeclaration> declarations,
    required List<WeightVerification> weights,
  }) {
    final evidence = <LegalEvidenceReference>[];
    if (declarations.isNotEmpty) {
      for (final d in declarations) {
        evidence.add(
          LegalEvidenceReference(
            declarationId: d.id,
            sourceImageId: d.sourceImageId,
            fieldKey: d.fieldKey,
            extractedValue: d.extractedValue,
            correctedValue: d.correctedValue,
            ocrConfidence: d.ocrConfidence,
            originTier: d.originTier,
            extractionStatus: d.extractionStatus,
            scriptCode: d.scriptCode,
          ),
        );
      }
    } else if (snapshot != null && snapshot.ocrSnapshotJson.isNotEmpty) {
      try {
        final list = jsonDecode(snapshot.ocrSnapshotJson) as List<dynamic>;
        for (final item in list) {
          final m = item as Map<String, dynamic>;
          evidence.add(
            LegalEvidenceReference(
              fieldKey: (m['fieldKey'] ?? '').toString(),
              extractedValue: (m['extracted'] ?? '').toString(),
              correctedValue: m['corrected']?.toString(),
              ocrConfidence: (m['ocrConfidence'] as num?)?.toDouble(),
              originTier: (m['originTier'] ?? 'AI_SUGGESTION').toString(),
              extractionStatus:
                  (m['extractionStatus'] ?? 'MANUAL_REVIEW_REQUIRED')
                      .toString(),
            ),
          );
        }
      } catch (_) {}
    }

    double? qtyVal = weights.isNotEmpty ? weights.first.declaredQtyValue : null;
    String? qtyUnit = weights.isNotEmpty ? weights.first.declaredQtyUnit : null;
    if (qtyVal == null) {
      for (final ev in evidence) {
        if (ev.fieldKey == 'net_qty') {
          final m = RegExp(r'^(\d+(?:\.\d+)?)\s*([a-zA-Z]+)')
              .firstMatch(ev.effectiveValue);
          if (m != null) {
            qtyVal = double.tryParse(m.group(1)!);
            qtyUnit = m.group(2);
          }
        }
      }
    }

    return LegalValidationInput(
      inspectionId: inspection.id,
      referenceDate: inspection.referenceDate,
      productName: inspection.productName,
      productCategory: inspection.category,
      packageType: inspection.packageType,
      saleChannel: inspection.saleChannel,
      declaredNetQtyValue: qtyVal,
      declaredNetQtyUnit: qtyUnit,
      measuredWeightValue: weights.isNotEmpty
          ? weights.first.measuredWeightValue
          : null,
      measuredWeightUnit: weights.isNotEmpty
          ? weights.first.measuredUnit
          : null,
      declarations: evidence,
    );
  }

  ({List<LegalRuleVersionRecord> historicalRules, List<String> missingVersions})
  _resolveHistoricalRules({
    required InspectionSnapshot? snapshot,
    required List<ValidationResult> originalValidations,
  }) {
    final catalogByVersionId = {
      for (final r in VerifiedRuleCatalog.allRules) r.versionId: r,
    };

    final resolved = <LegalRuleVersionRecord>[];
    final missing = <String>[];
    final seenVersionIds = <String>{};

    if (snapshot != null && snapshot.ruleSnapshotJson.isNotEmpty) {
      try {
        final list = jsonDecode(snapshot.ruleSnapshotJson) as List<dynamic>;
        for (final item in list) {
          final m = item as Map<String, dynamic>;
          final vid = m['versionId']?.toString();
          if (vid == null || vid.isEmpty || !seenVersionIds.add(vid)) {
            continue;
          }

          final storedHash = m['sha256Hash']?.toString();
          final catalogMatch = catalogByVersionId[vid];

          // 1. Prefer complete serialized rule definition stored in the snapshot
          final fromSnap = LegalRuleVersionRecord.tryFromSnapshotJson(m);
          if (fromSnap != null) {
            if (catalogMatch != null &&
                storedHash != null &&
                storedHash.isNotEmpty &&
                catalogMatch.sha256Hash != storedHash) {
              missing.add(vid);
            } else {
              resolved.add(fromSnap);
            }
            continue;
          }

          // 2. Legacy partial snapshot: look up exact versionId & verify hash if present
          if (catalogMatch != null) {
            if (storedHash != null &&
                storedHash.isNotEmpty &&
                catalogMatch.sha256Hash != storedHash) {
              missing.add(vid);
            } else {
              resolved.add(catalogMatch);
            }
          } else {
            missing.add(vid);
          }
        }
      } catch (_) {}
    }

    if (seenVersionIds.isEmpty) {
      for (final v in originalValidations) {
        final vid = v.legalRuleVersionId;
        if (!seenVersionIds.add(vid)) continue;
        final catalogMatch = catalogByVersionId[vid];
        if (catalogMatch != null) {
          resolved.add(catalogMatch);
        } else {
          missing.add(vid);
        }
      }
    }

    if (seenVersionIds.isEmpty) {
      // Unfinalized draft with no prior validation snapshot: use catalog without activating pending rules
      return (
        historicalRules: VerifiedRuleCatalog.allRules,
        missingVersions: const <String>[],
      );
    }

    return (historicalRules: resolved, missingVersions: missing);
  }

  List<ReplayComparisonRow> _buildComparisonRows({
    required String referenceDate,
    required List<ValidationResult> originals,
    required List<LegalRuleEvaluationResult> replayResults,
  }) {
    final origByVersion = {for (final o in originals) o.legalRuleVersionId: o};
    return replayResults.map((r) {
      final orig = origByVersion[r.versionId];
      final origStatus = orig?.status ?? 'NOT_RECORDED';
      final origExp = orig?.explanation ?? 'No original stored explanation.';
      final evSummary = r.evidenceReferences
          .map((e) => '${e.fieldKey}: "${e.effectiveValue}" (${e.originTier})')
          .join('; ');
      return ReplayComparisonRow(
        ruleId: r.ruleId,
        ruleCode: r.ruleCode,
        originalVersionId: orig?.legalRuleVersionId ?? r.versionId,
        replayVersionId: r.versionId,
        referenceDate: referenceDate,
        originalEvaluatedAt: orig?.evaluatedAt,
        replayEvaluatedAt: r.evaluatedAtUtc,
        originalStatus: origStatus,
        replayStatus: r.status.code,
        originalExplanation: origExp,
        replayExplanation: r.explanation,
        evidenceSummary: evSummary.isEmpty ? 'N/A' : evSummary,
        statusChanged: orig != null && origStatus != r.status.code,
        explanationChanged: orig != null && origExp != r.explanation,
      );
    }).toList();
  }
}

final historicalReplayServiceProvider = Provider<HistoricalReplayService>((
  ref,
) {
  return HistoricalReplayService(
    db: ref.watch(appDatabaseProvider),
    inspectionRepo: ref.watch(inspectionRepoProvider),
    ocrRepo: ref.watch(ocrRepoProvider),
    reportRepo: ref.watch(reportRepoProvider),
    engine: ref.watch(legalRuleEngineProvider),
    pdfGenerator: ref.watch(inspectionPdfGeneratorProvider),
    activeRole: ref.watch(localAccessProvider).activeRole,
  );
});
