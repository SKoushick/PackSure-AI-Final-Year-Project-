import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'legal_rule_evaluator.dart';
import 'legal_rule_models.dart';
import 'verified_rule_catalog.dart';

class LegalRuleBundleEvaluation {
  const LegalRuleBundleEvaluation({
    required this.results,
    required this.executedRuleCount,
    required this.blockedRuleCount,
    required this.bundleSha256,
    required this.bundleSnapshotJson,
  });

  final List<LegalRuleEvaluationResult> results;
  final int executedRuleCount;
  final int blockedRuleCount;
  final String bundleSha256;
  final String bundleSnapshotJson;
}

class LegalRuleEngineService {
  const LegalRuleEngineService({this.evaluator = const LegalRuleEvaluator()});

  final LegalRuleEvaluator evaluator;

  /// Evaluates [input] against [ruleBundle] (defaulting to VerifiedRuleCatalog.allRules).
  /// Inactive/pending/conflicting/expired/demo rules are deterministically blocked
  /// by LegalRuleExecutionGuard and never produce confirmed violations.
  LegalRuleBundleEvaluation evaluateInspection({
    required LegalValidationInput input,
    List<LegalRuleVersionRecord>? ruleBundle,
  }) {
    final rules = ruleBundle ?? VerifiedRuleCatalog.allRules;
    final results = <LegalRuleEvaluationResult>[];
    var executedCount = 0;
    var blockedCount = 0;

    for (final rv in rules) {
      final res = evaluator.evaluateRule(ruleVersion: rv, input: input);
      results.add(res);
      if (res.executed) {
        executedCount++;
      } else {
        blockedCount++;
      }
    }

    final snapshotList = rules.map((r) => r.toSnapshotJson()).toList();
    final snapshotJson = jsonEncode(snapshotList);
    final bundleHash = sha256.convert(utf8.encode(snapshotJson)).toString();

    return LegalRuleBundleEvaluation(
      results: results,
      executedRuleCount: executedCount,
      blockedRuleCount: blockedCount,
      bundleSha256: bundleHash,
      bundleSnapshotJson: snapshotJson,
    );
  }

  /// Re-evaluates a historical inspection using its frozen [historicalRules],
  /// guaranteeing newer rule catalog updates never alter past inspection results.
  LegalRuleBundleEvaluation evaluateHistoricalSnapshot({
    required LegalValidationInput historicalInput,
    required List<LegalRuleVersionRecord> historicalRules,
  }) {
    return evaluateInspection(
      input: historicalInput,
      ruleBundle: historicalRules,
    );
  }
}

final legalRuleEngineProvider = Provider<LegalRuleEngineService>(
  (ref) => const LegalRuleEngineService(),
);
