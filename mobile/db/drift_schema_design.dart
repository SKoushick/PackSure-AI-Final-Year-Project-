// PackSure AI (SIH26034) — Drift ORM Schema Design Artifact (Phase 3)
// Reference specification for Phase 4 Flutter implementation.
// Requires packages: drift, sqlite3_flutter_libs, path_provider, path.

import 'package:drift/drift.dart';

class Users extends Table {
  TextColumn get id => text()();
  TextColumn get email => text().nullable().unique()();
  TextColumn get phone => text().nullable().unique()();
  TextColumn get fullName => text()();
  TextColumn get pinHash => text().nullable()();
  TextColumn get preferredLanguage => text().withDefault(const Constant('en'))();
  BoolColumn get isDemoUser => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalRoles extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get roleCode => text()(); // INSPECTOR | CUSTOMER | SELLER
  TextColumn get accessMode => text().withDefault(const Constant('LOCAL_DEMO'))();
  TextColumn get inspectorBadgeId => text().nullable()();
  DateTimeColumn get assignedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class LegalRuleVersions extends Table {
  TextColumn get id => text()();
  TextColumn get legalRuleId => text()();
  TextColumn get sourceId => text().nullable()();
  TextColumn get versionTag => text()();
  TextColumn get requirementText => text()();
  TextColumn get applicabilityConditionsJson => text().withDefault(const Constant('{}'))();
  TextColumn get exemptionsJson => text().withDefault(const Constant('{}'))();
  TextColumn get effectiveFrom => text()();
  TextColumn get effectiveTo => text().nullable()();
  TextColumn get verificationStatus => text()(); // VERIFIED_OFFICIAL | PENDING_VERIFICATION | DEMO_ONLY
  TextColumn get approvalStatus => text().withDefault(const Constant('DRAFT'))();
  TextColumn get sha256Hash => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class Inspections extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionCode => text().unique()();
  TextColumn get inspectorId => text().references(Users, #id)();
  TextColumn get packageId => text().nullable()();
  TextColumn get sourceComplaintId => text().nullable()();
  TextColumn get offlineClientUuid => text().unique()();
  TextColumn get category => text()();
  TextColumn get packageType => text()();
  TextColumn get saleChannel => text().withDefault(const Constant('RETAIL'))();
  TextColumn get referenceDate => text()();
  TextColumn get overallStatus => text().withDefault(const Constant('DRAFT'))();
  RealColumn get riskScore => real().nullable()();
  TextColumn get syncState => text().withDefault(const Constant('LOCAL_ONLY'))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get finalizedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class InspectionSnapshots extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionId => text().unique().references(Inspections, #id, onDelete: KeyAction.cascade)();
  TextColumn get resolvedRuleBundleVersion => text()();
  TextColumn get ruleSnapshotJson => text()();
  TextColumn get ocrSnapshotJson => text()();
  TextColumn get sha256Hash => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class OfflineSyncQueue extends Table {
  TextColumn get id => text()();
  TextColumn get idempotencyKey => text().unique()();
  TextColumn get userId => text().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get payloadJson => text()();
  TextColumn get syncStatus => text().withDefault(const Constant('PENDING'))();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get errorMessage => text().nullable()();
  DateTimeColumn get localCreatedAt => dateTime()();
  DateTimeColumn get serverSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// Migration Strategy (Phase 4):
// @override int get schemaVersion => 1;
// MigrationStrategy get migration => MigrationStrategy(
//   onCreate: (m) async => await m.createAll(),
//   beforeOpen: (details) async => await customStatement('PRAGMA foreign_keys = ON;'),
// );
