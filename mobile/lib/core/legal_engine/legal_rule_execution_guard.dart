import 'legal_rule_models.dart';

class RuleGuardDecision {
  const RuleGuardDecision({
    required this.allowed,
    this.blockedStatus,
    this.blockReason,
  });

  final bool allowed;
  final LegalValidationStatus? blockedStatus;
  final String? blockReason;
}

/// Enforces the mandatory safety gate before any legal rule can execute:
/// 1. verificationStatus == VERIFIED_OFFICIAL
/// 2. approvalStatus == APPROVED
/// 3. inspection referenceDate within [effectiveFrom, effectiveTo]
/// 4. product/package/channel applicability conditions satisfied
class LegalRuleExecutionGuard {
  const LegalRuleExecutionGuard();

  RuleGuardDecision evaluateGate({
    required LegalRuleVersionRecord ruleVersion,
    required LegalValidationInput input,
  }) {
    if (ruleVersion.verificationStatus !=
        LegalVerificationStatus.verifiedOfficial) {
      return RuleGuardDecision(
        allowed: false,
        blockedStatus: LegalValidationStatus.unableToVerify,
        blockReason:
            'Rule ${ruleVersion.definition.ruleCode} (${ruleVersion.versionTag}) is inactive: verificationStatus=${ruleVersion.verificationStatus.code}.',
      );
    }

    if (ruleVersion.approvalStatus != LegalApprovalStatus.approved) {
      return RuleGuardDecision(
        allowed: false,
        blockedStatus: LegalValidationStatus.unableToVerify,
        blockReason:
            'Rule ${ruleVersion.definition.ruleCode} (${ruleVersion.versionTag}) is inactive: approvalStatus=${ruleVersion.approvalStatus.code}.',
      );
    }

    final refDate = DateTime.tryParse(input.referenceDate);
    final effFrom = DateTime.tryParse(ruleVersion.effectiveFrom);
    final effTo = ruleVersion.effectiveTo != null
        ? DateTime.tryParse(ruleVersion.effectiveTo!)
        : null;

    if (refDate == null || effFrom == null) {
      return RuleGuardDecision(
        allowed: false,
        blockedStatus: LegalValidationStatus.unableToVerify,
        blockReason:
            'Invalid referenceDate (${input.referenceDate}) or effectiveFrom (${ruleVersion.effectiveFrom}).',
      );
    }

    if (refDate.isBefore(effFrom)) {
      return RuleGuardDecision(
        allowed: false,
        blockedStatus: LegalValidationStatus.notApplicable,
        blockReason:
            'Rule ${ruleVersion.definition.ruleCode} effective from ${ruleVersion.effectiveFrom}, which is after inspection date ${input.referenceDate}.',
      );
    }

    if (effTo != null && refDate.isAfter(effTo)) {
      return RuleGuardDecision(
        allowed: false,
        blockedStatus: LegalValidationStatus.notApplicable,
        blockReason:
            'Rule ${ruleVersion.definition.ruleCode} expired on ${ruleVersion.effectiveTo} (inspection date ${input.referenceDate}).',
      );
    }

    if (!ruleVersion.applicability.matches(input)) {
      return RuleGuardDecision(
        allowed: false,
        blockedStatus: LegalValidationStatus.notApplicable,
        blockReason:
            'Rule ${ruleVersion.definition.ruleCode} does not apply to category="${input.productCategory}", package="${input.packageType}", channel="${input.saleChannel}".',
      );
    }

    return const RuleGuardDecision(allowed: true);
  }
}
