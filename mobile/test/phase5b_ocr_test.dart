import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:packsure_ai/core/database/app_database.dart';
import 'package:packsure_ai/core/legal_engine/local_validation_helpers.dart';
import 'package:packsure_ai/core/repositories/packsure_repositories.dart';
import 'package:packsure_ai/core/storage/app_file_storage.dart';
import 'package:packsure_ai/features/inspector/presentation/ocr_review_panel.dart';
import 'package:packsure_ai/features/ocr/domain/declaration_field_extractor.dart';
import 'package:packsure_ai/features/ocr/domain/inspection_ocr_service.dart';
import 'package:packsure_ai/features/ocr/domain/ocr_engine.dart';
import 'package:packsure_ai/features/ocr/domain/ocr_models.dart';
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

class _FakeOcrEngine implements OnDeviceOcrEngine {
  _FakeOcrEngine(this.handler);

  final Future<OcrRecognitionResult> Function(
    String filePath,
    OcrScriptMode scriptMode,
  )
  handler;
  int callCount = 0;

  @override
  Future<OcrRecognitionResult> recognizeImageFile({
    required String filePath,
    required OcrScriptMode scriptMode,
  }) async {
    callCount++;
    return handler(filePath, scriptMode);
  }

  @override
  Future<void> dispose() async {}
}

Uint8List _samplePngBytes() {
  final image = img.Image(width: 640, height: 480);
  img.fill(image, color: img.ColorRgb8(240, 240, 240));
  return Uint8List.fromList(img.encodePng(image));
}

void main() {
  group('DeclarationFieldExtractor (English & Hindi)', () {
    final extractor = DeclarationFieldExtractor();

    test('extracts all 8 English fields across Front & Back panels with bboxes', () {
      const frontOcr = OcrRecognitionResult(
        scriptMode: OcrScriptMode.latin,
        engineName: 'MLKIT_V2_LATIN',
        fullText: 'Golden Crunch Digestive Biscuits',
        imageWidth: 800,
        imageHeight: 600,
        processingMs: 35,
        meanOcrConfidence: 92.0,
        blocks: [
          OcrTextBlock(
            text: 'Golden Crunch Digestive Biscuits',
            boundingBox: OcrBoundingBox(
              left: 40,
              top: 40,
              width: 500,
              height: 60,
              imageWidth: 800,
              imageHeight: 600,
            ),
            lines: [
              OcrTextLine(
                text: 'Golden Crunch Digestive Biscuits',
                boundingBox: OcrBoundingBox(
                  left: 40,
                  top: 40,
                  width: 500,
                  height: 60,
                  imageWidth: 800,
                  imageHeight: 600,
                ),
                confidence: 92.0,
              ),
            ],
          ),
        ],
      );

      const backOcr = OcrRecognitionResult(
        scriptMode: OcrScriptMode.latin,
        engineName: 'MLKIT_V2_LATIN',
        fullText: 'Mfg. by: HarvestBite Foods Pvt. Ltd., Pune 411026',
        imageWidth: 800,
        imageHeight: 600,
        processingMs: 42,
        meanOcrConfidence: 90.0,
        blocks: [
          OcrTextBlock(
            text: 'Back declarations',
            boundingBox: OcrBoundingBox(
              left: 20,
              top: 20,
              width: 700,
              height: 500,
              imageWidth: 800,
              imageHeight: 600,
            ),
            lines: [
              OcrTextLine(
                text:
                    'Mfg. by: HarvestBite Foods Pvt. Ltd., MIDC Pune - 411026',
                boundingBox: OcrBoundingBox(
                  left: 20,
                  top: 30,
                  width: 650,
                  height: 30,
                ),
                confidence: 94.0,
              ),
              OcrTextLine(
                text: 'Net Qty: 200 gm',
                boundingBox: OcrBoundingBox(
                  left: 20,
                  top: 80,
                  width: 220,
                  height: 28,
                ),
                confidence: 91.0,
              ),
              OcrTextLine(
                text: 'MRP: Rs. 45.00 (Incl. of all taxes)',
                boundingBox: OcrBoundingBox(
                  left: 20,
                  top: 120,
                  width: 350,
                  height: 28,
                ),
                confidence: 95.0,
              ),
              OcrTextLine(
                text: 'PKD: 10/2026',
                boundingBox: OcrBoundingBox(
                  left: 20,
                  top: 160,
                  width: 180,
                  height: 28,
                ),
                confidence: 89.0,
              ),
              OcrTextLine(
                text: 'Best Before: 6 months from packaging',
                boundingBox: OcrBoundingBox(
                  left: 20,
                  top: 200,
                  width: 380,
                  height: 28,
                ),
                confidence: 88.0,
              ),
              OcrTextLine(
                text: 'Consumer Care: 1800-202-4411 | care@harvestbite.example',
                boundingBox: OcrBoundingBox(
                  left: 20,
                  top: 240,
                  width: 520,
                  height: 28,
                ),
                confidence: 86.0,
              ),
              OcrTextLine(
                text: 'Country of Origin: India',
                boundingBox: OcrBoundingBox(
                  left: 20,
                  top: 280,
                  width: 260,
                  height: 28,
                ),
                confidence: 93.0,
              ),
            ],
          ),
        ],
      );

      final candidates = extractor.extractCandidates([
        const PanelOcrInput(
          imageId: 'img-front',
          panelType: 'FRONT',
          ocr: frontOcr,
        ),
        const PanelOcrInput(
          imageId: 'img-back',
          panelType: 'BACK',
          ocr: backOcr,
        ),
      ]);

      final byKey = {for (final c in candidates) c.fieldKey: c};
      expect(
        byKey['product_name']?.extractedValue,
        'Golden Crunch Digestive Biscuits',
      );
      expect(byKey['product_name']?.sourceImageId, 'img-front');
      expect(
        byKey['manufacturer']?.extractedValue,
        contains('HarvestBite Foods'),
      );
      expect(byKey['manufacturer']?.sourceImageId, 'img-back');
      expect(byKey['net_qty']?.extractedValue, '200 g');
      expect(byKey['mrp']?.extractedValue, '₹45.00 (Incl. of all taxes)');
      expect(byKey['mfg_date']?.extractedValue, '10/2026');
      expect(byKey['best_before']?.extractedValue, '6 months from packaging');
      expect(byKey['consumer_care']?.extractedValue, contains('1800-202-4411'));
      expect(byKey['country_of_origin']?.extractedValue, 'India');
      expect(byKey['net_qty']?.status, ExtractionStatus.highConfidence);
    });

    test(
      'extracts Hindi (Devanagari) declarations and handles null confidence',
      () {
        const hindiOcr = OcrRecognitionResult(
          scriptMode: OcrScriptMode.devanagari,
          engineName: 'MLKIT_V2_DEVANAGARI',
          fullText: 'शुद्ध मात्रा: 200 ग्राम',
          processingMs: 40,
          meanOcrConfidence: null,
          blocks: [
            OcrTextBlock(
              text: 'Hindi block',
              boundingBox: OcrBoundingBox(
                left: 0,
                top: 0,
                width: 400,
                height: 200,
              ),
              lines: [
                OcrTextLine(
                  text: 'निर्माता: भारत स्नैक्स प्रा. लि.',
                  boundingBox: OcrBoundingBox(
                    left: 10,
                    top: 10,
                    width: 350,
                    height: 30,
                  ),
                  confidence: null,
                ),
                OcrTextLine(
                  text: 'शुद्ध मात्रा: 200 ग्राम',
                  boundingBox: OcrBoundingBox(
                    left: 10,
                    top: 50,
                    width: 250,
                    height: 30,
                  ),
                  confidence: null,
                ),
                OcrTextLine(
                  text: 'अधिकतम खुदरा मूल्य: ₹50',
                  boundingBox: OcrBoundingBox(
                    left: 10,
                    top: 90,
                    width: 280,
                    height: 30,
                  ),
                  confidence: null,
                ),
                OcrTextLine(
                  text: 'उत्पत्ति का देश: भारत',
                  boundingBox: OcrBoundingBox(
                    left: 10,
                    top: 130,
                    width: 240,
                    height: 30,
                  ),
                  confidence: null,
                ),
              ],
            ),
          ],
        );

        final candidates = extractor.extractCandidates([
          const PanelOcrInput(
            imageId: 'img-hi',
            panelType: 'BACK',
            ocr: hindiOcr,
          ),
        ]);
        final byKey = {for (final c in candidates) c.fieldKey: c};
        expect(byKey['manufacturer']?.extractedValue, contains('भारत स्नैक्स'));
        expect(byKey['net_qty']?.extractedValue, '200 g');
        expect(byKey['mrp']?.extractedValue, '₹50');
        expect(byKey['country_of_origin']?.extractedValue, 'भारत');
        // Confidence must NOT be invented when recognizer returns null
        expect(byKey['net_qty']?.ocrConfidence, isNull);
        expect(byKey['net_qty']?.status, ExtractionStatus.manualReviewRequired);
      },
    );

    test('handles low-confidence & missing declarations without inventing violations', () {
      const lowOcr = OcrRecognitionResult(
        scriptMode: OcrScriptMode.latin,
        engineName: 'MLKIT_V2_LATIN',
        fullText: 'Net Qty: 100 g',
        processingMs: 25,
        meanOcrConfidence: 58.0,
        blocks: [
          OcrTextBlock(
            text: 'Net Qty: 100 g',
            boundingBox: OcrBoundingBox(
              left: 0,
              top: 0,
              width: 200,
              height: 40,
            ),
            lines: [
              OcrTextLine(
                text: 'Net Qty: 100 g',
                boundingBox: OcrBoundingBox(
                  left: 0,
                  top: 0,
                  width: 200,
                  height: 40,
                ),
                confidence: 58.0,
              ),
            ],
          ),
        ],
      );

      final candidates = extractor.extractCandidates([
        const PanelOcrInput(imageId: 'img-low', panelType: 'BACK', ocr: lowOcr),
      ]);
      final byKey = {for (final c in candidates) c.fieldKey: c};
      expect(byKey['net_qty']?.status, ExtractionStatus.lowConfidence);
      expect(byKey['mrp']?.extractedValue, '');
      expect(byKey['mrp']?.status, ExtractionStatus.unableToExtract);

      // Legal helper must NOT convert OCR failure into POTENTIAL_NON_COMPLIANCE
      final mrpEval = evaluateDeclarationField(
        'mrp',
        '',
        confidence: null,
        extractionStatus: ExtractionStatus.unableToExtract.dbValue,
        originTier: 'AI_SUGGESTION',
      );
      expect(mrpEval.status, 'UNABLE_TO_VERIFY');
    });
  });

  group(
    'MlKitOnDeviceOcrEngine edge cases (Tamil & corrupt/missing files)',
    () {
      test(
        'returns UNSUPPORTED_SCRIPT for Tamil without calling native ML Kit',
        () async {
          final engine = MlKitOnDeviceOcrEngine();
          addTearDown(engine.dispose);

          final res = await engine.recognizeImageFile(
            filePath: 'non_existent_tamil.jpg',
            scriptMode: OcrScriptMode.tamilUnsupported,
          );
          expect(res.isUnsupportedScript, isTrue);
          expect(res.engineName, 'MLKIT_V2_UNSUPPORTED_TAMIL');
          expect(res.fullText, isEmpty);
          expect(res.errorMessage, contains('Tamil'));

          final tamilEval = evaluateDeclarationField(
            'net_qty',
            '',
            confidence: null,
            extractionStatus: ExtractionStatus.unsupportedScript.dbValue,
            originTier: 'AI_SUGGESTION',
          );
          expect(tamilEval.status, 'UNABLE_TO_VERIFY');
        },
      );

      test('handles missing, empty, and corrupt image files safely', () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'packsure_ocr_err_',
        );
        addTearDown(() => tempDir.delete(recursive: true));

        final engine = MlKitOnDeviceOcrEngine();
        addTearDown(engine.dispose);

        final missing = await engine.recognizeImageFile(
          filePath: '${tempDir.path}/missing.jpg',
          scriptMode: OcrScriptMode.latin,
        );
        expect(missing.errorMessage, contains('not found'));

        final emptyFile = File('${tempDir.path}/empty.jpg');
        await emptyFile.writeAsBytes(const []);
        final emptyRes = await engine.recognizeImageFile(
          filePath: emptyFile.path,
          scriptMode: OcrScriptMode.latin,
        );
        expect(emptyRes.errorMessage, contains('empty'));

        final corruptFile = File('${tempDir.path}/corrupt.jpg');
        await corruptFile.writeAsBytes([1, 2, 3, 4, 5, 6]);
        final corruptRes = await engine.recognizeImageFile(
          filePath: corruptFile.path,
          scriptMode: OcrScriptMode.latin,
        );
        expect(corruptRes.errorMessage, contains('Corrupt'));
      });
    },
  );

  group(
    'InspectionOcrService caching, multi-image persistence & corrections',
    () {
      test('persists multi-panel OCR, reuses cache, and preserves original vs corrected', () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'packsure_ocr_db_',
        );
        addTearDown(() => tempDir.delete(recursive: true));

        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        final storage = AppFileStorage(overrideRoot: tempDir);
        final inspRepo = InspectionRepository(db, storage);
        final ocrRepo = OcrRepository(db);

        final inspId = await inspRepo.createDraftInspection(
          inspectorId: 'demo-inspector-1',
          productName: 'OCR Test Biscuits',
          category: 'Biscuits',
          packageType: 'Pouch',
          saleChannel: 'RETAIL',
        );
        final bytes = _samplePngBytes();
        await inspRepo.savePanelImage(
          inspectionId: inspId,
          panelType: 'FRONT',
          imageBytes: bytes,
          iqaStatus: 'PASS',
        );
        await inspRepo.savePanelImage(
          inspectionId: inspId,
          panelType: 'BACK',
          imageBytes: bytes,
          iqaStatus: 'PASS',
        );
        final images = await inspRepo.getPanelImagesForInspection(inspId);
        expect(images, hasLength(2));

        final fakeEngine = _FakeOcrEngine((path, mode) async {
          return const OcrRecognitionResult(
            scriptMode: OcrScriptMode.latin,
            engineName: 'MLKIT_V2_LATIN',
            fullText: 'Net Qty: 200 gm\nMRP: Rs. 45.00',
            processingMs: 18,
            meanOcrConfidence: 90.0,
            blocks: [
              OcrTextBlock(
                text: 'Net Qty: 200 gm',
                boundingBox: OcrBoundingBox(
                  left: 10,
                  top: 10,
                  width: 200,
                  height: 30,
                ),
                lines: [
                  OcrTextLine(
                    text: 'Net Qty: 200 gm',
                    boundingBox: OcrBoundingBox(
                      left: 10,
                      top: 10,
                      width: 200,
                      height: 30,
                    ),
                    confidence: 90.0,
                  ),
                  OcrTextLine(
                    text: 'MRP: Rs. 45.00',
                    boundingBox: OcrBoundingBox(
                      left: 10,
                      top: 50,
                      width: 200,
                      height: 30,
                    ),
                    confidence: 91.0,
                  ),
                ],
              ),
            ],
          );
        });

        final service = InspectionOcrService(
          ocrEngine: fakeEngine,
          extractor: DeclarationFieldExtractor(),
          ocrRepository: ocrRepo,
          fileStorage: storage,
        );

        final firstRun = await service.processInspectionImages(
          inspectionId: inspId,
          panelImages: images,
          scriptMode: OcrScriptMode.latin,
        );
        expect(firstRun.reusedCachedCount, 0);
        expect(fakeEngine.callCount, 2);

        // Second run should reuse cached OcrExtractions instead of invoking engine again
        final secondRun = await service.processInspectionImages(
          inspectionId: inspId,
          panelImages: images,
          scriptMode: OcrScriptMode.latin,
        );
        expect(secondRun.reusedCachedCount, 2);
        expect(fakeEngine.callCount, 2);

        final savedDecls = await ocrRepo.getDeclarationsForInspection(inspId);
        final netQtyDecl = savedDecls.firstWhere(
          (d) => d.fieldKey == 'net_qty',
        );
        expect(netQtyDecl.extractedValue, '200 g');
        expect(netQtyDecl.correctedValue, isNull);

        await ocrRepo.updateDeclarationValue(
          declarationId: netQtyDecl.id,
          correctedValue: '250 g',
          originTier: 'USER_CORRECTION',
        );
        final afterEdit = await ocrRepo.getDeclarationsForInspection(inspId);
        final edited = afterEdit.firstWhere((d) => d.fieldKey == 'net_qty');
        expect(edited.extractedValue, '200 g'); // original preserved
        expect(edited.correctedValue, '250 g'); // correction preserved
        expect(edited.originTier, 'USER_CORRECTION');
      });

      test(
        'migrates cleanly from v2 to v3 preserving existing declarations',
        () async {
          final tempDir = await Directory.systemTemp.createTemp(
            'packsure_v2_v3_',
          );
          addTearDown(() => tempDir.delete(recursive: true));
          final dbFile = File('${tempDir.path}/v2_upgrade.sqlite');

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
        CREATE TABLE extracted_declarations (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, ocr_extraction_id TEXT, field_key TEXT NOT NULL, extracted_value TEXT NOT NULL, corrected_value TEXT, confidence REAL NOT NULL, bbox_json TEXT NOT NULL, origin_tier TEXT NOT NULL DEFAULT 'AI_SUGGESTION', updated_at TEXT NOT NULL);
        CREATE TABLE inspection_snapshots (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL UNIQUE, rule_version_bundle_json TEXT NOT NULL, extracted_payload_json TEXT NOT NULL, snapshot_sha256 TEXT NOT NULL, created_at TEXT NOT NULL);
        CREATE TABLE validation_results (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, rule_version_id TEXT NOT NULL, declaration_id TEXT, status TEXT NOT NULL, explanation TEXT NOT NULL, evaluated_at TEXT NOT NULL);
        CREATE TABLE violations (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, validation_result_id TEXT NOT NULL, rule_clause TEXT NOT NULL, severity TEXT NOT NULL, confirmation_status TEXT NOT NULL DEFAULT 'POTENTIAL', created_at TEXT NOT NULL);
        CREATE TABLE inspector_reviews (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, violation_id TEXT, inspector_id TEXT NOT NULL, decision TEXT NOT NULL, previous_status TEXT NOT NULL, new_status TEXT NOT NULL, rationale TEXT NOT NULL, reviewed_at TEXT NOT NULL);
        CREATE TABLE weight_verifications (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, declared_qty_value REAL NOT NULL, declared_qty_unit TEXT NOT NULL, measured_weight_value REAL NOT NULL, measured_weight_unit TEXT NOT NULL, scale_identifier TEXT, measured_at TEXT NOT NULL);
        CREATE TABLE seller_label_checks (id TEXT PRIMARY KEY, seller_id TEXT NOT NULL, check_type TEXT NOT NULL, product_name TEXT NOT NULL, category TEXT NOT NULL, input_declarations_json TEXT NOT NULL, preliminary_score REAL NOT NULL, issues_json TEXT NOT NULL, is_official_certification INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
        CREATE TABLE offline_sync_queue (id TEXT PRIMARY KEY, idempotency_key TEXT NOT NULL UNIQUE, user_id TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, payload_json TEXT NOT NULL, sync_state TEXT NOT NULL DEFAULT 'PENDING', retry_count INTEGER NOT NULL DEFAULT 0, created_at TEXT NOT NULL);
        CREATE TABLE audit_logs (id TEXT PRIMARY KEY, actor_user_id TEXT NOT NULL, action TEXT NOT NULL, entity_type TEXT NOT NULL, entity_id TEXT NOT NULL, previous_state_json TEXT, new_state_json TEXT, created_at TEXT NOT NULL);
        CREATE TABLE report_records (id TEXT PRIMARY KEY, inspection_id TEXT NOT NULL, local_pdf_path TEXT NOT NULL, report_sha256 TEXT NOT NULL, generated_by_user_id TEXT NOT NULL, generated_at TEXT NOT NULL);
        PRAGMA user_version = 2;
      ''');
          raw.close();

          final upgraded = AppDatabase(NativeDatabase(dbFile));
          addTearDown(upgraded.close);

          final cols = await upgraded
              .customSelect("PRAGMA table_info('extracted_declarations')")
              .get();
          final colNames = cols.map((c) => c.read<String>('name')).toSet();
          expect(
            colNames.containsAll([
              'source_image_id',
              'ocr_confidence',
              'field_extraction_confidence',
              'extraction_status',
              'script_code',
            ]),
            isTrue,
          );
        },
      );
    },
  );

  group('OcrReviewPanel widget', () {
    testWidgets(
      'displays Tamil banner, confidence, original vs corrected, and actions',
      (tester) async {
        var accepted = false;
        var edited = false;
        var unreadable = false;
        var notPresent = false;

        final sampleDecl = ExtractedDeclaration(
          id: 'decl-1',
          inspectionId: 'insp-1',
          ocrExtractionId: null,
          sourceImageId: null,
          fieldKey: 'net_qty',
          extractedValue: '200 g',
          correctedValue: '250 g',
          confidence: 88.0,
          ocrConfidence: 88.0,
          fieldExtractionConfidence: 94.0,
          extractionStatus: ExtractionStatus.unsupportedScript.dbValue,
          scriptCode: OcrScriptMode.tamilUnsupported.code,
          bboxJson: '{}',
          originTier: 'USER_CORRECTION',
          updatedAt: DateTime.now().toUtc(),
        );

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: OcrReviewPanel(
                  panelImages: const [],
                  ocrResults: const {},
                  declarations: [sampleDecl],
                  scriptMode: OcrScriptMode.tamilUnsupported,
                  isProcessing: false,
                  onScriptChanged: (_) {},
                  onRerunOcr: () {},
                  onAccept: (_) => accepted = true,
                  onEdit: (_) => edited = true,
                  onMarkUnreadable: (_) => unreadable = true,
                  onMarkNotPresent: (_) => notPresent = true,
                  onRequestRetake: (_) {},
                  onProceedToValidation: () {},
                ),
              ),
            ),
          ),
        );

        expect(find.textContaining('Tamil OCR Unsupported'), findsOneWidget);
        expect(find.textContaining('OCR Confidence: 88%'), findsOneWidget);
        expect(find.textContaining('Original OCR: 200 g'), findsOneWidget);
        expect(find.textContaining('Reviewed Value: 250 g'), findsOneWidget);

        await tester.tap(find.text('Accept'));
        await tester.tap(find.text('Transcribe'));
        await tester.tap(find.text('Unreadable'));
        await tester.tap(find.text('Not Present'));
        await tester.pump();

        expect(accepted, isTrue);
        expect(edited, isTrue);
        expect(unreadable, isTrue);
        expect(notPresent, isTrue);
      },
    );
  });
}
