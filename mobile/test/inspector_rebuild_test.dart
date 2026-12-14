import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:packsure_ai/core/database/app_database.dart';
import 'package:packsure_ai/core/repositories/packsure_repositories.dart';
import 'package:packsure_ai/core/storage/app_file_storage.dart';
import 'package:packsure_ai/core/theme/app_theme.dart';
import 'package:packsure_ai/features/inspector/presentation/inspector_shell.dart';
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

void main() {
  group('Inspector Module Rebuild (v6 DB, Profile, Dashboard, Drafts, Complaints)', () {
    test('migrates v5 -> v6 preserving records and adds profile, inspection & weight columns', () async {
      final tempDir = Directory.systemTemp.createTempSync('packsure_v6_mig_');
      addTearDown(() {
        if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
      });
      final dbFile = File('${tempDir.path}/v5_to_v6.sqlite');
      final raw = raw_sqlite.sqlite3.open(dbFile.path);
      raw.execute('''
        CREATE TABLE users (id TEXT PRIMARY KEY, email TEXT UNIQUE, phone TEXT UNIQUE, full_name TEXT NOT NULL, pin_hash TEXT, preferred_language TEXT NOT NULL DEFAULT 'en', is_demo_user INTEGER NOT NULL DEFAULT 1, is_active INTEGER NOT NULL DEFAULT 1, created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL);
        CREATE TABLE local_roles (id TEXT PRIMARY KEY, user_id TEXT NOT NULL, role_code TEXT NOT NULL, access_mode TEXT NOT NULL DEFAULT 'LOCAL_DEMO', inspector_badge_id TEXT, assigned_at INTEGER NOT NULL);
        CREATE TABLE manufacturers (id TEXT PRIMARY KEY, legal_name TEXT NOT NULL, address_text TEXT NOT NULL, pin_code TEXT, created_at INTEGER NOT NULL);
        CREATE TABLE products (id TEXT PRIMARY KEY, manufacturer_id TEXT, gtin_barcode TEXT UNIQUE, product_name TEXT NOT NULL, brand_name TEXT NOT NULL, category TEXT NOT NULL, created_at INTEGER NOT NULL);
        CREATE TABLE packages (id TEXT PRIMARY KEY, product_id TEXT NOT NULL, package_type TEXT NOT NULL, declared_qty_value REAL NOT NULL, declared_qty_unit TEXT NOT NULL, declared_mrp REAL, sale_channel TEXT NOT NULL DEFAULT 'RETAIL', created_at INTEGER NOT NULL);
        CREATE TABLE legal_rule_sources (id TEXT PRIMARY KEY, source_title TEXT NOT NULL, authority TEXT NOT NULL, gazette_notification_no TEXT, official_url TEXT NOT NULL, published_date TEXT, retrieved_at INTEGER NOT NULL);
        CREATE TABLE legal_rules (id TEXT PRIMARY KEY, rule_code TEXT NOT NULL UNIQUE, act_or_rule_name TEXT NOT NULL, clause_reference TEXT NOT NULL, required_declaration_field TEXT NOT NULL, created_at INTEGER NOT NULL);
        CREATE TABLE legal_rule_versions (id TEXT PRIMARY KEY, legal_rule_id TEXT NOT NULL, source_id TEXT, version_tag TEXT NOT NULL, requirement_text TEXT NOT NULL, applicability_conditions_json TEXT NOT NULL DEFAULT '{}', exemptions_json TEXT NOT NULL DEFAULT '{}', effective_from TEXT NOT NULL, effective_to TEXT, verification_status TEXT NOT NULL, approval_status TEXT NOT NULL DEFAULT 'DRAFT', sha256_hash TEXT NOT NULL, created_at INTEGER NOT NULL);
        CREATE TABLE complaints (id TEXT PRIMARY KEY, complaint_code TEXT NOT NULL UNIQUE, customer_id TEXT NOT NULL, assigned_inspector_id TEXT, product_id TEXT, product_name TEXT NOT NULL, category TEXT NOT NULL, store_location TEXT NOT NULL, geo_lat REAL, geo_lng REAL, reason TEXT NOT NULL, description TEXT NOT NULL, priority TEXT NOT NULL DEFAULT 'Medium', current_status TEXT NOT NULL DEFAULT 'Submitted', evidence_image_rel_path TEXT, sync_state TEXT NOT NULL DEFAULT 'LOCAL_ONLY', created_at INTEGER NOT NULL, updated_at INTEGER NOT NULL);
        CREATE TABLE complaint_status_history (id TEXT PRIMARY KEY, complaint_id TEXT NOT NULL, previous_status TEXT, new_status TEXT NOT NULL, changed_by TEXT NOT NULL, note TEXT, changed_at INTEGER NOT NULL);
        CREATE TABLE inspections (id TEXT PRIMARY KEY, inspection_code TEXT NOT NULL UNIQUE, inspector_id TEXT NOT NULL, package_id TEXT, source_complaint_id TEXT, offline_client_uuid TEXT NOT NULL UNIQUE, product_name TEXT NOT NULL, category TEXT NOT NULL, package_type TEXT NOT NULL, sale_channel TEXT NOT NULL DEFAULT 'RETAIL', reference_date TEXT NOT NULL, overall_status TEXT NOT NULL DEFAULT 'DRAFT', risk_score REAL, sync_state TEXT NOT NULL DEFAULT 'LOCAL_ONLY', created_at INTEGER NOT NULL, finalized_at INTEGER);
        CREATE TABLE inspection_images (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, panel_type TEXT NOT NULL, local_file_path TEXT NOT NULL, file_size_bytes INTEGER NOT NULL, iqa_status TEXT NOT NULL, blur_score REAL, glare_pct REAL, luminance_mean REAL, captured_at INTEGER NOT NULL);
        CREATE TABLE ocr_extractions (id TEXT PRIMARY KEY, inspection_image_id TEXT NOT NULL, engine_name TEXT NOT NULL, raw_payload_json TEXT NOT NULL, mean_confidence REAL, processing_ms INTEGER, extracted_at INTEGER NOT NULL);
        CREATE TABLE extracted_declarations (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, ocr_extraction_id TEXT, source_image_id TEXT, field_key TEXT NOT NULL, extracted_value TEXT NOT NULL, corrected_value TEXT, confidence REAL NOT NULL, ocr_confidence REAL, field_extraction_confidence REAL, extraction_status TEXT NOT NULL DEFAULT 'MANUAL_REVIEW_REQUIRED', script_code TEXT, bbox_json TEXT NOT NULL, origin_tier TEXT NOT NULL DEFAULT 'AI_SUGGESTION', updated_at INTEGER NOT NULL);
        CREATE TABLE inspection_snapshots (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL UNIQUE, resolved_rule_bundle_version TEXT NOT NULL, rule_snapshot_json TEXT NOT NULL, ocr_snapshot_json TEXT NOT NULL, sha256_hash TEXT NOT NULL, created_at INTEGER NOT NULL);
        CREATE TABLE validation_results (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, legal_rule_version_id TEXT NOT NULL, declaration_id TEXT, status TEXT NOT NULL, explanation TEXT NOT NULL, reference_date TEXT, input_values_json TEXT, evidence_refs_json TEXT, is_reevaluation INTEGER NOT NULL DEFAULT 0, evaluated_at INTEGER NOT NULL);
        CREATE TABLE violations (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, validation_result_id TEXT NOT NULL, rule_code TEXT NOT NULL, severity TEXT NOT NULL, confirmed_by_inspector INTEGER NOT NULL DEFAULT 0, created_at INTEGER NOT NULL);
        CREATE TABLE inspector_reviews (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, violation_id TEXT, inspector_id TEXT NOT NULL, decision TEXT NOT NULL, previous_status TEXT NOT NULL, new_status TEXT NOT NULL, rationale TEXT NOT NULL, reviewed_at INTEGER NOT NULL);
        CREATE TABLE weight_verifications (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL UNIQUE, declared_qty_value REAL NOT NULL, declared_qty_unit TEXT NOT NULL, measured_weight_value REAL NOT NULL, measured_unit TEXT NOT NULL, scale_identifier TEXT NOT NULL, evidence_image_rel_path TEXT, measured_at INTEGER NOT NULL);
        CREATE TABLE seller_label_checks (id TEXT PRIMARY KEY, seller_id TEXT NOT NULL, check_type TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, preliminary_score REAL, findings_json TEXT NOT NULL, disclaimer_acknowledged INTEGER NOT NULL DEFAULT 1, created_at INTEGER NOT NULL);
        CREATE TABLE offline_sync_queue (id TEXT PRIMARY KEY, idempotency_key TEXT NOT NULL UNIQUE, user_id TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, payload_json TEXT NOT NULL, sync_status TEXT NOT NULL DEFAULT 'PENDING', retry_count INTEGER NOT NULL DEFAULT 0, local_created_at TEXT NOT NULL);
        CREATE TABLE audit_logs (id TEXT PRIMARY KEY, actor_id TEXT NOT NULL, actor_role TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, action TEXT NOT NULL, previous_state_json TEXT, new_state_json TEXT, note TEXT, created_at INTEGER NOT NULL);
        CREATE TABLE report_records (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, snapshot_id TEXT, generated_by TEXT NOT NULL, local_pdf_path TEXT NOT NULL, snapshot_sha256 TEXT NOT NULL, pdf_sha256 TEXT, file_size_bytes INTEGER, report_status TEXT NOT NULL DEFAULT 'FINALIZED', generated_at TEXT NOT NULL);
        INSERT INTO users VALUES ('demo-inspector-1', 'inspector@demo.local', NULL, 'Insp. Demo', NULL, 'en', 1, 1, 1767225600, 1767225600);
        INSERT INTO inspections VALUES ('insp-v5', 'INS-V5', 'demo-inspector-1', NULL, NULL, 'uuid-v5', 'Legacy V5 Pack', 'Biscuits', 'Pouch', 'RETAIL', '2026-06-01', 'DRAFT', NULL, 'LOCAL_ONLY', 1767225600, NULL);
        PRAGMA user_version = 5;
      ''');
      raw.close();

      final db = AppDatabase(NativeDatabase(dbFile));
      try {
        final inspRepo = InspectionRepository(
          db,
          AppFileStorage(overrideRoot: tempDir),
        );
        final legacy = await inspRepo.getInspectionById('insp-v5');
        expect(legacy, isNotNull);
        expect(legacy!.productName, 'Legacy V5 Pack');

        // Update draft with new v6 metadata columns
        await inspRepo.updateDraftInspection(
          inspectionId: 'insp-v5',
          inspectorId: 'demo-inspector-1',
          productName: 'Legacy V5 Pack Updated',
          category: 'Biscuits',
          packageType: 'Pouch',
          saleChannel: 'RETAIL',
          establishmentName: 'MG Road Supermart',
          district: 'Pune',
          jurisdiction: 'Pune Division - Zone A',
          brandName: 'HarvestBite',
          barcode: '8901234567890',
        );
        final updated = await inspRepo.getInspectionById('insp-v5');
        expect(updated!.establishmentName, 'MG Road Supermart');
        expect(updated.jurisdiction, 'Pune Division - Zone A');
        expect(updated.barcode, '8901234567890');

        // Profile update & audit log
        final profRepo = InspectorProfileRepository(db);
        await profRepo.updateInspectorProfile(
          id: 'demo-inspector-1',
          fullName: 'Insp. Demo Updated',
          designation: 'Inspector (DEMO)',
          jurisdiction: 'Pune Division - Zone A',
          district: 'Pune',
          stateName: 'Maharashtra',
        );
        final prof = await profRepo.getInspectorProfile('demo-inspector-1');
        expect(prof!.fullName, 'Insp. Demo Updated');
        expect(prof.designation, 'Inspector (DEMO)');
      } finally {
        await db.close();
      }
    });

    test('ComplaintRepository supports full workflow statuses, priority, remarks, and history', () async {
      final db = AppDatabase(NativeDatabase.memory());
      try {
        final cmpRepo = ComplaintRepository(db);
        final cmpId = await cmpRepo.submitComplaint(
          customerId: 'demo-customer-1',
          productName: 'Spice Pack 100g',
          category: 'Spices',
          storeLocation: 'Camp Market, Pune',
          reason: 'Missing MRP',
          description: 'No MRP printed on back panel',
        );
        await cmpRepo.updateComplaintManagement(
          complaintId: cmpId,
          actorId: 'demo-inspector-1',
          newStatus: 'UNDER_REVIEW',
          newPriority: 'High',
          assignedInspectorId: 'demo-inspector-1',
          note: 'Escalated for field inspection',
        );
        final list = await cmpRepo.listComplaints(
          query: 'Spice',
          status: 'UNDER_REVIEW',
        );
        expect(list, hasLength(1));
        expect(list.first.priority, 'High');
        final history = await cmpRepo.getComplaintHistory(cmpId);
        expect(history, hasLength(2));
      } finally {
        await db.close();
      }
    });

    testWidgets(
      'InspectorShell displays live dashboard stats, profile details, and tabs',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final tempDir = Directory.systemTemp.createTempSync(
          'packsure_ui_shell_',
        );
        addTearDown(() {
          if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
        });
        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            appFileStorageProvider.overrideWithValue(
              AppFileStorage(overrideRoot: tempDir),
            ),
          ],
        );
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
            theme: AppTheme.lightTheme,
            home: const InspectorShell(),
          ),
          ),
        );
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 200)),
        );
        await tester.pump();
        await tester.pump();

        expect(find.text('Total Inspections'), findsOneWidget);
        expect(find.text('Start New Inspection'), findsOneWidget);

        await tester.tap(find.text('Profile'));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 150)),
        );
        await tester.pump();
        await tester.pump();

        expect(find.textContaining('DEMO PROFILE'), findsOneWidget);
        expect(find.text('Edit Demo Profile'), findsOneWidget);

        await tester.runAsync(() async {
          container.dispose();
          await db.close();
        });
      },
    );

    testWidgets(
      'InspectionFlowScreen Step 1 -> Step 2 renders FRONT, BACK, SIDE, EVIDENCE cards',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final tempDir = Directory.systemTemp.createTempSync(
          'packsure_flow_step2_',
        );
        addTearDown(() {
          if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
        });
        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            appFileStorageProvider.overrideWithValue(
              AppFileStorage(overrideRoot: tempDir),
            ),
          ],
        );
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
            theme: AppTheme.lightTheme,
            home: const InspectorShell(),
          ),
          ),
        );
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 200)),
        );
        await tester.pump();
        await tester.pump();

        await tester.tap(find.text('Start New Inspection'));
        await tester.pumpAndSettle();

        final saveBtn = find.text('Save Draft & Open Capture');
        await tester.scrollUntilVisible(
          saveBtn,
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(saveBtn);
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 250)),
        );
        await tester.pump();
        await tester.pump();

        expect(find.text('FRONT Panel'), findsOneWidget);
        expect(find.text('BACK Panel'), findsOneWidget);
        expect(find.text('SIDE Panel'), findsOneWidget);
        expect(find.text('EVIDENCE Panel'), findsOneWidget);
        // Verify FRONT Panel is actually inside the visible viewport (not scrolled off-top)
        final frontTop = tester.getTopLeft(find.text('FRONT Panel')).dy;
        expect(frontTop, greaterThan(50));
        expect(frontTop, lessThan(500));
        expect(find.text('Capture'), findsNWidgets(4));

        await tester.runAsync(() async {
          container.dispose();
          await db.close();
        });
      },
    );
  });
}
