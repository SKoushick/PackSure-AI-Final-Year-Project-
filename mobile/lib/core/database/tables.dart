import 'package:drift/drift.dart';

// 1. Users
class Users extends Table {
  TextColumn get id => text()();
  TextColumn get email => text().nullable().unique()();
  TextColumn get phone => text().nullable().unique()();
  TextColumn get fullName => text()();
  TextColumn get pinHash => text().nullable()();
  TextColumn get preferredLanguage =>
      text().withDefault(const Constant('en'))();
  BoolColumn get isDemoUser => boolean().withDefault(const Constant(true))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get designation => text().nullable()();
  TextColumn get department => text().nullable()();
  TextColumn get officeName => text().nullable()();
  TextColumn get jurisdiction => text().nullable()();
  TextColumn get district => text().nullable()();
  TextColumn get stateName => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 2. Local Roles
class LocalRoles extends Table {
  TextColumn get id => text()();
  TextColumn get userId =>
      text().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get roleCode => text()(); // INSPECTOR | CUSTOMER | SELLER
  TextColumn get accessMode =>
      text().withDefault(const Constant('LOCAL_DEMO'))();
  TextColumn get inspectorBadgeId => text().nullable()();
  DateTimeColumn get assignedAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {userId, roleCode},
  ];

  @override
  Set<Column> get primaryKey => {id};
}

// 3. Manufacturers
class Manufacturers extends Table {
  TextColumn get id => text()();
  TextColumn get legalName => text()();
  TextColumn get addressText => text()();
  TextColumn get pinCode => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 4. Products
class Products extends Table {
  TextColumn get id => text()();
  TextColumn get manufacturerId => text().nullable().references(
    Manufacturers,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get gtinBarcode => text().nullable().unique()();
  TextColumn get productName => text()();
  TextColumn get brandName => text()();
  TextColumn get category => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 5. Packages
class Packages extends Table {
  TextColumn get id => text()();
  TextColumn get productId =>
      text().references(Products, #id, onDelete: KeyAction.cascade)();
  TextColumn get packageType => text()();
  RealColumn get declaredQtyValue => real()();
  TextColumn get declaredQtyUnit => text()();
  RealColumn get declaredMrp => real().nullable()();
  TextColumn get saleChannel => text().withDefault(const Constant('RETAIL'))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 6. Legal Rule Sources
class LegalRuleSources extends Table {
  TextColumn get id => text()();
  TextColumn get sourceTitle => text()();
  TextColumn get authority => text()();
  TextColumn get gazetteNotificationNo => text().nullable()();
  TextColumn get officialUrl => text()();
  TextColumn get publishedDate => text().nullable()();
  DateTimeColumn get retrievedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 7. Legal Rules
class LegalRules extends Table {
  TextColumn get id => text()();
  TextColumn get ruleCode => text().unique()();
  TextColumn get actOrRuleName => text()();
  TextColumn get clauseReference => text()();
  TextColumn get requiredDeclarationField => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 8. Legal Rule Versions
class LegalRuleVersions extends Table {
  TextColumn get id => text()();
  TextColumn get legalRuleId =>
      text().references(LegalRules, #id, onDelete: KeyAction.cascade)();
  TextColumn get sourceId => text().nullable().references(
    LegalRuleSources,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get versionTag => text()();
  TextColumn get requirementText => text()();
  TextColumn get applicabilityConditionsJson =>
      text().withDefault(const Constant('{}'))();
  TextColumn get exemptionsJson => text().withDefault(const Constant('{}'))();
  TextColumn get effectiveFrom => text()(); // YYYY-MM-DD
  TextColumn get effectiveTo => text().nullable()();
  TextColumn get verificationStatus =>
      text()(); // VERIFIED_OFFICIAL | PENDING_VERIFICATION | DEMO_ONLY
  TextColumn get approvalStatus =>
      text().withDefault(const Constant('DRAFT'))();
  TextColumn get sha256Hash => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {legalRuleId, versionTag},
  ];

  @override
  Set<Column> get primaryKey => {id};
}

// 9. Complaints
class Complaints extends Table {
  TextColumn get id => text()();
  TextColumn get complaintCode => text().unique()();
  @ReferenceName('customerComplaints')
  TextColumn get customerId =>
      text().references(Users, #id, onDelete: KeyAction.restrict)();
  @ReferenceName('assignedComplaints')
  TextColumn get assignedInspectorId =>
      text().nullable().references(Users, #id, onDelete: KeyAction.setNull)();
  TextColumn get productId => text().nullable().references(
    Products,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get productName => text()();
  TextColumn get category => text()();
  TextColumn get storeLocation => text()();
  RealColumn get geoLat => real().nullable()();
  RealColumn get geoLng => real().nullable()();
  TextColumn get reason => text()();
  TextColumn get description => text()();
  TextColumn get priority => text().withDefault(const Constant('Medium'))();
  TextColumn get currentStatus =>
      text().withDefault(const Constant('Submitted'))();
  TextColumn get evidenceImageRelPath => text().nullable()();
  TextColumn get syncState =>
      text().withDefault(const Constant('LOCAL_ONLY'))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 10. Complaint Status History
class ComplaintStatusHistory extends Table {
  TextColumn get id => text()();
  TextColumn get complaintId =>
      text().references(Complaints, #id, onDelete: KeyAction.cascade)();
  TextColumn get previousStatus => text().nullable()();
  TextColumn get newStatus => text()();
  TextColumn get changedBy =>
      text().references(Users, #id, onDelete: KeyAction.restrict)();
  TextColumn get note => text().nullable()();
  DateTimeColumn get changedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 11. Inspections
class Inspections extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionCode => text().unique()();
  TextColumn get inspectorId =>
      text().references(Users, #id, onDelete: KeyAction.restrict)();
  TextColumn get packageId => text().nullable().references(
    Packages,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get sourceComplaintId => text().nullable().references(
    Complaints,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get offlineClientUuid => text().unique()();
  TextColumn get productName => text()();
  TextColumn get category => text()();
  TextColumn get packageType => text()();
  TextColumn get saleChannel => text().withDefault(const Constant('RETAIL'))();
  TextColumn get referenceDate => text()();
  TextColumn get overallStatus => text().withDefault(const Constant('DRAFT'))();
  TextColumn get establishmentName => text().nullable()();
  TextColumn get establishmentAddress => text().nullable()();
  TextColumn get district => text().nullable()();
  TextColumn get jurisdiction => text().nullable()();
  TextColumn get sellerOrManufacturer => text().nullable()();
  TextColumn get brandName => text().nullable()();
  TextColumn get barcode => text().nullable()();
  TextColumn get batchNumber => text().nullable()();
  TextColumn get inspectionLocation => text().nullable()();
  TextColumn get inspectionNotes => text().nullable()();
  RealColumn get riskScore => real().nullable()();
  TextColumn get syncState =>
      text().withDefault(const Constant('LOCAL_ONLY'))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get finalizedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 12. Inspection Images (metadata & app-private path only, no BLOBs)
class InspectionImages extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionId =>
      text().references(Inspections, #id, onDelete: KeyAction.cascade)();
  TextColumn get panelType => text()(); // FRONT | BACK | SIDE
  TextColumn get localFilePath => text()();
  IntColumn get fileSizeBytes => integer()();
  TextColumn get iqaStatus => text()(); // PASS | IMAGE_QUALITY_INSUFFICIENT
  RealColumn get blurScore => real().nullable()();
  RealColumn get glarePct => real().nullable()();
  RealColumn get luminanceMean => real().nullable()();
  DateTimeColumn get capturedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 13. OCR Extractions
class OcrExtractions extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionImageId =>
      text().references(InspectionImages, #id, onDelete: KeyAction.cascade)();
  TextColumn get engineName => text()();
  TextColumn get rawPayloadJson => text()();
  RealColumn get meanConfidence => real().nullable()();
  IntColumn get processingMs => integer().nullable()();
  DateTimeColumn get extractedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 14. Extracted Declarations
class ExtractedDeclarations extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionId =>
      text().references(Inspections, #id, onDelete: KeyAction.cascade)();
  TextColumn get ocrExtractionId => text().nullable().references(
    OcrExtractions,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get sourceImageId => text().nullable().references(
    InspectionImages,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get fieldKey => text()();
  TextColumn get extractedValue => text()();
  TextColumn get correctedValue => text().nullable()();
  RealColumn get confidence => real()();
  RealColumn get ocrConfidence => real().nullable()();
  RealColumn get fieldExtractionConfidence => real().nullable()();
  TextColumn get extractionStatus =>
      text().withDefault(const Constant('MANUAL_REVIEW_REQUIRED'))();
  TextColumn get scriptCode => text().nullable()();
  TextColumn get bboxJson => text()();
  TextColumn get originTier =>
      text().withDefault(const Constant('AI_SUGGESTION'))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 15. Inspection Snapshots
class InspectionSnapshots extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionId => text().unique().references(
    Inspections,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get resolvedRuleBundleVersion => text()();
  TextColumn get ruleSnapshotJson => text()();
  TextColumn get ocrSnapshotJson => text()();
  TextColumn get sha256Hash => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 16. Validation Results
class ValidationResults extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionId =>
      text().references(Inspections, #id, onDelete: KeyAction.cascade)();
  TextColumn get legalRuleVersionId =>
      text().references(LegalRuleVersions, #id, onDelete: KeyAction.restrict)();
  TextColumn get declarationId => text().nullable().references(
    ExtractedDeclarations,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get status => text()(); // COMPLIANT | POTENTIAL_NON_COMPLIANCE | EXEMPT | UNABLE_TO_VERIFY | MANUAL_REVIEW_REQUIRED | NOT_APPLICABLE
  TextColumn get explanation => text()();
  TextColumn get referenceDate => text().nullable()();
  TextColumn get inputValuesJson => text().nullable()();
  TextColumn get evidenceRefsJson => text().nullable()();
  BoolColumn get isReevaluation =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get evaluatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 17. Violations
class Violations extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionId =>
      text().references(Inspections, #id, onDelete: KeyAction.cascade)();
  TextColumn get validationResultId =>
      text().references(ValidationResults, #id, onDelete: KeyAction.cascade)();
  TextColumn get ruleCode => text()();
  TextColumn get severity => text()(); // CRITICAL | MAJOR | MINOR
  BoolColumn get confirmedByInspector =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 18. Inspector Reviews
class InspectorReviews extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionId =>
      text().references(Inspections, #id, onDelete: KeyAction.cascade)();
  TextColumn get violationId => text().nullable().references(
    Violations,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get inspectorId =>
      text().references(Users, #id, onDelete: KeyAction.restrict)();
  TextColumn get decision =>
      text()(); // CONFIRM_VIOLATION | MARK_COMPLIANT | OVERRIDE | ADD_NOTE
  TextColumn get previousStatus => text()();
  TextColumn get newStatus => text()();
  TextColumn get rationale => text()();
  DateTimeColumn get reviewedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 19. Weight Verifications
class WeightVerifications extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionId => text().unique().references(
    Inspections,
    #id,
    onDelete: KeyAction.cascade,
  )();
  RealColumn get declaredQtyValue => real()();
  TextColumn get declaredQtyUnit => text()();
  RealColumn get measuredWeightValue => real()();
  TextColumn get measuredUnit => text()();
  TextColumn get scaleIdentifier => text()();
  TextColumn get evidenceImageRelPath => text().nullable()();
  TextColumn get remarks => text().nullable()();
  TextColumn get legalBasisStatus =>
      text().withDefault(const Constant('MANUAL_REVIEW_REQUIRED'))();
  DateTimeColumn get measuredAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 20. Seller Label Checks
class SellerLabelChecks extends Table {
  TextColumn get id => text()();
  TextColumn get sellerId =>
      text().references(Users, #id, onDelete: KeyAction.restrict)();
  TextColumn get checkType => text()(); // PRE_PRINT | RE_CHECK | LISTING
  TextColumn get productName => text()();
  TextColumn get category => text()();
  RealColumn get preliminaryScore => real().nullable()();
  TextColumn get findingsJson => text()();
  BoolColumn get disclaimerAcknowledged =>
      boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 21. Offline Sync Queue
class OfflineSyncQueue extends Table {
  TextColumn get id => text()();
  TextColumn get idempotencyKey => text().unique()();
  TextColumn get userId =>
      text().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get payloadJson => text()();
  TextColumn get syncStatus => text().withDefault(const Constant('PENDING'))();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get errorMessage => text().nullable()();
  TextColumn get localCreatedAt => text()();
  TextColumn get serverSyncedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// 22. Audit Logs
class AuditLogs extends Table {
  TextColumn get id => text()();
  TextColumn get actorId =>
      text().references(Users, #id, onDelete: KeyAction.restrict)();
  TextColumn get actorRole => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get action => text()();
  TextColumn get previousStateJson => text().nullable()();
  TextColumn get newStateJson => text().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// 23. Report Records
class ReportRecords extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionId =>
      text().references(Inspections, #id, onDelete: KeyAction.cascade)();
  TextColumn get snapshotId => text().nullable().references(
    InspectionSnapshots,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get generatedBy =>
      text().references(Users, #id, onDelete: KeyAction.restrict)();
  TextColumn get localPdfPath => text()();
  TextColumn get snapshotSha256 => text()();
  TextColumn get pdfSha256 => text().nullable()();
  IntColumn get fileSizeBytes => integer().nullable()();
  TextColumn get reportStatus =>
      text().withDefault(const Constant('FINALIZED'))();
  DateTimeColumn get generatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
