import 'legal_rule_models.dart';

class ExemptionCheckResult {
  const ExemptionCheckResult({
    required this.isExempt,
    required this.status,
    required this.reason,
  });

  final bool isExempt;
  final LegalValidationStatus status;
  final String reason;
}

/// Evaluates verified statutory exemptions under Rule 3, Rule 6(11), and Rule 26(a)-(c).
/// Never activates pending amendments (e.g., G.S.R. 881(E) pan masala proviso).
class LegalExemptionEvaluator {
  const LegalExemptionEvaluator();

  ExemptionCheckResult evaluatePackageExemption(LegalValidationInput input) {
    final categoryLower = input.productCategory.toLowerCase();
    final productLower = input.productName.toLowerCase();
    final pkgLower = input.packageType.toLowerCase();

    // Rule 3(b): Direct B2B industrial / institutional consumer
    if (input.isDirectB2BInstitutionalOrIndustrial) {
      return const ExemptionCheckResult(
        isExempt: true,
        status: LegalValidationStatus.exempt,
        reason: 'Rule 3(b): Exempt as packaged commodity meant for direct B2B industrial or institutional consumer.',
      );
    }

    // Rule 26(b): Fast food items packed by restaurant or hotel
    if (categoryLower.contains('restaurant') ||
        categoryLower.contains('fast food') ||
        pkgLower.contains('restaurant')) {
      return const ExemptionCheckResult(
        isExempt: true,
        status: LegalValidationStatus.exempt,
        reason:
            'Rule 26(b): Exempt as fast food packed by a restaurant or hotel.',
      );
    }

    // Rule 26(c): DPCO drug formulations (excluding medical devices declared as drugs)
    if (categoryLower.contains('dpco') &&
        !categoryLower.contains('medical device')) {
      return const ExemptionCheckResult(
        isExempt: true,
        status: LegalValidationStatus.exempt,
        reason: 'Rule 26(c): Exempt as DPCO scheduled/non-scheduled formulation (non-medical device).',
      );
    }

    final qtyVal = input.declaredNetQtyValue;
    final qtyUnit = input.declaredNetQtyUnit?.trim();
    if (qtyVal != null && qtyVal.isFinite && qtyVal > 0 && qtyUnit != null) {
      final normalizedGramsOrMl = _toGramsOrMl(qtyVal, qtyUnit);

      // Rule 3(a): > 25 kg or > 25 L
      if (normalizedGramsOrMl != null && normalizedGramsOrMl > 25000.0) {
        return ExemptionCheckResult(
          isExempt: true,
          status: LegalValidationStatus.exempt,
          reason:
              'Rule 3(a): Declared quantity ($qtyVal $qtyUnit) exceeds 25 kg / 25 L retail threshold (subject to cement/fertilizer exceptions).',
        );
      }

      // Rule 26(a): <= 10 g or <= 10 ml (excluding tobacco; pan masala G.S.R. 881(E) guarded)
      if (normalizedGramsOrMl != null && normalizedGramsOrMl <= 10.0) {
        if (categoryLower.contains('tobacco') ||
            productLower.contains('tobacco')) {
          return const ExemptionCheckResult(
            isExempt: false,
            status: LegalValidationStatus.compliant,
            reason: 'Rule 26(a) proviso: Tobacco and tobacco products are excluded from the <= 10g/10ml exemption.',
          );
        }

        if (categoryLower.contains('pan masala') ||
            productLower.contains('pan masala')) {
          // Special Restriction: G.S.R. 881(E) remains PENDING_VERIFICATION.
          // Do not activate the reported pan masala amendment; require manual review.
          return const ExemptionCheckResult(
            isExempt: false,
            status: LegalValidationStatus.manualReviewRequired,
            reason: 'Rule 26(a) Pan Masala Guard: G.S.R. 881(E) (reported effective 2026-02-01) is PENDING_VERIFICATION. Manual legal review required.',
          );
        }

        return ExemptionCheckResult(
          isExempt: true,
          status: LegalValidationStatus.exempt,
          reason:
              'Rule 26(a): Net quantity ($qtyVal $qtyUnit) is <= 10g/10ml and commodity is not tobacco.',
        );
      }
    }

    return const ExemptionCheckResult(
      isExempt: false,
      status: LegalValidationStatus.compliant,
      reason: 'No package-level Rule 3 or Rule 26 exemption triggered.',
    );
  }

  ExemptionCheckResult evaluateUnitSalePriceExemption(
    LegalValidationInput input,
  ) {
    final pkgLower = input.packageType.toLowerCase();
    final refDate = DateTime.tryParse(input.referenceDate);
    final multiPackEff = DateTime(2024, 1, 1); // G.S.R. 722(E)

    if ((pkgLower.contains('combination') ||
            pkgLower.contains('group') ||
            pkgLower.contains('multi-piece') ||
            pkgLower.contains('multipack')) &&
        refDate != null &&
        !refDate.isBefore(multiPackEff)) {
      return const ExemptionCheckResult(
        isExempt: true,
        status: LegalValidationStatus.exempt,
        reason: 'Rule 6(11) / G.S.R. 722(E) (eff. 2024-01-01): Unit Sale Price is not mandatory for combination, group, or multi-piece packages.',
      );
    }

    return const ExemptionCheckResult(
      isExempt: false,
      status: LegalValidationStatus.manualReviewRequired,
      reason: 'Rule 6(11): Unit Sale Price applies unless MRP equals USP (1 kg / 1 L / 1 m / 1 unit).',
    );
  }

  double? _toGramsOrMl(double value, String unit) {
    switch (unit.toLowerCase()) {
      case 'g':
      case 'gm':
      case 'gms':
      case 'ml':
        return value;
      case 'kg':
      case 'l':
      case 'ltr':
        return value * 1000.0;
      default:
        return null;
    }
  }
}
