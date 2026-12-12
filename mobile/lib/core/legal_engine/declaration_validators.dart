// Pure deterministic field-format validators used by LegalRuleEvaluator.
// Separated from legacy Phase 4B `local_validation_helpers.dart`.

class FieldValidationOutcome {
  const FieldValidationOutcome({required this.status, required this.reason});

  final String status; // COMPLIANT | POTENTIAL_NON_COMPLIANCE | UNABLE_TO_VERIFY | MANUAL_REVIEW_REQUIRED
  final String reason;
}

const double kOcrConfidenceThreshold = 75.0;
const Set<String> _placeholderTokens = {
  'n/a',
  'na',
  'none',
  'nil',
  'unknown',
  'test',
  '-',
  '--',
};

FieldValidationOutcome checkNetQuantityField(
  String rawValue, {
  double? confidence,
}) {
  if (confidence != null && confidence < kOcrConfidenceThreshold) {
    return FieldValidationOutcome(
      status: 'UNABLE_TO_VERIFY',
      reason:
          'Low OCR confidence (${confidence.toStringAsFixed(0)}%). Cannot confirm compliance or violation without clearer image or review.',
    );
  }

  final trimmed = rawValue.trim();
  if (trimmed.isEmpty || _placeholderTokens.contains(trimmed.toLowerCase())) {
    return const FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Net quantity declaration is missing or empty.',
    );
  }

  final primary = trimmed.split('(').first.trim();
  final match = RegExp(r'^(-?\d+(?:\.\d+)?)\s*([a-zA-Z]+)$')
      .firstMatch(primary);
  if (match == null) {
    return FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason:
          'Malformed net quantity "$trimmed". Expected positive number + standard SI unit (g, kg, ml, L).',
    );
  }

  final numeric = double.tryParse(match.group(1)!);
  final unit = match.group(2)!;
  if (numeric == null || !numeric.isFinite || numeric <= 0) {
    return FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Invalid net quantity ($numeric). Must be greater than zero.',
    );
  }

  const standardUnits = {'g', 'kg', 'ml', 'l', 'L'};
  if (!standardUnits.contains(unit)) {
    return FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason:
          'Non-standard unit "$unit" detected. Use standard SI symbol (g, kg, ml, L).',
    );
  }

  return FieldValidationOutcome(
    status: 'COMPLIANT',
    reason: 'Valid positive quantity ($numeric $unit) in standard SI unit.',
  );
}

FieldValidationOutcome checkManufacturerField(
  String rawValue, {
  double? confidence,
}) {
  if (confidence != null && confidence < kOcrConfidenceThreshold) {
    return FieldValidationOutcome(
      status: 'UNABLE_TO_VERIFY',
      reason:
          'Low OCR confidence (${confidence.toStringAsFixed(0)}%). Manufacturer details require visual verification.',
    );
  }

  final trimmed = rawValue.trim();
  if (trimmed.isEmpty || _placeholderTokens.contains(trimmed.toLowerCase())) {
    return const FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Manufacturer / packer / importer name and address is missing.',
    );
  }

  if (trimmed.length < 8) {
    return const FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Manufacturer / packer details are too brief to include a complete address.',
    );
  }

  final hasAddressCue =
      trimmed.contains(',') || RegExp(r'\b\d{6}\b').hasMatch(trimmed);
  if (!hasAddressCue) {
    return const FieldValidationOutcome(
      status: 'MANUAL_REVIEW_REQUIRED',
      reason: 'Manufacturer name detected, but complete postal address / PIN code requires manual review.',
    );
  }

  return const FieldValidationOutcome(
    status: 'COMPLIANT',
    reason: 'Manufacturer / packer name and address format detected.',
  );
}

FieldValidationOutcome checkConsumerCareField(
  String rawValue, {
  double? confidence,
}) {
  if (confidence != null && confidence < kOcrConfidenceThreshold) {
    return FieldValidationOutcome(
      status: 'UNABLE_TO_VERIFY',
      reason:
          'Low OCR confidence (${confidence.toStringAsFixed(0)}%). Consumer care contact requires visual review.',
    );
  }

  final trimmed = rawValue.trim();
  if (trimmed.isEmpty || _placeholderTokens.contains(trimmed.toLowerCase())) {
    return const FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Consumer care telephone or email declaration is missing.',
    );
  }

  final hasPhone = RegExp(r'(?:\+?\d[\d\s\-]{7,}\d)').hasMatch(trimmed);
  final hasEmail = RegExp(r'[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}')
      .hasMatch(trimmed);
  if (!hasPhone && !hasEmail) {
    return const FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'No valid telephone number or email address detected for consumer care.',
    );
  }

  return const FieldValidationOutcome(
    status: 'COMPLIANT',
    reason: 'Consumer care contact channel detected.',
  );
}

FieldValidationOutcome checkMrpAndDateField(
  String rawValue, {
  double? confidence,
}) {
  if (confidence != null && confidence < kOcrConfidenceThreshold) {
    return FieldValidationOutcome(
      status: 'UNABLE_TO_VERIFY',
      reason:
          'Low OCR confidence (${confidence.toStringAsFixed(0)}%). MRP and packing date require visual review.',
    );
  }

  final trimmed = rawValue.trim();
  if (trimmed.isEmpty || _placeholderTokens.contains(trimmed.toLowerCase())) {
    return const FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'MRP declaration is missing.',
    );
  }

  final priceMatch = RegExp(
    r'(?:₹|Rs\.?|INR|MRP)?\s*(-?\d+(?:\.\d{1,2})?)',
    caseSensitive: false,
  ).firstMatch(trimmed);
  if (priceMatch == null) {
    return const FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'MRP numeric value not found.',
    );
  }

  final price = double.tryParse(priceMatch.group(1)!);
  if (price == null || !price.isFinite || price <= 0) {
    return FieldValidationOutcome(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Invalid MRP ($price). Must be greater than zero.',
    );
  }

  final hasDate = RegExp(r'(0[1-9]|1[0-2])[/\-]20\d{2}').hasMatch(trimmed);
  if (!hasDate) {
    return const FieldValidationOutcome(
      status: 'MANUAL_REVIEW_REQUIRED',
      reason: 'Positive MRP detected, but month/year of packing (MM/YYYY) was not found.',
    );
  }

  return const FieldValidationOutcome(
    status: 'COMPLIANT',
    reason: 'Valid MRP and month/year of packing detected.',
  );
}
