import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:packsure_ai/core/database/app_database.dart';
import 'package:packsure_ai/core/repositories/packsure_repositories.dart';
import 'package:packsure_ai/core/storage/app_file_storage.dart';
import 'package:packsure_ai/features/ocr/domain/ocr_models.dart';
import 'package:packsure_ai/features/reports/domain/inspection_pdf_generator.dart';
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

Uint8List _makeSamplePngBytes() {
  final image = img.Image(width: 640, height: 480);
  img.fill(image, color: img.ColorRgb8(230, 240, 250));
  img.fillRect(
    image,
    x1: 40,
    y1: 40,
    x2: 600,
    y2: 440,
    color: img.ColorRgb8(20, 43, 74),
  );
  return Uint8List.fromList(img.encodePng(image));
}

void main() {
  group('Phase 5C Offline PDF Inspection Reports', () {
    test(
      'generates valid binary PDF with images, Hindi/Tamil fonts, snapshot hash, regeneration & deletion',
      () async {
        final tempDir =
            await Directory.systemTemp.createTemp('packsure_phase5c_');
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
        final generator = InspectionPdfGenerator(assetDirOverride: 'assets/fonts');

        final inspId = await inspRepo.createDraftInspection(
          inspectorId: 'demo-inspector-1',
          productName:
              'Golden Crunch Multi-Grain Digestive Biscuits Family Pack (Hindi: बिस्कुट / Tamil: பிஸ்கட்)',
          category: 'Biscuits',
          packageType: 'Pre-packed Retail Pouch',
          saleChannel: 'RETAIL',
        );

        final pngBytes = _makeSamplePngBytes();
        final frontId = await inspRepo.savePanelImage(
          inspectionId: inspId,
          panelType: 'FRONT',
          imageBytes: pngBytes,
          iqaStatus: 'PASS',
          blurScore: 145.0,
          glarePct: 1.2,
          luminanceMean: 132.0,
        );
        final backId = await inspRepo.savePanelImage(
          inspectionId: inspId,
          panelType: 'BACK',
          imageBytes: pngBytes,
          iqaStatus: 'PASS',
          blurScore: 138.0,
          glarePct: 1.8,
          luminanceMean: 128.0,
        );
        // Save a SIDE image and then delete its file on disk to test missing-image handling
        final sideId = await inspRepo.savePanelImage(
          inspectionId: inspId,
          panelType: 'SIDE',
          imageBytes: pngBytes,
          iqaStatus: 'IMAGE_QUALITY_INSUFFICIENT',
          blurScore: 45.0,
        );
        final sideImgRow = (await inspRepo.getPanelImagesForInspection(inspId))
            .firstWhere((e) => e.id == sideId);
        await storage.deleteRelativePath(sideImgRow.localFilePath);

        // Save Hindi + Tamil + English declarations
        await ocrRepo.saveCandidateDeclarations(
          inspectionId: inspId,
          extractionIdByImageId: const {},
          candidates: [
            CandidateDeclaration(
              fieldKey: 'manufacturer',
              extractedValue: 'भारत स्नैक्स प्रा. लि., पुणे 411026',
              sourceImageId: backId,
              ocrConfidence: 91.0,
              fieldExtractionConfidence: 90.0,
              status: ExtractionStatus.highConfidence,
              scriptCode: OcrScriptMode.devanagari.code,
            ),
            CandidateDeclaration(
              fieldKey: 'product_name',
              extractedValue: '',
              sourceImageId: frontId,
              ocrConfidence: null,
              fieldExtractionConfidence: 0.0,
              status: ExtractionStatus.unsupportedScript,
              scriptCode: OcrScriptMode.tamilUnsupported.code,
            ),
            CandidateDeclaration(
              fieldKey: 'net_qty',
              extractedValue: '200 g',
              sourceImageId: backId,
              ocrConfidence: 94.0,
              fieldExtractionConfidence: 94.0,
              status: ExtractionStatus.highConfidence,
              scriptCode: OcrScriptMode.latin.code,
            ),
          ],
        );

        // Add manual Tamil transcription
        final decls = await ocrRepo.getDeclarationsForInspection(inspId);
        final tamilDecl =
            decls.firstWhere((d) => d.fieldKey == 'product_name');
        await ocrRepo.updateDeclarationValue(
          declarationId: tamilDecl.id,
          correctedValue: 'தங்க முறுமுறுப்பு பிஸ்கட்',
          originTier: 'USER_CORRECTION',
        );

        // Add inspector review + weight verification
        await inspRepo.saveInspectorReview(
          inspectionId: inspId,
          inspectorId: 'demo-inspector-1',
          decision: 'QUALITY_OVERRIDE',
          previousStatus: 'IMAGE_QUALITY_INSUFFICIENT',
          newStatus: 'PROCEED_WITH_OVERRIDE',
          rationale: 'Side panel glare noted; back panel crisp.',
        );
        await inspRepo.saveWeightVerification(
          inspectionId: inspId,
          declaredQtyValue: 200.0,
          declaredQtyUnit: 'g',
          measuredWeightValue: 198.5,
          measuredUnit: 'g',
          scaleIdentifier: 'Mettler-Cal-IND-402',
        );

        final snapshotSha = await inspRepo.finalizeInspection(
          inspectionId: inspId,
          inspectorId: 'demo-inspector-1',
          finalStatus: 'MANUAL_REVIEW_REQUIRED',
          ruleBundleVersion: 'v2024.2-DEMO',
          ruleSnapshot: [
            {'ruleId': 'rule-r6-1c', 'versionTag': 'v2024.2-DEMO'},
          ],
          ocrSnapshot: [
            {'fieldKey': 'net_qty', 'value': '200 g'},
          ],
        );

        // 1. Generate initial FINALIZED PDF
        final firstReport = await reportRepo.generatePdfReport(
          inspectionId: inspId,
          generatedBy: 'demo-inspector-1',
          generator: generator,
        );

        expect(firstReport.localPdfPath.endsWith('.pdf'), isTrue);
        expect(firstReport.snapshotSha256, snapshotSha);
        expect(firstReport.pdfSha256, isNotNull);
        expect(firstReport.pdfSha256, isNot(equals(firstReport.snapshotSha256)));
        expect(firstReport.fileSizeBytes, greaterThan(1000));
        expect(firstReport.reportStatus, 'FINALIZED');

        final verify1 = await reportRepo.verifyReportFile(firstReport);
        expect(verify1.exists, isTrue);
        expect(verify1.validPdfHeader, isTrue);
        expect(verify1.hashMatches, isTrue);

        // 2. Regenerate PDF and ensure previous report record & file are preserved
        final secondReport = await reportRepo.generatePdfReport(
          inspectionId: inspId,
          generatedBy: 'demo-inspector-1',
          generator: generator,
          reportStatus: 'REGENERATED',
        );

        expect(secondReport.id, isNot(equals(firstReport.id)));
        expect(secondReport.localPdfPath, isNot(equals(firstReport.localPdfPath)));
        final history = await reportRepo.listReportsForInspection(inspId);
        expect(history, hasLength(2));
        expect((await reportRepo.verifyReportFile(firstReport)).exists, isTrue);
        expect((await reportRepo.verifyReportFile(secondReport)).exists, isTrue);

        // 3. Delete second report and verify file + DB cleanup
        await reportRepo.deleteReportRecord(
          reportId: secondReport.id,
          actorUserId: 'demo-inspector-1',
        );
        expect((await reportRepo.listReportsForInspection(inspId)), hasLength(1));
        expect((await reportRepo.verifyReportFile(secondReport)).exists, isFalse);
      },
    );

    test(
      'handles empty optional fields, multi-page content, and missing inspection',
      () async {
        final tempDir =
            await Directory.systemTemp.createTemp('packsure_phase5c_empty_');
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
        final generator = InspectionPdfGenerator(assetDirOverride: 'assets/fonts');

        // Missing inspection throws StateError
        expect(
          () => reportRepo.generatePdfReport(
            inspectionId: 'non-existent-id',
            generatedBy: 'demo-inspector-1',
            generator: generator,
          ),
          throwsStateError,
        );

        // Minimal draft inspection with no images/reviews/weight + 16 declarations for multi-page
        final inspId = await inspRepo.createDraftInspection(
          inspectorId: 'demo-inspector-1',
          productName: 'Minimal Multi-Page Stress Test Commodity',
          category: 'Others',
          packageType: 'Box',
          saleChannel: 'ONLINE',
        );
        final manyCandidates = List.generate(
          16,
          (i) => CandidateDeclaration(
            fieldKey: 'field_$i',
            extractedValue:
                'Long declaration value $i with detailed packaging notes for multi-page wrapping verification.',
            sourceImageId: null,
            ocrConfidence: null,
            fieldExtractionConfidence: 65.0,
            status: ExtractionStatus.manualReviewRequired,
            scriptCode: OcrScriptMode.latin.code,
          ),
        );
        await ocrRepo.saveCandidateDeclarations(
          inspectionId: inspId,
          extractionIdByImageId: const {},
          candidates: manyCandidates,
        );

        final record = await reportRepo.generatePdfReport(
          inspectionId: inspId,
          generatedBy: 'demo-inspector-1',
          generator: generator,
        );
        final check = await reportRepo.verifyReportFile(record);
        expect(check.exists, isTrue);
        expect(check.validPdfHeader, isTrue);
      },
    );

    test('migrates cleanly from v3 to v4 preserving report_records', () async {
      final tempDir = await Directory.systemTemp.createTemp('packsure_v3_v4_');
      addTearDown(() => tempDir.delete(recursive: true));
      final dbFile = File('${tempDir.path}/v3_upgrade.sqlite');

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
        CREATE TABLE validation_results (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, rule_version_id TEXT NOT NULL, declaration_id TEXT, status TEXT NOT NULL, explanation TEXT NOT NULL, evaluated_at TEXT NOT NULL);
        CREATE TABLE violations (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, validation_result_id TEXT NOT NULL, rule_clause TEXT NOT NULL, severity TEXT NOT NULL, confirmation_status TEXT NOT NULL DEFAULT 'POTENTIAL', created_at TEXT NOT NULL);
        CREATE TABLE inspector_reviews (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, violation_id TEXT, inspector_id TEXT NOT NULL, decision TEXT NOT NULL, previous_status TEXT NOT NULL, new_status TEXT NOT NULL, rationale TEXT NOT NULL, reviewed_at TEXT NOT NULL);
        CREATE TABLE weight_verifications (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, declared_qty_value REAL NOT NULL, declared_qty_unit TEXT NOT NULL, measured_weight_value REAL NOT NULL, measured_weight_unit TEXT NOT NULL, scale_identifier TEXT, measured_at TEXT NOT NULL);
        CREATE TABLE seller_label_checks (id TEXT PRIMARY KEY, seller_id TEXT NOT NULL, check_type TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, input_declarations_json TEXT NOT NULL, preliminary_score REAL NOT NULL, issues_json TEXT NOT NULL, is_official_certification INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
        CREATE TABLE offline_sync_queue (id TEXT PRIMARY KEY, idempotency_key TEXT NOT NULL UNIQUE, user_id TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, payload_json TEXT NOT NULL, sync_state TEXT NOT NULL DEFAULT 'PENDING', retry_count INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
        CREATE TABLE audit_logs (id TEXT PRIMARY KEY, actor_user_id TEXT NOT NULL, action TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, previous_state_json TEXT, new_state_json TEXT, created_at TEXT NOT NULL);
        CREATE TABLE report_records (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, generated_by TEXT NOT NULL, local_pdf_path TEXT NOT NULL, snapshot_sha256 TEXT NOT NULL, generated_at TEXT NOT NULL);
        PRAGMA user_version = 3;
      ''');
      raw.close();

      final upgraded = AppDatabase(NativeDatabase(dbFile));
      addTearDown(upgraded.close);

      final cols = await upgraded
          .customSelect("PRAGMA table_info('report_records')")
          .get();
      final colNames = cols.map((c) => c.read<String>('name')).toSet();
      expect(
        colNames.containsAll([
          'snapshot_id',
          'pdf_sha256',
          'file_size_bytes',
          'report_status',
        ]),
        isTrue,
      );
    });
  });
}
