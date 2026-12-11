import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Users extends Table {
  TextColumn get id => text()();
  TextColumn get email => text().nullable().unique()();
  TextColumn get phone => text().nullable().unique()();
  TextColumn get fullName => text()();
  TextColumn get preferredLanguage =>
      text().withDefault(const Constant('en'))();
  BoolColumn get isDemoUser => boolean().withDefault(const Constant(true))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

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
  Set<Column> get primaryKey => {id};
}

class Inspections extends Table {
  TextColumn get id => text()();
  TextColumn get inspectionCode => text().unique()();
  TextColumn get inspectorId => text().references(Users, #id)();
  TextColumn get offlineClientUuid => text().unique()();
  TextColumn get productName => text()();
  TextColumn get category => text()();
  TextColumn get packageType => text()();
  TextColumn get saleChannel =>
      text().withDefault(const Constant('RETAIL'))();
  TextColumn get referenceDate => text()();
  TextColumn get overallStatus =>
      text().withDefault(const Constant('DRAFT'))();
  TextColumn get syncState =>
      text().withDefault(const Constant('LOCAL_ONLY'))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class Complaints extends Table {
  TextColumn get id => text()();
  TextColumn get complaintCode => text().unique()();
  TextColumn get customerId => text().references(Users, #id)();
  TextColumn get productName => text()();
  TextColumn get category => text()();
  TextColumn get storeLocation => text()();
  TextColumn get reason => text()();
  TextColumn get description => text()();
  TextColumn get priority => text().withDefault(const Constant('Medium'))();
  TextColumn get currentStatus =>
      text().withDefault(const Constant('Submitted'))();
  TextColumn get syncState =>
      text().withDefault(const Constant('LOCAL_ONLY'))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class SellerLabelChecks extends Table {
  TextColumn get id => text()();
  TextColumn get sellerId => text().references(Users, #id)();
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

class OfflineSyncQueue extends Table {
  TextColumn get id => text()();
  TextColumn get idempotencyKey => text().unique()();
  TextColumn get userId =>
      text().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get payloadJson => text()();
  TextColumn get syncStatus =>
      text().withDefault(const Constant('PENDING'))();
  DateTimeColumn get localCreatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class AuditLogs extends Table {
  TextColumn get id => text()();
  TextColumn get actorId => text().references(Users, #id)();
  TextColumn get actorRole => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get action => text()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationSupportDirectory();
    final file = File(p.join(dbFolder.path, 'packsure_ai_local.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

@DriftDatabase(
  tables: [
    Users,
    LocalRoles,
    Inspections,
    Complaints,
    SellerLabelChecks,
    OfflineSyncQueue,
    AuditLogs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seedInitialLocalDemoRecords();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
    },
  );

  Future<void> _seedInitialLocalDemoRecords() async {
    final now = DateTime.now().toUtc();
    await into(users).insertOnConflictUpdate(
      UsersCompanion.insert(
        id: 'demo-inspector-1',
        email: const Value('inspector.demo@packsure.local'),
        fullName: 'Insp. R. Deshmukh (Demo)',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await into(users).insertOnConflictUpdate(
      UsersCompanion.insert(
        id: 'demo-customer-1',
        email: const Value('customer.demo@packsure.local'),
        fullName: 'Consumer Demo User',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await into(users).insertOnConflictUpdate(
      UsersCompanion.insert(
        id: 'demo-seller-1',
        email: const Value('seller.demo@packsure.local'),
        fullName: 'HarvestBite Foods (Demo Seller)',
        createdAt: now,
        updatedAt: now,
      ),
    );

    await into(localRoles).insertOnConflictUpdate(
      LocalRolesCompanion.insert(
        id: 'role-insp-1',
        userId: 'demo-inspector-1',
        roleCode: 'INSPECTOR',
        accessMode: const Value('LOCAL_DEMO'),
        inspectorBadgeId: const Value('LM-2048'),
        assignedAt: now,
      ),
    );

    await into(inspections).insertOnConflictUpdate(
      InspectionsCompanion.insert(
        id: 'insp-seed-1',
        inspectionCode: 'INS-2026-8812',
        inspectorId: 'demo-inspector-1',
        offlineClientUuid: 'seed-uuid-8812',
        productName: 'Golden Crunch Digestive Biscuits 200g',
        category: 'Biscuits',
        packageType: 'Pre-packed Retail Pouch',
        referenceDate: '2026-12-04',
        overallStatus: const Value('CONFIRMED_VIOLATION'),
        syncState: const Value('LOCAL_ONLY'),
        createdAt: now,
      ),
    );

    await into(complaints).insertOnConflictUpdate(
      ComplaintsCompanion.insert(
        id: 'cmp-seed-1',
        complaintCode: 'CMP-2026-4091',
        customerId: 'demo-customer-1',
        productName: 'Golden Crunch Digestive Biscuits',
        category: 'Biscuits',
        storeLocation: 'Kothrud Supermart, Pune',
        reason: 'Unclear unit notation & smudged consumer care',
        description: 'Local demo complaint record stored in SQLite.',
        priority: const Value('High'),
        currentStatus: const Value('Under Review'),
        syncState: const Value('LOCAL_ONLY'),
        createdAt: now,
      ),
    );

    await into(sellerLabelChecks).insertOnConflictUpdate(
      SellerLabelChecksCompanion.insert(
        id: 'sel-seed-1',
        sellerId: 'demo-seller-1',
        checkType: 'PRE_PRINT',
        productName: 'Golden Crunch Digestive 200g Artwork',
        category: 'Biscuits',
        preliminaryScore: const Value(83.0),
        findingsJson: '[{"field":"Net Quantity","status":"FAILED"}]',
        createdAt: now,
      ),
    );
  }

  Future<int> countInspections() async {
    final rows = await select(inspections).get();
    return rows.length;
  }

  Future<int> countPendingComplaints() async {
    final rows = await (select(
      complaints,
    )..where((t) => t.currentStatus.isNotValue('Resolved'))).get();
    return rows.length;
  }

  Future<int> countSellerChecks() async {
    final rows = await select(sellerLabelChecks).get();
    return rows.length;
  }

  Future<List<Inspection>> getAllInspections() {
    return (select(
      inspections,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
  }

  Future<List<Complaint>> getAllComplaints() {
    return (select(
      complaints,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
  }
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
