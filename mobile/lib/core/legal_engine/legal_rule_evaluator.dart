import 'dart:math' as math;

import 'legal_exemption_evaluator.dart';
import 'legal_rule_execution_guard.dart';
import 'legal_rule_models.dart';
import 'local_validation_helpers.dart';

class LegalRuleEvaluator {
  const LegalRuleEvaluator({
    this.guard = const LegalRuleExecutionGuard(),
    this.exemptionEvaluator = const LegalExemptionEvaluator(),
  });

  final LegalRuleExecutionGuard guard;
  final LegalExemptionEvaluator exemptionEvaluator;

  LegalRuleEvaluationResult evaluateRule({
    required LegalRuleVersionRecord ruleVersion,
    required LegalValidationInput input,
  }) {
    final nowUtc = DateTime.now().toUtc();
    final gate = guard.evaluateGate(ruleVersion: ruleVersion, input: input);

    if (!gate.allowed) {
      return _buildResult(
        ruleVersion: ruleVersion,
        input: input,
        nowUtc: nowUtc,
        status: gate.blockedStatus ?? LegalValidationStatus.unableToVerify,
        reason: gate.blockReason ?? 'Blocked by legal rule execution gate.',
        explanation:
            'Execution gate blocked ${ruleVersion.definition.ruleCode} (${ruleVersion.versionTag}): ${gate.blockReason}',
        evidence: const [],
        inputValues: {
          'referenceDate': input.referenceDate,
          'category': input.productCategory,
          'packageType': input.packageType,
          'saleChannel': input.saleChannel,
        },
        executed: false,
      );
    }

    final ruleId = ruleVersion.definition.ruleId;

    // 1. Package-level exemptions (Rule 3 / Rule 26)
    if (ruleId == 'LM-R26-A' || ruleId == 'LM-R26-BC') {
      final ex = exemptionEvaluator.evaluatePackageExemption(input);
      return _buildResult(
        ruleVersion: ruleVersion,
        input: input,
        nowUtc: nowUtc,
        status: ex.status,
        reason: ex.reason,
        explanation: '${ruleVersion.definition.clauseReference}: ${ex.reason}',
        evidence: input.declarations,
        inputValues: {
          'category': input.productCategory,
          'packageType': input.packageType,
          'declaredNetQtyValue': input.declaredNetQtyValue,
          'declaredNetQtyUnit': input.declaredNetQtyUnit,
          'isDirectB2B': input.isDirectB2BInstitutionalOrIndustrial,
        },
        executed: true,
      );
    }

    // 2. Advisory-only rules: Rule 7 & Rule 8 (physical mm height)
    if (ruleId == 'LM-R7-R8') {
      return _buildResult(
        ruleVersion: ruleVersion,
        input: input,
        nowUtc: nowUtc,
        status: LegalValidationStatus.manualReviewRequired,
        reason: 'Rule 7/8 numeral height (1.0–6.0 mm) and free-space margins cannot be measured from uncalibrated photos.',
        explanation: 'Advisory check: Physical Principal Display Panel (PDP) area and numeral height verification required.',
        evidence: const [],
        inputValues: {'packageType': input.packageType},
        executed: true,
      );
    }

    // 3. Advisory-only rule: Rule 22 & First Schedule Table-I MPE
    if (ruleId == 'LM-R22-SCH1') {
      return _evaluateAdvisoryWeightMpe(ruleVersion, input, nowUtc);
    }

    // 4. Unit Sale Price (Rule 6(11))
    if (ruleId == 'LM-R6-11') {
      final uspEx = exemptionEvaluator.evaluateUnitSalePriceExemption(input);
      return _buildResult(
        ruleVersion: ruleVersion,
        input: input,
        nowUtc: nowUtc,
        status: uspEx.status,
        reason: uspEx.reason,
        explanation: 'Rule 6(11): ${uspEx.reason}',
        evidence: const [],
        inputValues: {
          'packageType': input.packageType,
          'referenceDate': input.referenceDate,
        },
        executed: true,
      );
    }

    // Check if Rule 3 / Rule 26 exempts retail declaration rules
    final pkgEx = exemptionEvaluator.evaluatePackageExemption(input);
    if (pkgEx.isExempt &&
        (ruleId.startsWith('LM-R6-') || ruleId == 'LM-R6-2')) {
      return _buildResult(
        ruleVersion: ruleVersion,
        input: input,
        nowUtc: nowUtc,
        status: LegalValidationStatus.exempt,
        reason: pkgEx.reason,
        explanation:
            '${ruleVersion.definition.clauseReference} exempt: ${pkgEx.reason}',
        evidence: const [],
        inputValues: {'exemption': pkgEx.reason},
        executed: true,
      );
    }

    // 5. Declaration field rules (LM-R6-1A, 1B, 1C, 1D, 1E, 2, 10)
    final fieldKey = ruleVersion.definition.requiredDeclarationField;
    final ev = input.findDeclaration(fieldKey);

    if (ev == null) {
      return _buildResult(
        ruleVersion: ruleVersion,
        input: input,
        nowUtc: nowUtc,
        status: LegalValidationStatus.unableToVerify,
        reason: 'No OCR or manual declaration record supplied for "$fieldKey".',
        explanation: 'Missing OCR/declaration record is NOT treated as a violation; manual review required.',
        evidence: const [],
        inputValues: {'fieldKey': fieldKey, 'present': false},
        executed: true,
      );
    }

    // OCR & script safety checks before any compliance decision
    if (ev.scriptCode == 'TAMIL_UNSUPPORTED' && !ev.isInspectorReviewed) {
      return _buildResult(
        ruleVersion: ruleVersion,
        input: input,
        nowUtc: nowUtc,
        status: LegalValidationStatus.unableToVerify,
        reason: 'Tamil script is unsupported by ML Kit v2; manual transcription required.',
        explanation: 'Unsupported script is never treated as a missing declaration or violation.',
        evidence: [ev],
        inputValues: {'fieldKey': fieldKey, 'scriptCode': ev.scriptCode},
        executed: true,
      );
    }

    if (ev.originTier == 'INSPECTOR_UNREADABLE' ||
        (!ev.isInspectorReviewed &&
            ev.extractionStatus == 'UNABLE_TO_EXTRACT')) {
      return _buildResult(
        ruleVersion: ruleVersion,
        input: input,
        nowUtc: nowUtc,
        status: LegalValidationStatus.unableToVerify,
        reason:
            'OCR failed or marked unreadable for "$fieldKey". Clearer image or manual review needed.',
        explanation: 'OCR uncertainty never produces a legal violation.',
        evidence: [ev],
        inputValues: {
          'fieldKey': fieldKey,
          'extractionStatus': ev.extractionStatus,
          'originTier': ev.originTier,
        },
        executed: true,
      );
    }

    if (!ev.isInspectorReviewed &&
        (ev.ocrConfidence == null ||
            ev.ocrConfidence! < kLowConfidenceThreshold)) {
      return _buildResult(
        ruleVersion: ruleVersion,
        input: input,
        nowUtc: nowUtc,
        status: LegalValidationStatus.manualReviewRequired,
        reason: ev.ocrConfidence == null
            ? 'OCR confidence unavailable; manual inspector verification required.'
            : 'Low OCR confidence (${ev.ocrConfidence!.toStringAsFixed(0)}%); manual verification required.',
        explanation: 'Low or missing OCR confidence requires inspector review rather than automatic compliance/violation.',
        evidence: [ev],
        inputValues: {'fieldKey': fieldKey, 'ocrConfidence': ev.ocrConfidence},
        executed: true,
      );
    }

    final val = ev.effectiveValue;
    final effectiveConf = ev.isInspectorReviewed ? 100.0 : ev.ocrConfidence;

    final DeclarationValidationResult fieldResult;
    switch (ruleId) {
      case 'LM-R6-1A':
        fieldResult = validateManufacturer(val, confidence: effectiveConf);
        break;
      case 'LM-R6-1B':
      case 'LM-R6-10':
        fieldResult = val.isEmpty
            ? const DeclarationValidationResult(
                status: 'POTENTIAL_NON_COMPLIANCE',
                reason: 'Required declaration text is empty.',
              )
            : const DeclarationValidationResult(
                status: 'COMPLIANT',
                reason: 'Non-empty declaration verified.',
              );
        break;
      case 'LM-R6-1C':
        fieldResult = validateNetQuantity(val, confidence: effectiveConf);
        break;
      case 'LM-R6-1D':
        fieldResult =
            RegExp(r'(0[1-9]|1[0-2])[/\-]20\d{2}|[A-Za-z]{3,9}\s+20\d{2}')
                .hasMatch(val)
            ? const DeclarationValidationResult(
                status: 'COMPLIANT',
                reason: 'Month and year of manufacture/packing detected.',
              )
            : const DeclarationValidationResult(
                status: 'POTENTIAL_NON_COMPLIANCE',
                reason: 'Month/year (MM/YYYY or Month Year) of manufacture/packing missing or invalid.',
              );
        break;
      case 'LM-R6-1E':
        fieldResult = validateMrpAndDate(val, confidence: effectiveConf);
        break;
      case 'LM-R6-2':
        fieldResult = validateConsumerCare(val, confidence: effectiveConf);
        break;
      default:
        fieldResult = const DeclarationValidationResult(
          status: 'MANUAL_REVIEW_REQUIRED',
          reason: 'Requires manual inspector review.',
        );
    }

    return _buildResult(
      ruleVersion: ruleVersion,
      input: input,
      nowUtc: nowUtc,
      status: _mapStatus(fieldResult.status),
      reason: fieldResult.reason,
      explanation:
          '${ruleVersion.definition.clauseReference}: ${fieldResult.reason}',
      evidence: [ev],
      inputValues: {
        'fieldKey': fieldKey,
        'effectiveValue': val,
        'ocrConfidence': ev.ocrConfidence,
        'originTier': ev.originTier,
      },
      executed: true,
    );
  }

  LegalRuleEvaluationResult _evaluateAdvisoryWeightMpe(
    LegalRuleVersionRecord ruleVersion,
    LegalValidationInput input,
    DateTime nowUtc,
  ) {
    final declared = input.declaredNetQtyValue;
    final measured = input.measuredWeightValue;
    if (declared == null ||
        measured == null ||
        !declared.isFinite ||
        !measured.isFinite ||
        declared <= 0 ||
        measured <= 0) {
      return _buildResult(
        ruleVersion: ruleVersion,
        input: input,
        nowUtc: nowUtc,
        status: LegalValidationStatus.manualReviewRequired,
        reason: 'Physical weight cannot be inferred from package photographs. Enter calibrated scale measurement for advisory MPE check.',
        explanation: 'Advisory First Schedule check requires physical scale measurement and Fifth Schedule lot sampling.',
        evidence: const [],
        inputValues: {
          'declaredNetQtyValue': declared,
          'measuredWeightValue': measured,
        },
        executed: true,
      );
    }

    final mpeGrams = _firstScheduleMpe(declared);
    final deficiency = math.max(0.0, declared - measured);
    final withinBracket = deficiency <= mpeGrams;

    return _buildResult(
      ruleVersion: ruleVersion,
      input: input,
      nowUtc: nowUtc,
      status: LegalValidationStatus.manualReviewRequired,
      reason:
          'Advisory First Schedule Table-I hint: Declared $declared ${input.declaredNetQtyUnit ?? 'g'}, Measured $measured ${input.measuredWeightUnit ?? 'g'}, Deficiency ${deficiency.toStringAsFixed(2)} g, MPE limit ${mpeGrams.toStringAsFixed(2)} g (${withinBracket ? 'within single-pack bracket' : 'exceeds single-pack bracket — requires Fifth Schedule lot sampling'}).',
      explanation: 'Advisory only: Single-package weight readings never establish an automatic confirmed violation.',
      evidence: const [],
      inputValues: {
        'declaredNetQtyValue': declared,
        'measuredWeightValue': measured,
        'advisoryMpeGrams': mpeGrams,
        'withinSinglePackBracket': withinBracket,
      },
      executed: true,
    );
  }

  double _firstScheduleMpe(double q) {
    if (q <= 50) return q * 0.09;
    if (q <= 100) return 4.5;
    if (q <= 200) return q * 0.045;
    if (q <= 300) return 9.0;
    if (q <= 500) return q * 0.03;
    if (q <= 1000) return 15.0;
    if (q <= 10000) return q * 0.015;
    if (q <= 15000) return 150.0;
    return q * 0.01;
  }

  LegalValidationStatus _mapStatus(String raw) {
    switch (raw) {
      case 'COMPLIANT':
        return LegalValidationStatus.compliant;
      case 'POTENTIAL_NON_COMPLIANCE':
        return LegalValidationStatus.potentialNonCompliance;
      case 'EXEMPT':
        return LegalValidationStatus.exempt;
      case 'UNABLE_TO_VERIFY':
        return LegalValidationStatus.unableToVerify;
      case 'MANUAL_REVIEW_REQUIRED':
        return LegalValidationStatus.manualReviewRequired;
      default:
        return LegalValidationStatus.manualReviewRequired;
    }
  }

  LegalRuleEvaluationResult _buildResult({
    required LegalRuleVersionRecord ruleVersion,
    required LegalValidationInput input,
    required DateTime nowUtc,
    required LegalValidationStatus status,
    required String reason,
    required String explanation,
    required List<LegalEvidenceReference> evidence,
    required Map<String, dynamic> inputValues,
    required bool executed,
  }) {
    return LegalRuleEvaluationResult(
      ruleId: ruleVersion.definition.ruleId,
      ruleCode: ruleVersion.definition.ruleCode,
      clauseReference: ruleVersion.definition.clauseReference,
      versionId: ruleVersion.versionId,
      versionTag: ruleVersion.versionTag,
      sourceReference: ruleVersion.definition.sourceReference,
      verificationStatus: ruleVersion.verificationStatus,
      approvalStatus: ruleVersion.approvalStatus,
      effectiveFrom: ruleVersion.effectiveFrom,
      effectiveTo: ruleVersion.effectiveTo,
      referenceDate: input.referenceDate,
      evaluatedAtUtc: nowUtc,
      inputValuesUsed: inputValues,
      status: status,
      explanation: explanation,
      reason: reason,
      evidenceReferences: evidence,
      executed: executed,
    );
  }
}
