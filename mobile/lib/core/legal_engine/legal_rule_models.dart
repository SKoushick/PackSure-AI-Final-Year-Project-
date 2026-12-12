enum LegalVerificationStatus {
  verifiedOfficial('VERIFIED_OFFICIAL'),
  pendingVerification('PENDING_VERIFICATION'),
  conflictingSources('CONFLICTING_SOURCES'),
  expired('EXPIRED'),
  demoOnly('DEMO_ONLY');

  const LegalVerificationStatus(this.code);
  final String code;

  static LegalVerificationStatus fromCode(String raw) {
    for (final v in LegalVerificationStatus.values) {
      if (v.code == raw) return v;
    }
    return LegalVerificationStatus.pendingVerification;
  }
}

enum LegalApprovalStatus {
  approved('APPROVED'),
  draft('DRAFT'),
  deprecated('DEPRECATED');

  const LegalApprovalStatus(this.code);
  final String code;

  static LegalApprovalStatus fromCode(String raw) {
    for (final v in LegalApprovalStatus.values) {
      if (v.code == raw) return v;
    }
    return LegalApprovalStatus.draft;
  }
}

enum LegalValidationStatus {
  compliant('COMPLIANT'),
  potentialNonCompliance('POTENTIAL_NON_COMPLIANCE'),
  exempt('EXEMPT'),
  unableToVerify('UNABLE_TO_VERIFY'),
  manualReviewRequired('MANUAL_REVIEW_REQUIRED'),
  notApplicable('NOT_APPLICABLE');

  const LegalValidationStatus(this.code);
  final String code;
}

class LegalRuleApplicability {
  const LegalRuleApplicability({
    this.productCategories = const {},
    this.excludedCategories = const {},
    this.packageTypes = const {},
    this.saleChannels = const {},
    this.requiresImported = false,
  });

  final Set<String> productCategories;
  final Set<String> excludedCategories;
  final Set<String> packageTypes;
  final Set<String> saleChannels;
  final bool requiresImported;

  bool matches(LegalValidationInput input) {
    if (saleChannels.isNotEmpty &&
        !saleChannels.contains(input.saleChannel.toUpperCase())) {
      return false;
    }
    if (productCategories.isNotEmpty &&
        !productCategories
            .map((e) => e.toLowerCase())
            .contains(input.productCategory.toLowerCase())) {
      return false;
    }
    if (excludedCategories
        .map((e) => e.toLowerCase())
        .contains(input.productCategory.toLowerCase())) {
      return false;
    }
    if (packageTypes.isNotEmpty &&
        !packageTypes
            .map((e) => e.toLowerCase())
            .contains(input.packageType.toLowerCase())) {
      return false;
    }
    if (requiresImported && !input.isImported) {
      return false;
    }
    return true;
  }

  Map<String, dynamic> toJson() => {
    'productCategories': productCategories.toList(),
    'excludedCategories': excludedCategories.toList(),
    'packageTypes': packageTypes.toList(),
    'saleChannels': saleChannels.toList(),
    'requiresImported': requiresImported,
  };

  factory LegalRuleApplicability.fromJson(Map<String, dynamic> json) {
    Set<String> readSet(String key) {
      final raw = json[key];
      if (raw is List) {
        return raw.map((e) => e.toString()).toSet();
      }
      return const {};
    }

    return LegalRuleApplicability(
      productCategories: readSet('productCategories'),
      excludedCategories: readSet('excludedCategories'),
      packageTypes: readSet('packageTypes'),
      saleChannels: readSet('saleChannels'),
      requiresImported: json['requiresImported'] == true,
    );
  }
}

class LegalRuleDefinition {
  const LegalRuleDefinition({
    required this.ruleId,
    required this.ruleCode,
    required this.actOrRuleName,
    required this.clauseReference,
    required this.requiredDeclarationField,
    required this.sourceId,
    required this.sourceReference,
    this.isAdvisoryOnly = false,
  });

  final String ruleId;
  final String ruleCode;
  final String actOrRuleName;
  final String clauseReference;
  final String requiredDeclarationField;
  final String sourceId;
  final String sourceReference;
  final bool isAdvisoryOnly;
}

class LegalRuleVersionRecord {
  const LegalRuleVersionRecord({
    required this.definition,
    required this.versionId,
    required this.versionTag,
    required this.effectiveFrom,
    this.effectiveTo,
    required this.verificationStatus,
    required this.approvalStatus,
    required this.applicability,
    required this.exemptionsDescription,
    required this.requirementText,
    required this.sha256Hash,
  });

  final LegalRuleDefinition definition;
  final String versionId;
  final String versionTag;

  /// YYYY-MM-DD
  final String effectiveFrom;

  /// YYYY-MM-DD or null if still open-ended
  final String? effectiveTo;
  final LegalVerificationStatus verificationStatus;
  final LegalApprovalStatus approvalStatus;
  final LegalRuleApplicability applicability;
  final String exemptionsDescription;
  final String requirementText;
  final String sha256Hash;

  Map<String, dynamic> toSnapshotJson() => {
    'ruleId': definition.ruleId,
    'ruleCode': definition.ruleCode,
    'actOrRuleName': definition.actOrRuleName,
    'clauseReference': definition.clauseReference,
    'requiredDeclarationField': definition.requiredDeclarationField,
    'sourceId': definition.sourceId,
    'sourceReference': definition.sourceReference,
    'isAdvisoryOnly': definition.isAdvisoryOnly,
    'versionId': versionId,
    'versionTag': versionTag,
    'effectiveFrom': effectiveFrom,
    'effectiveTo': effectiveTo,
    'verificationStatus': verificationStatus.code,
    'approvalStatus': approvalStatus.code,
    'applicability': applicability.toJson(),
    'exemptionsDescription': exemptionsDescription,
    'requirementText': requirementText,
    'sha256Hash': sha256Hash,
  };

  /// Reconstructs a complete historical rule definition from a snapshot JSON
  /// map. Returns null if the snapshot only contains partial legacy metadata
  /// (so callers can either look up the exact catalog version or report
  /// `HISTORICAL_VERSION_UNAVAILABLE`).
  static LegalRuleVersionRecord? tryFromSnapshotJson(
    Map<String, dynamic> json,
  ) {
    final ruleId = json['ruleId']?.toString();
    final ruleCode = json['ruleCode']?.toString();
    final versionId = json['versionId']?.toString();
    final requirementText = json['requirementText']?.toString();
    final sha256Hash = json['sha256Hash']?.toString();
    final appRaw = json['applicability'];
    if (ruleId == null ||
        ruleId.isEmpty ||
        ruleCode == null ||
        ruleCode.isEmpty ||
        versionId == null ||
        versionId.isEmpty ||
        requirementText == null ||
        requirementText.isEmpty ||
        sha256Hash == null ||
        sha256Hash.isEmpty ||
        appRaw is! Map<String, dynamic>) {
      return null;
    }

    return LegalRuleVersionRecord(
      definition: LegalRuleDefinition(
        ruleId: ruleId,
        ruleCode: ruleCode,
        actOrRuleName:
            json['actOrRuleName']?.toString() ??
            'Legal Metrology (Packaged Commodities) Rules, 2011',
        clauseReference: json['clauseReference']?.toString() ?? '',
        requiredDeclarationField:
            json['requiredDeclarationField']?.toString() ?? '',
        sourceId: json['sourceId']?.toString() ?? '',
        sourceReference: json['sourceReference']?.toString() ?? '',
        isAdvisoryOnly: json['isAdvisoryOnly'] == true,
      ),
      versionId: versionId,
      versionTag: json['versionTag']?.toString() ?? versionId,
      effectiveFrom: json['effectiveFrom']?.toString() ?? '',
      effectiveTo: json['effectiveTo']?.toString(),
      verificationStatus: LegalVerificationStatus.fromCode(
        json['verificationStatus']?.toString() ?? '',
      ),
      approvalStatus: LegalApprovalStatus.fromCode(
        json['approvalStatus']?.toString() ?? '',
      ),
      applicability: LegalRuleApplicability.fromJson(appRaw),
      exemptionsDescription: json['exemptionsDescription']?.toString() ?? '',
      requirementText: requirementText,
      sha256Hash: sha256Hash,
    );
  }
}

class LegalEvidenceReference {
  const LegalEvidenceReference({
    this.declarationId,
    this.sourceImageId,
    required this.fieldKey,
    required this.extractedValue,
    this.correctedValue,
    this.ocrConfidence,
    required this.originTier,
    required this.extractionStatus,
    this.scriptCode,
  });

  final String? declarationId;
  final String? sourceImageId;
  final String fieldKey;
  final String extractedValue;
  final String? correctedValue;
  final double? ocrConfidence;
  final String originTier;
  final String extractionStatus;
  final String? scriptCode;

  String get effectiveValue =>
      (correctedValue != null && correctedValue!.trim().isNotEmpty)
      ? correctedValue!.trim()
      : extractedValue.trim();

  bool get isInspectorReviewed =>
      originTier == 'INSPECTOR_CONFIRMED' ||
      originTier == 'USER_CORRECTION' ||
      originTier == 'INSPECTOR_NOT_PRESENT' ||
      originTier == 'INSPECTOR_UNREADABLE';
}

class LegalValidationInput {
  const LegalValidationInput({
    required this.inspectionId,
    required this.referenceDate,
    required this.productName,
    required this.productCategory,
    required this.packageType,
    required this.saleChannel,
    this.isImported = false,
    this.isDirectB2BInstitutionalOrIndustrial = false,
    this.declaredNetQtyValue,
    this.declaredNetQtyUnit,
    this.measuredWeightValue,
    this.measuredWeightUnit,
    this.declarations = const [],
  });

  final String inspectionId;

  /// YYYY-MM-DD
  final String referenceDate;
  final String productName;
  final String productCategory;
  final String packageType;

  /// RETAIL | ONLINE
  final String saleChannel;
  final bool isImported;
  final bool isDirectB2BInstitutionalOrIndustrial;
  final double? declaredNetQtyValue;
  final String? declaredNetQtyUnit;
  final double? measuredWeightValue;
  final String? measuredWeightUnit;
  final List<LegalEvidenceReference> declarations;

  LegalEvidenceReference? findDeclaration(String fieldKey) {
    for (final d in declarations) {
      if (d.fieldKey == fieldKey) return d;
    }
    return null;
  }
}

class LegalRuleEvaluationResult {
  const LegalRuleEvaluationResult({
    required this.ruleId,
    required this.ruleCode,
    required this.clauseReference,
    required this.versionId,
    required this.versionTag,
    required this.sourceReference,
    required this.verificationStatus,
    required this.approvalStatus,
    required this.effectiveFrom,
    required this.effectiveTo,
    required this.referenceDate,
    required this.evaluatedAtUtc,
    required this.inputValuesUsed,
    required this.status,
    required this.explanation,
    required this.reason,
    required this.evidenceReferences,
    required this.executed,
  });

  final String ruleId;
  final String ruleCode;
  final String clauseReference;
  final String versionId;
  final String versionTag;
  final String sourceReference;
  final LegalVerificationStatus verificationStatus;
  final LegalApprovalStatus approvalStatus;
  final String effectiveFrom;
  final String? effectiveTo;
  final String referenceDate;
  final DateTime evaluatedAtUtc;
  final Map<String, dynamic> inputValuesUsed;
  final LegalValidationStatus status;
  final String explanation;
  final String reason;
  final List<LegalEvidenceReference> evidenceReferences;
  final bool executed;
}
