// LEGACY Phase 4B local validation helpers.
// Kept solely for backward-compatible Phase 4C unit tests.
// Production Inspector and Seller workflows MUST use LegalRuleEngineService.

@Deprecated('Use LegalRuleEngineService instead of legacy Phase 4B helpers')
class DeclarationValidationResult {
  const DeclarationValidationResult({
    required this.status,
    required this.reason,
  });

  final String status; // COMPLIANT | POTENTIAL_NON_COMPLIANCE | UNABLE_TO_VERIFY | MANUAL_REVIEW_REQUIRED | EXEMPT
  final String reason;
}

const double kLowConfidenceThreshold = 75.0;
const Set<String> _placeholders = {
  'n/a',
  'na',
  'none',
  'nil',
  'unknown',
  'test',
  '-',
  '--',
};

DeclarationValidationResult validateNetQuantity(
  String rawValue, {
  double? confidence,
}) {
  if (confidence != null && confidence < kLowConfidenceThreshold) {
    return DeclarationValidationResult(
      status: 'UNABLE_TO_VERIFY',
      reason:
          'Low OCR confidence (${confidence.toStringAsFixed(0)}%). Cannot confirm compliance or violation without clearer image or review.',
    );
  }

  final trimmed = rawValue.trim();
  if (trimmed.isEmpty || _placeholders.contains(trimmed.toLowerCase())) {
    return const DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Net quantity declaration is missing or empty.',
    );
  }

  final primary = trimmed.split('(').first.trim();
  final match = RegExp(r'^(-?\d+(?:\.\d+)?)\s*([a-zA-Z]+)$')
      .firstMatch(primary);
  if (match == null) {
    return DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason:
          'Malformed net quantity "$trimmed". Expected positive number + standard SI unit (g, kg, ml, L).',
    );
  }

  final numeric = double.tryParse(match.group(1)!);
  final unit = match.group(2)!;
  if (numeric == null || !numeric.isFinite || numeric <= 0) {
    return DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Invalid net quantity ($numeric). Must be greater than zero.',
    );
  }

  const standardUnits = {'g', 'kg', 'ml', 'l', 'L'};
  if (!standardUnits.contains(unit)) {
    return DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason:
          'Non-standard unit "$unit" detected. Use standard SI symbol (g, kg, ml, L).',
    );
  }

  return DeclarationValidationResult(
    status: 'COMPLIANT',
    reason:
        'Valid positive quantity ($numeric $unit) in standard SI unit (Demo Check).',
  );
}

DeclarationValidationResult validateManufacturer(
  String rawValue, {
  double? confidence,
}) {
  if (confidence != null && confidence < kLowConfidenceThreshold) {
    return DeclarationValidationResult(
      status: 'UNABLE_TO_VERIFY',
      reason:
          'Low OCR confidence (${confidence.toStringAsFixed(0)}%). Manufacturer details require visual verification.',
    );
  }

  final trimmed = rawValue.trim();
  if (trimmed.isEmpty || _placeholders.contains(trimmed.toLowerCase())) {
    return const DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Manufacturer / packer / importer name and address is missing.',
    );
  }

  if (trimmed.length < 10 || !RegExp(r'[a-zA-Z]{3,}').hasMatch(trimmed)) {
    return const DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Manufacturer declaration appears incomplete; full legal name and postal address required.',
    );
  }

  return const DeclarationValidationResult(
    status: 'COMPLIANT',
    reason: 'Name and address of manufacturer/packer detected (Demo Check).',
  );
}

DeclarationValidationResult validateConsumerCare(
  String rawValue, {
  double? confidence,
}) {
  if (confidence != null && confidence < kLowConfidenceThreshold) {
    return DeclarationValidationResult(
      status: 'UNABLE_TO_VERIFY',
      reason:
          'Low OCR confidence (${confidence.toStringAsFixed(0)}%). Consumer care details cannot be verified reliably.',
    );
  }

  final trimmed = rawValue.trim();
  if (trimmed.isEmpty || _placeholders.contains(trimmed.toLowerCase())) {
    return const DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Consumer care contact details are missing.',
    );
  }

  final hasPhone = RegExp(r'\d{7,}')
      .hasMatch(trimmed.replaceAll(RegExp(r'[-\s]'), ''));
  final hasEmail = trimmed.contains('@');
  if (!hasPhone && !hasEmail) {
    return const DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Consumer care lacks a valid telephone number or email address.',
    );
  }

  return const DeclarationValidationResult(
    status: 'COMPLIANT',
    reason: 'Consumer care contact details detected (Demo Check).',
  );
}

DeclarationValidationResult validateMrpAndDate(
  String rawValue, {
  double? confidence,
}) {
  if (confidence != null && confidence < kLowConfidenceThreshold) {
    return DeclarationValidationResult(
      status: 'UNABLE_TO_VERIFY',
      reason:
          'Low OCR confidence (${confidence.toStringAsFixed(0)}%). MRP and packing date require visual verification.',
    );
  }

  final trimmed = rawValue.trim();
  if (trimmed.isEmpty || _placeholders.contains(trimmed.toLowerCase())) {
    return const DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'MRP and packing date declaration is missing.',
    );
  }

  final priceMatch =
      RegExp(
        r'(?:₹|rs\.?|inr)\s*(-?\d+(?:\.\d+)?)',
        caseSensitive: false,
      ).firstMatch(trimmed) ??
      RegExp(r'^(-?\d+(?:\.\d+)?)$').firstMatch(trimmed);

  if (priceMatch == null) {
    return const DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Valid MRP amount (₹) not found in declaration.',
    );
  }

  final price = double.tryParse(priceMatch.group(1)!);
  if (price == null || !price.isFinite || price <= 0) {
    return DeclarationValidationResult(
      status: 'POTENTIAL_NON_COMPLIANCE',
      reason: 'Invalid MRP value (₹$price). Must be greater than zero.',
    );
  }

  final hasDate =
      RegExp(r'\b(0?[1-9]|1[0-2])\/\d{4}\b').hasMatch(trimmed) ||
      RegExp(r'\bpkd\b', caseSensitive: false).hasMatch(trimmed);
  if (!hasDate) {
    return const DeclarationValidationResult(
      status: 'MANUAL_REVIEW_REQUIRED',
      reason: 'Positive MRP detected, but month/year of packing (MM/YYYY) was not found.',
    );
  }

  return const DeclarationValidationResult(
    status: 'COMPLIANT',
    reason: 'Valid MRP and month/year of packing detected (Demo Check).',
  );
}

DeclarationValidationResult evaluateDeclarationField(
  String fieldKey,
  String value, {
  double? confidence,
  String? extractionStatus,
  String? originTier,
}) {
  if (originTier == 'INSPECTOR_UNREADABLE') {
    return const DeclarationValidationResult(
      status: 'UNABLE_TO_VERIFY',
      reason: 'Inspector marked declaration unreadable. Cannot verify compliance or violation without a clearer image.',
    );
  }
  if ((originTier == null || originTier == 'AI_SUGGESTION') &&
      (extractionStatus == 'UNABLE_TO_EXTRACT' ||
          extractionStatus == 'UNSUPPORTED_SCRIPT')) {
    return DeclarationValidationResult(
      status: 'UNABLE_TO_VERIFY',
      reason: extractionStatus == 'UNSUPPORTED_SCRIPT'
          ? 'Automatic OCR does not support this script (e.g., Tamil). Manual transcription required.'
          : 'OCR could not extract this field. Manual review required; OCR failure is not a violation.',
    );
  }

  switch (fieldKey) {
    case 'net_qty':
      return validateNetQuantity(value, confidence: confidence);
    case 'manufacturer':
      return validateManufacturer(value, confidence: confidence);
    case 'consumer_care':
      return validateConsumerCare(value, confidence: confidence);
    case 'mrp':
      return validateMrpAndDate(value, confidence: confidence);
    default:
      if (value.trim().isEmpty) {
        return const DeclarationValidationResult(
          status: 'MANUAL_REVIEW_REQUIRED',
          reason: 'No declaration value recorded; requires manual inspector review.',
        );
      }
      return const DeclarationValidationResult(
        status: 'MANUAL_REVIEW_REQUIRED',
        reason: 'Field extracted; requires manual inspector verification.',
      );
  }
}

DeclarationValidationResult evaluateRule26Exemption({
  required double qtyValue,
  required String qtyUnit,
  required String category,
}) {
  if (!qtyValue.isFinite || qtyValue <= 0) {
    return const DeclarationValidationResult(
      status: 'UNABLE_TO_VERIFY',
      reason: 'Declared quantity is invalid or missing; cannot evaluate Rule 26(a).',
    );
  }
  final normalized = (qtyUnit == 'kg' || qtyUnit == 'L' || qtyUnit == 'l')
      ? qtyValue * 1000
      : qtyValue;

  if (normalized > 10) {
    return DeclarationValidationResult(
      status: 'COMPLIANT',
      reason:
          'Rule 26(a) threshold is <= 10g/10ml. Declared quantity ($qtyValue $qtyUnit) exceeds threshold (Not Exempt).',
    );
  }

  const demoCategories = {'Spices', 'Snacks', 'Others'};
  if (demoCategories.contains(category)) {
    return DeclarationValidationResult(
      status: 'EXEMPT',
      reason:
          'DEMO Rule 26(a): Declared quantity ($qtyValue $qtyUnit) <= 10g/10ml for $category (excludes tobacco & pan masala).',
    );
  }

  return DeclarationValidationResult(
    status: 'UNABLE_TO_VERIFY',
    reason:
        'Quantity ($qtyValue $qtyUnit) <= 10g/10ml, but "$category" Rule 26 applicability is unverified in demo bundle.',
  );
}
