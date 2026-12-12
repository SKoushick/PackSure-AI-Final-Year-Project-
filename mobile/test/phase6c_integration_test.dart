import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:packsure_ai/core/database/app_database.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_engine_service.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_models.dart';
import 'package:packsure_ai/core/repositories/packsure_repositories.dart';
import 'package:packsure_ai/core/storage/app_file_storage.dart';
import 'package:packsure_ai/features/ocr/domain/ocr_models.dart';
import 'package:packsure_ai/features/reports/domain/inspection_pdf_generator.dart';
import 'package:packsure_ai/features/seller/presentation/seller_shell.dart';
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

void main() {
  group('Phase 6C Inspector, Seller, PDF & Persistence Integration', () {
    test('persists engine ValidationResults, historical re-evaluation, OCR orig+corrected & PDF', () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'packsure_phase6c_',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final storage = AppFileStorage(overrideRoot: tempDir);
      final inspRepo = InspectionRepository(db, storage);
      final ocrRepo = OcrRepository(db);
      final reportRepo = ReportRepository(db, storage);
      const engine = LegalRuleEngineService();
      final generator = InspectionPdfGenerator(
        assetDirOverride: 'assets/fonts',
      );

      final inspId = await inspRepo.createDraftInspection(
        inspectorId: 'demo-inspector-1',
        productName: 'Phase 6C Test Tea',
        category: 'Beverages',
        packageType: 'Pre-packed Retail Pouch',
        saleChannel: 'RETAIL',
      );

      await ocrRepo.saveCandidateDeclarations(
        inspectionId: inspId,
        extractionIdByImageId: const {},
        candidates: const [
          CandidateDeclaration(
            fieldKey: 'manufacturer',
            extractedValue: 'TeaCraft India Pvt. Ltd., Kolkata - 700001',
            sourceImageId: null,
            ocrConfidence: 93.0,
            fieldExtractionConfidence: 90.0,
            status: ExtractionStatus.highConfidence,
            scriptCode: 'LATIN',
          ),
          CandidateDeclaration(
            fieldKey: 'net_qty',
            extractedValue: '100 gm',
            sourceImageId: null,
            ocrConfidence: 60.0, // low confidence -> corrected below
            fieldExtractionConfidence: 94.0,
            status: ExtractionStatus.lowConfidence,
            scriptCode: 'LATIN',
          ),
        ],
      );

      final decls = await ocrRepo.getDeclarationsForInspection(inspId);
      final qtyDecl = decls.firstWhere((d) => d.fieldKey == 'net_qty');
      await ocrRepo.updateDeclarationValue(
        declarationId: qtyDecl.id,
        correctedValue: '100 g',
        originTier: 'USER_CORRECTION',
      );
      final updatedDecls = await ocrRepo.getDeclarationsForInspection(inspId);

      final input = LegalValidationInput(
        inspectionId: inspId,
        referenceDate: '2026-06-01',
        productName: 'Phase 6C Test Tea',
        productCategory: 'Beverages',
        packageType: 'Pre-packed Retail Pouch',
        saleChannel: 'RETAIL',
        declaredNetQtyValue: 100.0,
        declaredNetQtyUnit: 'g',
        declarations: updatedDecls
            .map(
              (d) => LegalEvidenceReference(
                declarationId: d.id,
                fieldKey: d.fieldKey,
                extractedValue: d.extractedValue,
                correctedValue: d.correctedValue,
                ocrConfidence: d.ocrConfidence,
                originTier: d.originTier,
                extractionStatus: d.extractionStatus,
                scriptCode: d.scriptCode,
              ),
            )
            .toList(),
      );

      final eval = engine.evaluateInspection(input: input);
      await inspRepo.saveEngineValidationResults(
        inspectionId: inspId,
        evaluation: eval,
      );

      // Re-evaluation must preserve original rows and add isReevaluation = true rows
      await inspRepo.saveEngineValidationResults(
        inspectionId: inspId,
        evaluation: eval,
        isReevaluation: true,
      );

      final allRows = await (db.select(
        db.validationResults,
      )..where((t) => t.inspectionId.equals(inspId))).get();
      expect(
        allRows.where((r) => !r.isReevaluation),
        hasLength(eval.results.length),
      );
      expect(
        allRows.where((r) => r.isReevaluation),
        hasLength(eval.results.length),
      );

      final qtyRow = allRows.firstWhere(
        (r) => !r.isReevaluation && r.legalRuleVersionId == 'LM-R6-1C-v2022.1',
      );
      expect(qtyRow.status, 'COMPLIANT');
      expect(qtyRow.referenceDate, '2026-06-01');
      expect(qtyRow.evidenceRefsJson, contains('100 gm')); // original preserved
      expect(qtyRow.evidenceRefsJson, contains('100 g')); // corrected preserved

      // Pending & conflicting rules remain guarded
      final conflictRow = allRows.firstWhere(
        (r) => !r.isReevaluation && r.legalRuleVersionId == 'LM-R6-4AD-v2026.0',
      );
      expect(conflictRow.status, 'UNABLE_TO_VERIFY');

      // Finalize & generate PDF + regenerate preserving hash history
      await inspRepo.finalizeInspection(
        inspectionId: inspId,
        inspectorId: 'demo-inspector-1',
        finalStatus: 'MANUAL_REVIEW_REQUIRED',
        ruleBundleVersion: 'v2026.06-VERIFIED-GUARDED',
        ruleSnapshot: const [],
        ocrSnapshot: const [],
      );

      final pdf1 = await reportRepo.generatePdfReport(
        inspectionId: inspId,
        generatedBy: 'demo-inspector-1',
        generator: generator,
      );
      final pdf2 = await reportRepo.generatePdfReport(
        inspectionId: inspId,
        generatedBy: 'demo-inspector-1',
        generator: generator,
        reportStatus: 'REGENERATED',
      );

      expect((await reportRepo.verifyReportFile(pdf1)).validPdfHeader, isTrue);
      expect((await reportRepo.verifyReportFile(pdf2)).validPdfHeader, isTrue);
      expect(pdf1.pdfSha256, isNotNull);
      expect(pdf2.pdfSha256, isNotNull);
    });

    testWidgets(
      'SellerShell uses LegalRuleEngineService, separates Online vs Retail, and keeps Seller checks isolated from Inspections',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [appDatabaseProvider.overrideWithValue(db)],
            child: const MaterialApp(home: SellerShell()),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.textContaining('Preliminary Assistance Only'),
          findsOneWidget,
        );

        await tester.tap(find.text('Run Pre-Print Label Check'));
        await tester.pumpAndSettle();

        // Switch to Online Listing channel and run check
        await tester.tap(find.text('Online Listing'));
        await tester.pumpAndSettle();
        final btn = find.text('Validate & Save Locally');
        await tester.scrollUntilVisible(
          btn,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(btn);
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.textContaining('Preliminary Score:'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.textContaining('Preliminary Score:'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.textContaining('LM-R6-10: COMPLIANT'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.textContaining('LM-R6-10: COMPLIANT'), findsOneWidget);

        final sellerChecks = await SellerCheckRepository(db).listChecks();
        expect(sellerChecks.length, greaterThanOrEqualTo(2));
        expect(sellerChecks.first.checkType, 'ONLINE_LISTING');
        expect(sellerChecks.first.disclaimerAcknowledged, isTrue);

        // Verify Seller check did NOT create any Inspector Inspection record
        final inspections = await db.select(db.inspections).get();
        expect(
          inspections.where(
            (i) => i.productName == 'Golden Crunch Digestive Biscuits',
          ),
          isEmpty,
        );
      },
    );

    test('production Inspector and Seller files do not import legacy local_validation_helpers', () async {
      final inspFile = File(
        'lib/features/inspector/presentation/inspection_flow_screen.dart',
      );
      final sellerFile = File(
        'lib/features/seller/presentation/seller_shell.dart',
      );
      expect(
        await inspFile.readAsString(),
        isNot(contains('local_validation_helpers.dart')),
      );
      expect(
        await sellerFile.readAsString(),
        isNot(contains('local_validation_helpers.dart')),
      );
    });

    test(
      'migrates cleanly from v4 to v5 preserving validation_results',
      () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'packsure_v4_v5_',
        );
        addTearDown(() => tempDir.delete(recursive: true));
        final dbFile = File('${tempDir.path}/v4_upgrade.sqlite');

        final raw = raw_sqlite.sqlite3.open(dbFile.path);
        raw.execute('''
        CREATE TABLE users (id TEXT PRIMARY KEY, role TEXT NOT NULL, display_name TEXT NOT NULL, email TEXT, phone TEXT, pin_hash TEXT, is_demo INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL);
        CREATE TABLE local_roles (id TEXT PRIMARY KEY, role_name TEXT NOT NULL UNIQUE, description TEXT NOT NULL, is_local_demo_only INTEGER NOT NULL DEFAULT 1);
        CREATE TABLE manufacturers (id TEXT PRIMARY KEY, legal_name TEXT NOT NULL, address TEXT, customer_care_contact TEXT, country_of_origin TEXT, verified_offense_count INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
        CREATE TABLE products (id TEXT PRIMARY KEY, manufacturer_id TEXT, gtin_barcode TEXT UNIQUE, product_name TEXT NOT NULL, category TEXT NOT NULL, declared_net_qty_value REAL, declared_net_qty_unit TEXT, declared_mrp REAL, unit_sale_price_text TEXT, is_sample_record INTEGER NOT NULL DEFAULT 1, created_at TEXT NOT NULL);
        CREATE TABLE packages (id TEXT PRIMARY KEY, product_id TEXT NOT NULL, package_type TEXT NOT NULL, sale_channel TEXT NOT NULL DEFAULT 'RETAIL', is_wholesale INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
        CREATE TABLE legal_rule_sources (id TEXT PRIMARY KEY, source_title TEXT NOT NULL, gazette_ref TEXT, official_url TEXT NOT NULL, published_date TEXT, verification_status TEXT NOT NULL);
        CREATE TABLE legal_rules (id TEXT PRIMARY KEY, rule_code TEXT NOT NULL UNIQUE, act_name TEXT NOT NULL, rule_clause TEXT NOT NULL, title TEXT NOT NULL, description TEXT NOT NULL);
        CREATE TABLE legal_rule_versions (id TEXT PRIMARY KEY, legal_rule_id TEXT NOT NULL, source_id TEXT, version_tag TEXT NOT NULL, effective_from TEXT NOT NULL, effective_to TEXT, verification_status TEXT NOT NULL, approval_status TEXT NOT NULL, rule_definition_json TEXT NOT NULL, sha256_hash TEXT NOT NULL, created_at TEXT NOT NULL);
        CREATE TABLE complaints (id TEXT PRIMARY KEY, complaint_code TEXT NOT NULL UNIQUE, customer_id TEXT NOT NULL, assigned_inspector_id TEXT, product_id TEXT, product_name TEXT NOT NULL, category TEXT NOT NULL, store_location TEXT NOT NULL, geo_lat REAL, geo_lng REAL, reason TEXT NOT NULL, description TEXT NOT NULL, evidence_image_rel_path TEXT, current_status TEXT NOT NULL DEFAULT 'SUBMITTED', priority TEXT NOT NULL DEFAULT 'MEDIUM', converted_inspection_id TEXT, created_at TEXT NOT NULL, updated_at TEXT NOT NULL DEFAULT '');
        CREATE TABLE complaint_status_history (id TEXT PRIMARY KEY, complaint_id TEXT NOT NULL, from_status TEXT, to_status TEXT NOT NULL, changed_by_user_id TEXT NOT NULL, note TEXT, changed_at TEXT NOT NULL);
        CREATE TABLE inspections (id TEXT PRIMARY KEY, inspection_code TEXT NOT NULL UNIQUE, inspector_id TEXT NOT NULL, package_id TEXT, source_complaint_id TEXT, offline_client_uuid TEXT NOT NULL UNIQUE, product_name TEXT NOT NULL, category TEXT NOT NULL, package_type TEXT NOT NULL, sale_channel TEXT NOT NULL DEFAULT 'RETAIL', reference_date TEXT NOT NULL, overall_status TEXT NOT NULL DEFAULT 'DRAFT', risk_score REAL, sync_status TEXT NOT NULL DEFAULT 'LOCAL_ONLY', created_at TEXT NOT NULL, finalized_at TEXT);
        CREATE TABLE inspection_images (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, panel_type TEXT NOT NULL, local_file_path TEXT NOT NULL, file_size_bytes INTEGER NOT NULL, iqa_status TEXT NOT NULL, blur_score REAL, glare_pct REAL, luminance_mean REAL, captured_at TEXT NOT NULL);
        CREATE TABLE ocr_extractions (id TEXT PRIMARY KEY, inspection_image_id TEXT NOT NULL, engine_name TEXT NOT NULL, raw_payload_json TEXT NOT NULL, mean_confidence REAL, processing_ms INTEGER, extracted_at TEXT NOT NULL);
        CREATE TABLE extracted_declarations (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, ocr_extraction_id TEXT, source_image_id TEXT, field_key TEXT NOT NULL, extracted_value TEXT NOT NULL, corrected_value TEXT, confidence REAL NOT NULL, ocr_confidence REAL, field_extraction_confidence REAL, extraction_status TEXT NOT NULL DEFAULT 'MANUAL_REVIEW_REQUIRED', script_code TEXT, bbox_json TEXT NOT NULL, origin_tier TEXT NOT NULL DEFAULT 'AI_SUGGESTION', updated_at TEXT NOT NULL);
        CREATE TABLE inspection_snapshots (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL UNIQUE, resolved_rule_bundle_version TEXT NOT NULL, rule_snapshot_json TEXT NOT NULL, ocr_snapshot_json TEXT NOT NULL, sha256_hash TEXT NOT NULL, created_at TEXT NOT NULL);
        CREATE TABLE validation_results (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, legal_rule_version_id TEXT NOT NULL, declaration_id TEXT, status TEXT NOT NULL, explanation TEXT NOT NULL, evaluated_at TEXT NOT NULL);
        CREATE TABLE violations (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, validation_result_id TEXT NOT NULL, rule_clause TEXT NOT NULL, severity TEXT NOT NULL, confirmation_status TEXT NOT NULL DEFAULT 'POTENTIAL', created_at TEXT NOT NULL);
        CREATE TABLE inspector_reviews (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, violation_id TEXT, inspector_id TEXT NOT NULL, decision TEXT NOT NULL, previous_status TEXT NOT NULL, new_status TEXT NOT NULL, rationale TEXT NOT NULL, reviewed_at TEXT NOT NULL);
        CREATE TABLE weight_verifications (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, declared_qty_value REAL NOT NULL, declared_qty_unit TEXT NOT NULL, measured_weight_value REAL NOT NULL, measured_weight_unit TEXT NOT NULL, scale_identifier TEXT, measured_at TEXT NOT NULL);
        CREATE TABLE seller_label_checks (id TEXT PRIMARY KEY, seller_id TEXT NOT NULL, check_type TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, input_declarations_json TEXT NOT NULL, preliminary_score REAL NOT NULL, issues_json TEXT NOT NULL, is_official_certification INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
        CREATE TABLE offline_sync_queue (id TEXT PRIMARY KEY, idempotency_key TEXT NOT NULL UNIQUE, user_id TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, payload_json TEXT NOT NULL, sync_state TEXT NOT NULL DEFAULT 'PENDING', retry_count INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
        CREATE TABLE audit_logs (id TEXT PRIMARY KEY, actor_id TEXT NOT NULL, actor_role TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, action TEXT NOT NULL, previous_state_json TEXT, new_state_json TEXT, note TEXT, created_at TEXT NOT NULL);
        CREATE TABLE report_records (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, snapshot_id TEXT, generated_by TEXT NOT NULL, local_pdf_path TEXT NOT NULL, snapshot_sha256 TEXT NOT NULL, pdf_sha256 TEXT, file_size_bytes INTEGER, report_status TEXT NOT NULL DEFAULT 'FINALIZED', generated_at TEXT NOT NULL);
        PRAGMA user_version = 4;
      ''');
        raw.close();

        final upgraded = AppDatabase(NativeDatabase(dbFile));
        addTearDown(upgraded.close);

        final cols = await upgraded
            .customSelect("PRAGMA table_info('validation_results')")
            .get();
        final colNames = cols.map((c) => c.read<String>('name')).toSet();
        expect(
          colNames.containsAll([
            'reference_date',
            'input_values_json',
            'evidence_refs_json',
            'is_reevaluation',
          ]),
          isTrue,
        );
      },
    );
  });
}
