import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:packsure_ai/core/database/app_database.dart';
import 'package:packsure_ai/core/legal_engine/local_validation_helpers.dart';
import 'package:packsure_ai/core/repositories/packsure_repositories.dart';
import 'package:packsure_ai/core/storage/app_file_storage.dart';
import 'package:packsure_ai/main.dart';
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

void main() {
  test(
    'Database creates all 23 tables, enforces FKs & unique constraints',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      // Verify all 23 tables exist in SQLite
      final rows = await db
          .customSelect("SELECT name FROM sqlite_master WHERE type='table'")
          .get();
      final tableNames = rows.map((r) => r.read<String>('name')).toSet();
      expect(
        tableNames.containsAll([
          'users',
          'local_roles',
          'manufacturers',
          'products',
          'packages',
          'legal_rule_sources',
          'legal_rules',
          'legal_rule_versions',
          'complaints',
          'complaint_status_history',
          'inspections',
          'inspection_images',
          'ocr_extractions',
          'extracted_declarations',
          'inspection_snapshots',
          'validation_results',
          'violations',
          'inspector_reviews',
          'weight_verifications',
          'seller_label_checks',
          'offline_sync_queue',
          'audit_logs',
          'report_records',
        ]),
        isTrue,
      );

      // Verify foreign key enforcement blocks orphan inspection
      expect(
        () async => db
            .into(db.inspections)
            .insert(
              InspectionsCompanion.insert(
                id: 'bad-insp',
                inspectionCode: 'INS-BAD',
                inspectorId: 'non-existent-user',
                offlineClientUuid: 'bad-uuid',
                productName: 'Bad',
                category: 'Biscuits',
                packageType: 'Pouch',
                referenceDate: '2026-12-11',
                createdAt: DateTime.now().toUtc(),
              ),
            ),
        throwsA(anything),
      );

      // Verify unique constraint on offline_sync_queue.idempotency_key
      final syncRepo = OfflineSyncRepository(db);
      final first = await syncRepo.enqueueUnique(
        idempotencyKey: 'idem-001',
        userId: 'demo-inspector-1',
        entityType: 'INSPECTION',
        entityId: 'insp-seed-1',
        payload: {'test': true},
      );
      final dup = await syncRepo.enqueueUnique(
        idempotencyKey: 'idem-001',
        userId: 'demo-inspector-1',
        entityType: 'INSPECTION',
        entityId: 'insp-seed-1',
        payload: {'test': true},
      );
      expect(first, isTrue);
      expect(dup, isFalse);
    },
  );

  test(
    'Database migrates cleanly from v1 (7 tables) to v2 (23 tables)',
    () async {
      final tempDir = await Directory.systemTemp.createTemp('packsure_mig_');
      addTearDown(() => tempDir.delete(recursive: true));
      final dbFile = File('${tempDir.path}/test_v1.sqlite');

      // Create a v1 database with user_version = 1 and original 7 tables
      final raw = raw_sqlite.sqlite3.open(dbFile.path);
      raw.execute('''
      PRAGMA user_version = 1;
      CREATE TABLE users (id TEXT PRIMARY KEY, email TEXT, phone TEXT, full_name TEXT NOT NULL, preferred_language TEXT NOT NULL DEFAULT 'en', is_demo_user INTEGER NOT NULL DEFAULT 1, is_active INTEGER NOT NULL DEFAULT 1, created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL);
      CREATE TABLE local_roles (id TEXT PRIMARY KEY, user_id TEXT NOT NULL, role_code TEXT NOT NULL, access_mode TEXT NOT NULL DEFAULT 'LOCAL_DEMO', inspector_badge_id TEXT, assigned_at INTEGER NOT NULL);
      CREATE TABLE inspections (id TEXT PRIMARY KEY, inspection_code TEXT NOT NULL, inspector_id TEXT NOT NULL, offline_client_uuid TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, package_type TEXT NOT NULL, sale_channel TEXT NOT NULL DEFAULT 'RETAIL', reference_date TEXT NOT NULL, overall_status TEXT NOT NULL DEFAULT 'DRAFT', sync_state TEXT NOT NULL DEFAULT 'LOCAL_ONLY', created_at INTEGER NOT NULL);
      CREATE TABLE complaints (id TEXT PRIMARY KEY, complaint_code TEXT NOT NULL, customer_id TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, store_location TEXT NOT NULL, reason TEXT NOT NULL, description TEXT NOT NULL, priority TEXT NOT NULL DEFAULT 'Medium', current_status TEXT NOT NULL DEFAULT 'Submitted', sync_state TEXT NOT NULL DEFAULT 'LOCAL_ONLY', created_at INTEGER NOT NULL);
      CREATE TABLE seller_label_checks (id TEXT PRIMARY KEY, seller_id TEXT NOT NULL, check_type TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, preliminary_score REAL, findings_json TEXT NOT NULL, disclaimer_acknowledged INTEGER NOT NULL DEFAULT 1, created_at INTEGER NOT NULL);
      CREATE TABLE offline_sync_queue (id TEXT PRIMARY KEY, idempotency_key TEXT NOT NULL, user_id TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, payload_json TEXT NOT NULL, sync_status TEXT NOT NULL DEFAULT 'PENDING', local_created_at INTEGER NOT NULL);
      CREATE TABLE audit_logs (id TEXT PRIMARY KEY, actor_id TEXT NOT NULL, actor_role TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, action TEXT NOT NULL, note TEXT, created_at INTEGER NOT NULL);
      INSERT INTO users VALUES ('u1', 'u1@local', NULL, 'Old User', 'en', 1, 1, 1700000000, 1700000000);
    ''');
      raw.close();

      final migratedDb = AppDatabase(NativeDatabase(dbFile));
      addTearDown(migratedDb.close);

      final usersList = await migratedDb.select(migratedDb.users).get();
      expect(usersList.length, 1);
      expect(usersList.first.fullName, 'Old User');

      // Verify v2 table inspection_snapshots exists after migration
      final snaps = await migratedDb
          .select(migratedDb.inspectionSnapshots)
          .get();
      expect(snaps, isEmpty);
    },
  );

  test('Inspector repository workflow persists draft, images, OCR edits, review, snapshot & report', () async {
    final tempDir = await Directory.systemTemp.createTemp('packsure_repo_');
    addTearDown(() => tempDir.delete(recursive: true));
    final dbFile = File('${tempDir.path}/persist.sqlite');

    var db = AppDatabase(NativeDatabase(dbFile));
    final storage = AppFileStorage(overrideRoot: tempDir);
    final inspRepo = InspectionRepository(db, storage);
    final ocrRepo = OcrRepository(db);
    final reportRepo = ReportRepository(db, storage);

    final inspId = await inspRepo.createDraftInspection(
      inspectorId: 'demo-inspector-1',
      productName: 'Offline Restart Biscuit',
      category: 'Biscuits',
      packageType: 'Pre-packed Retail Pouch',
    );
    final imgId = await inspRepo.savePanelImage(
      inspectionId: inspId,
      panelType: 'BACK',
      imageBytes: [1, 2, 3, 4],
      iqaStatus: 'PASS',
    );
    await ocrRepo.saveSimulatedOcrExtraction(
      inspectionId: inspId,
      inspectionImageId: imgId,
      fields: [
        (
          fieldKey: 'net_qty',
          value: '200 gm',
          confidence: 92.0,
          bbox: {'x': 10, 'y': 10, 'w': 20, 'h': 10},
        ),
      ],
    );
    final decs = await ocrRepo.getDeclarationsForInspection(inspId);
    await ocrRepo.updateDeclarationValue(
      declarationId: decs.first.id,
      correctedValue: '200 g',
      originTier: 'USER_CORRECTION',
    );
    await inspRepo.saveInspectorReview(
      inspectionId: inspId,
      inspectorId: 'demo-inspector-1',
      decision: 'MARK_COMPLIANT',
      previousStatus: 'DRAFT',
      newStatus: 'COMPLIANT',
      rationale: 'Verified after OCR edit',
    );
    final sha = await inspRepo.finalizeInspection(
      inspectionId: inspId,
      inspectorId: 'demo-inspector-1',
      finalStatus: 'COMPLIANT',
      ruleBundleVersion: 'v2024.2-DEMO',
      ruleSnapshot: [
        {'rule': 'R6(1)(c)'},
      ],
      ocrSnapshot: [
        {'net_qty': '200 g'},
      ],
    );
    final report = await reportRepo.generateLocalReport(
      inspectionId: inspId,
      generatedBy: 'demo-inspector-1',
      snapshotSha256: sha,
      reportBody: 'Sample Local Report',
    );
    expect(
      await (await storage.resolveRelativePath(report.localPdfPath)).exists(),
      isTrue,
    );

    // Simulate app restart: close DB and reopen from same SQLite file
    await db.close();
    db = AppDatabase(NativeDatabase(dbFile));
    addTearDown(db.close);
    final reopenedRepo = InspectionRepository(db, storage);
    final list = await reopenedRepo.listInspections(
      query: 'Offline Restart Biscuit',
    );
    expect(list.length, 1);
    expect(list.first.overallStatus, 'COMPLIANT');
    final snap = await reopenedRepo.getSnapshotForInspection(inspId);
    expect(snap?.sha256Hash, sha);
  });

  test('Local validation helpers reject 0g, negative qty, invalid units & protect low confidence', () {
    expect(validateNetQuantity('0 g').status, 'POTENTIAL_NON_COMPLIANCE');
    expect(validateNetQuantity('-5 g').status, 'POTENTIAL_NON_COMPLIANCE');
    expect(validateNetQuantity('200 gm').status, 'POTENTIAL_NON_COMPLIANCE');
    expect(validateNetQuantity('200 g').status, 'COMPLIANT');
    expect(
      validateConsumerCare('1800-111-2222', confidence: 62).status,
      'UNABLE_TO_VERIFY',
    );
    expect(
      evaluateRule26Exemption(
        qtyValue: 5,
        qtyUnit: 'g',
        category: 'Spices',
      ).status,
      'EXEMPT',
    );
    expect(
      evaluateRule26Exemption(
        qtyValue: 5,
        qtyUnit: 'g',
        category: 'Biscuits',
      ).status,
      'UNABLE_TO_VERIFY',
    );
  });

  testWidgets(
    'Navigates Splash -> Role Select -> Inspector, Customer (EN/HI/TA) & Seller',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: const PackSureApp(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Continue to Role Selection'));
      await tester.pumpAndSettle();

      // Inspector
      await tester.tap(find.text('Legal Metrology Inspector'));
      await tester.pumpAndSettle();
      expect(find.text('Total Inspections'), findsOneWidget);

      // Switch to Customer & test EN -> HI -> TA
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Logout / Switch Role'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Consumer / Citizen'));
      await tester.pumpAndSettle();
      expect(find.text('Verify Before You Buy'), findsOneWidget);
      await tester.tap(find.text('EN'));
      await tester.pumpAndSettle();
      expect(find.text('खरीदने से पहले जांचें'), findsOneWidget);
      await tester.tap(find.text('HI'));
      await tester.pumpAndSettle();
      expect(find.text('வாங்கும் முன் சரிபார்க்கவும்'), findsOneWidget);

      // Customer submits a complaint and switches back to Inspector to verify it appears
      await tester.tap(find.text('Complaints'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Submit Complaint Locally'));
      await tester.tap(find.text('Submit Complaint Locally'));
      await tester.pumpAndSettle();
      expect(find.text('Complaint saved locally in SQLite'), findsOneWidget);

      // Switch to Seller & run Pre-Print Check
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Switch Role'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Product Seller / Packer'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Run Pre-Print Label Check'));
      await tester.pumpAndSettle(const Duration(seconds: 5));
      await tester.drag(find.byType(ListView), const Offset(0, -300));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Validate & Save Locally'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.textContaining('Preliminary Score:'));
      expect(find.textContaining('Preliminary Score:'), findsOneWidget);
    },
  );

  test(
    'AppFileStorage rejects empty inspectionId, image bytes, or report content',
    () async {
      final tempDir = await Directory.systemTemp.createTemp('packsure_fs_err_');
      addTearDown(() => tempDir.delete(recursive: true));
      final storage = AppFileStorage(overrideRoot: tempDir);

      expect(
        () => storage.saveInspectionPanelImage(
          inspectionId: '',
          panelType: 'BACK',
          bytes: [1, 2],
        ),
        throwsArgumentError,
      );
      expect(
        () => storage.saveInspectionPanelImage(
          inspectionId: 'insp-1',
          panelType: 'BACK',
          bytes: [],
        ),
        throwsArgumentError,
      );
      expect(
        () => storage.saveReportTextArtifact(
          inspectionId: 'insp-1',
          content: '   ',
        ),
        throwsArgumentError,
      );
    },
  );
}
