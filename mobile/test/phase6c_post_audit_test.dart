import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:packsure_ai/core/database/app_database.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_engine_service.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_models.dart';
import 'package:packsure_ai/core/repositories/packsure_repositories.dart';
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

void main() {
  group('Phase 6C Post-Integration Migration Matrix (v1..v5 -> v5)', () {
    Future<void> verifyV5SchemaAndRows(
      AppDatabase db, {
      String? expectedInspectionId,
    }) async {
      final tables = await db
          .customSelect("SELECT name FROM sqlite_master WHERE type='table'")
          .get();
      expect(
        tables.map((r) => r.read<String>('name')).toSet(),
        containsAll([
          'users',
          'inspections',
          'extracted_declarations',
          'validation_results',
          'report_records',
          'seller_label_checks',
        ]),
      );

      final declCols =
          (await db
                  .customSelect("PRAGMA table_info('extracted_declarations')")
                  .get())
              .map((c) => c.read<String>('name'))
              .toSet();
      expect(
        declCols.containsAll([
          'source_image_id',
          'ocr_confidence',
          'field_extraction_confidence',
          'extraction_status',
          'script_code',
        ]),
        isTrue,
      );

      final reportCols =
          (await db.customSelect("PRAGMA table_info('report_records')").get())
              .map((c) => c.read<String>('name'))
              .toSet();
      expect(
        reportCols.containsAll([
          'snapshot_id',
          'pdf_sha256',
          'file_size_bytes',
          'report_status',
        ]),
        isTrue,
      );

      final valCols =
          (await db
                  .customSelect("PRAGMA table_info('validation_results')")
                  .get())
              .map((c) => c.read<String>('name'))
              .toSet();
      expect(
        valCols.containsAll([
          'reference_date',
          'input_values_json',
          'evidence_refs_json',
          'is_reevaluation',
        ]),
        isTrue,
      );

      if (expectedInspectionId != null) {
        final rows = await (db.select(
          db.inspections,
        )..where((t) => t.id.equals(expectedInspectionId))).get();
        expect(rows, hasLength(1));
      }
    }

    test('v1 -> v5 direct upgrade creates all tables, v3/v4/v5 columns & preserves v1 rows', () async {
      final tempDir = await Directory.systemTemp.createTemp('packsure_v1_v5_');
      addTearDown(() => tempDir.delete(recursive: true));
      final dbFile = File('${tempDir.path}/v1_to_v5.sqlite');

      final raw = raw_sqlite.sqlite3.open(dbFile.path);
      raw.execute('''
        CREATE TABLE users (id TEXT PRIMARY KEY, email TEXT UNIQUE, phone TEXT UNIQUE, full_name TEXT NOT NULL, preferred_language TEXT NOT NULL DEFAULT 'en', is_demo_user INTEGER NOT NULL DEFAULT 1, is_active INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL, updated_at TEXT NOT NULL);
        CREATE TABLE local_roles (id TEXT PRIMARY KEY, user_id TEXT NOT NULL, role TEXT NOT NULL, is_demo_role INTEGER NOT NULL DEFAULT 1, assigned_at TEXT NOT NULL);
        CREATE TABLE complaints (id TEXT PRIMARY KEY, complaint_code TEXT NOT NULL UNIQUE, customer_id TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, store_location TEXT NOT NULL, reason TEXT NOT NULL, description TEXT NOT NULL, current_status TEXT NOT NULL DEFAULT 'SUBMITTED', priority TEXT NOT NULL DEFAULT 'MEDIUM', converted_inspection_id TEXT, created_at TEXT NOT NULL);
        CREATE TABLE inspections (id TEXT PRIMARY KEY, inspection_code TEXT NOT NULL UNIQUE, inspector_id TEXT NOT NULL, offline_client_uuid TEXT NOT NULL UNIQUE, product_name TEXT NOT NULL, category TEXT NOT NULL, package_type TEXT NOT NULL, sale_channel TEXT NOT NULL DEFAULT 'RETAIL', reference_date TEXT NOT NULL, overall_status TEXT NOT NULL DEFAULT 'DRAFT', sync_state TEXT NOT NULL DEFAULT 'LOCAL_ONLY', created_at TEXT NOT NULL);
        CREATE TABLE seller_label_checks (id TEXT PRIMARY KEY, seller_id TEXT NOT NULL, check_type TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, preliminary_score REAL, findings_json TEXT NOT NULL, disclaimer_acknowledged INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL);
        CREATE TABLE offline_sync_queue (id TEXT PRIMARY KEY, idempotency_key TEXT NOT NULL UNIQUE, user_id TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, payload_json TEXT NOT NULL, sync_status TEXT NOT NULL DEFAULT 'PENDING', retry_count INTEGER NOT NULL DEFAULT 0, local_created_at TEXT NOT NULL);
        CREATE TABLE audit_logs (id TEXT PRIMARY KEY, actor_id TEXT NOT NULL, actor_role TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, action TEXT NOT NULL, note TEXT, created_at TEXT NOT NULL);
        INSERT INTO users VALUES ('u1', NULL, NULL, 'V1 Inspector', 'en', 1, 1, 1767225600, 1767225600);
        INSERT INTO inspections VALUES ('insp-v1', 'INS-V1', 'u1', 'uuid-v1', 'V1 Biscuit', 'Biscuits', 'Pouch', 'RETAIL', '2026-01-01', 'DRAFT', 'LOCAL_ONLY', 1767225600);
        PRAGMA user_version = 1;
      ''');
      raw.close();

      final db = AppDatabase(NativeDatabase(dbFile));
      addTearDown(db.close);
      await verifyV5SchemaAndRows(db, expectedInspectionId: 'insp-v1');
    });

    test('v2 -> v5, v3 -> v5, and v4 -> v5 direct upgrades preserve rows and add v5 columns', () async {
      for (final fromVer in [2, 3, 4]) {
        final tempDir = await Directory.systemTemp.createTemp(
          'packsure_v${fromVer}_v5_',
        );
        addTearDown(() => tempDir.delete(recursive: true));
        final dbFile = File('${tempDir.path}/v${fromVer}_to_v5.sqlite');

        final raw = raw_sqlite.sqlite3.open(dbFile.path);
        raw.execute('''
          CREATE TABLE users (id TEXT PRIMARY KEY, email TEXT UNIQUE, phone TEXT UNIQUE, full_name TEXT NOT NULL, pin_hash TEXT, preferred_language TEXT NOT NULL DEFAULT 'en', is_demo_user INTEGER NOT NULL DEFAULT 1, is_active INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL, updated_at TEXT NOT NULL);
          CREATE TABLE local_roles (id TEXT PRIMARY KEY, user_id TEXT NOT NULL, role TEXT NOT NULL, is_demo_role INTEGER NOT NULL DEFAULT 1, assigned_at TEXT NOT NULL);
          CREATE TABLE manufacturers (id TEXT PRIMARY KEY, legal_name TEXT NOT NULL, address TEXT, customer_care_contact TEXT, country_of_origin TEXT, verified_offense_count INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
          CREATE TABLE products (id TEXT PRIMARY KEY, manufacturer_id TEXT, gtin_barcode TEXT UNIQUE, product_name TEXT NOT NULL, category TEXT NOT NULL, declared_net_qty_value REAL, declared_net_qty_unit TEXT, declared_mrp REAL, unit_sale_price_text TEXT, is_sample_record INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL);
          CREATE TABLE packages (id TEXT PRIMARY KEY, product_id TEXT NOT NULL, package_type TEXT NOT NULL, sale_channel TEXT NOT NULL DEFAULT 'RETAIL', is_wholesale INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
          CREATE TABLE legal_rule_sources (id TEXT PRIMARY KEY, source_title TEXT NOT NULL, authority TEXT NOT NULL, gazette_notification_no TEXT, official_url TEXT NOT NULL, published_date TEXT, retrieved_at TEXT NOT NULL);
          CREATE TABLE legal_rules (id TEXT PRIMARY KEY, rule_code TEXT NOT NULL UNIQUE, act_or_rule_name TEXT NOT NULL, clause_reference TEXT NOT NULL, required_declaration_field TEXT NOT NULL, created_at TEXT NOT NULL);
          CREATE TABLE legal_rule_versions (id TEXT PRIMARY KEY, legal_rule_id TEXT NOT NULL, source_id TEXT, version_tag TEXT NOT NULL, requirement_text TEXT NOT NULL, applicability_conditions_json TEXT NOT NULL DEFAULT '{}', exemptions_json TEXT NOT NULL DEFAULT '{}', effective_from TEXT NOT NULL, effective_to TEXT, verification_status TEXT NOT NULL, approval_status TEXT NOT NULL DEFAULT 'DRAFT', sha256_hash TEXT NOT NULL, created_at TEXT NOT NULL);
          CREATE TABLE complaints (id TEXT PRIMARY KEY, complaint_code TEXT NOT NULL UNIQUE, customer_id TEXT NOT NULL, assigned_inspector_id TEXT, product_id TEXT, product_name TEXT NOT NULL, category TEXT NOT NULL, store_location TEXT NOT NULL, geo_lat REAL, geo_lng REAL, reason TEXT NOT NULL, description TEXT NOT NULL, evidence_image_rel_path TEXT, current_status TEXT NOT NULL DEFAULT 'SUBMITTED', priority TEXT NOT NULL DEFAULT 'MEDIUM', converted_inspection_id TEXT, created_at TEXT NOT NULL, updated_at TEXT NOT NULL DEFAULT '');
          CREATE TABLE complaint_status_history (id TEXT PRIMARY KEY, complaint_id TEXT NOT NULL, from_status TEXT, to_status TEXT NOT NULL, changed_by_user_id TEXT NOT NULL, note TEXT, changed_at TEXT NOT NULL);
          CREATE TABLE inspections (id TEXT PRIMARY KEY, inspection_code TEXT NOT NULL UNIQUE, inspector_id TEXT NOT NULL, package_id TEXT, source_complaint_id TEXT, offline_client_uuid TEXT NOT NULL UNIQUE, product_name TEXT NOT NULL, category TEXT NOT NULL, package_type TEXT NOT NULL, sale_channel TEXT NOT NULL DEFAULT 'RETAIL', reference_date TEXT NOT NULL, overall_status TEXT NOT NULL DEFAULT 'DRAFT', risk_score REAL, sync_state TEXT NOT NULL DEFAULT 'LOCAL_ONLY', created_at TEXT NOT NULL, finalized_at TEXT);
          CREATE TABLE inspection_images (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, panel_type TEXT NOT NULL, local_file_path TEXT NOT NULL, file_size_bytes INTEGER NOT NULL, iqa_status TEXT NOT NULL, blur_score REAL, glare_pct REAL, luminance_mean REAL, captured_at TEXT NOT NULL);
          CREATE TABLE ocr_extractions (id TEXT PRIMARY KEY, inspection_image_id TEXT NOT NULL, engine_name TEXT NOT NULL, raw_payload_json TEXT NOT NULL, mean_confidence REAL, processing_ms INTEGER, extracted_at TEXT NOT NULL);
          CREATE TABLE extracted_declarations (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, ocr_extraction_id TEXT, ${fromVer >= 3 ? 'source_image_id TEXT,' : ''} field_key TEXT NOT NULL, extracted_value TEXT NOT NULL, corrected_value TEXT, confidence REAL NOT NULL, ${fromVer >= 3 ? "ocr_confidence REAL, field_extraction_confidence REAL, extraction_status TEXT NOT NULL DEFAULT 'MANUAL_REVIEW_REQUIRED', script_code TEXT," : ''} bbox_json TEXT NOT NULL, origin_tier TEXT NOT NULL DEFAULT 'AI_SUGGESTION', updated_at TEXT NOT NULL);
          CREATE TABLE inspection_snapshots (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL UNIQUE, resolved_rule_bundle_version TEXT NOT NULL, rule_snapshot_json TEXT NOT NULL, ocr_snapshot_json TEXT NOT NULL, sha256_hash TEXT NOT NULL, created_at TEXT NOT NULL);
          CREATE TABLE validation_results (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, legal_rule_version_id TEXT NOT NULL, declaration_id TEXT, status TEXT NOT NULL, explanation TEXT NOT NULL, evaluated_at TEXT NOT NULL);
          CREATE TABLE violations (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, validation_result_id TEXT NOT NULL, rule_clause TEXT NOT NULL, severity TEXT NOT NULL, confirmation_status TEXT NOT NULL DEFAULT 'POTENTIAL', created_at TEXT NOT NULL);
          CREATE TABLE inspector_reviews (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, violation_id TEXT, inspector_id TEXT NOT NULL, decision TEXT NOT NULL, previous_status TEXT NOT NULL, new_status TEXT NOT NULL, rationale TEXT NOT NULL, reviewed_at TEXT NOT NULL);
          CREATE TABLE weight_verifications (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, declared_qty_value REAL NOT NULL, declared_qty_unit TEXT NOT NULL, measured_weight_value REAL NOT NULL, measured_weight_unit TEXT NOT NULL, scale_identifier TEXT NOT NULL, evidence_image_rel_path TEXT, measured_at TEXT NOT NULL);
          CREATE TABLE seller_label_checks (id TEXT PRIMARY KEY, seller_id TEXT NOT NULL, check_type TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, preliminary_score REAL, findings_json TEXT NOT NULL, disclaimer_acknowledged INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL);
          CREATE TABLE offline_sync_queue (id TEXT PRIMARY KEY, idempotency_key TEXT NOT NULL UNIQUE, user_id TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, payload_json TEXT NOT NULL, sync_status TEXT NOT NULL DEFAULT 'PENDING', retry_count INTEGER NOT NULL DEFAULT 0, local_created_at TEXT NOT NULL);
          CREATE TABLE audit_logs (id TEXT PRIMARY KEY, actor_id TEXT NOT NULL, actor_role TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, action TEXT NOT NULL, previous_state_json TEXT, new_state_json TEXT, note TEXT, created_at TEXT NOT NULL);
          CREATE TABLE report_records (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, ${fromVer >= 4 ? 'snapshot_id TEXT,' : ''} generated_by TEXT NOT NULL, local_pdf_path TEXT NOT NULL, snapshot_sha256 TEXT NOT NULL, ${fromVer >= 4 ? "pdf_sha256 TEXT, file_size_bytes INTEGER, report_status TEXT NOT NULL DEFAULT 'FINALIZED'," : ''} generated_at TEXT NOT NULL);
          INSERT INTO users VALUES ('u$fromVer', NULL, NULL, 'User $fromVer', NULL, 'en', 1, 1, 1767225600, 1767225600);
          INSERT INTO inspections VALUES ('insp-v$fromVer', 'INS-V$fromVer', 'u$fromVer', NULL, NULL, 'uuid-v$fromVer', 'Product $fromVer', 'Biscuits', 'Pouch', 'RETAIL', '2026-01-01', 'DRAFT', NULL, 'LOCAL_ONLY', 1767225600, NULL);
          PRAGMA user_version = $fromVer;
        ''');
        raw.close();

        final db = AppDatabase(NativeDatabase(dbFile));
        try {
          await verifyV5SchemaAndRows(
            db,
            expectedInspectionId: 'insp-v$fromVer',
          );
        } finally {
          await db.close();
        }
      }
    });

    test(
      'fresh v5 creation & Seller/Inspector isolation + guarded rules audit',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        await verifyV5SchemaAndRows(db);

        final beforeInsp = (await db.select(db.inspections).get()).length;
        final beforeVal = (await db.select(db.validationResults).get()).length;
        final beforeRev = (await db.select(db.inspectorReviews).get()).length;

        await SellerCheckRepository(db).saveCheck(
          sellerId: 'demo-seller-1',
          checkType: 'PRE_PRINT',
          productName: 'Audit Isolation Pack',
          category: 'Snacks',
          preliminaryScore: 90.0,
          findings: const [
            {'ruleId': 'LM-R6-1C', 'status': 'COMPLIANT'},
          ],
        );

        expect((await db.select(db.inspections).get()).length, beforeInsp);
        expect((await db.select(db.validationResults).get()).length, beforeVal);
        expect((await db.select(db.inspectorReviews).get()).length, beforeRev);

        const engine = LegalRuleEngineService();
        final eval = engine.evaluateInspection(
          input: const LegalValidationInput(
            inspectionId: 'audit-guard',
            referenceDate: '2026-10-01',
            productName: 'Audit Pan Masala',
            productCategory: 'Pan Masala',
            packageType: 'Pre-packed Retail Pouch',
            saleChannel: 'ONLINE',
            isImported: true,
            declaredNetQtyValue: 5.0,
            declaredNetQtyUnit: 'g',
          ),
        );

        const guardedIds = {
          'LM-R6-1DA',
          'LM-R26-E',
          'LM-R6-10A',
          'LM-AEO-26',
          'LM-R6-4AD',
          'LM-R5-SCH2-EXP',
          'LM-DEMO-SAMPLE',
        };
        for (final id in guardedIds) {
          final r = eval.results.firstWhere((e) => e.ruleId == id);
          expect(r.executed, isFalse, reason: '$id must stay inactive');
          expect(r.status, isNot(LegalValidationStatus.potentialNonCompliance));
        }
      },
    );
  });
}
