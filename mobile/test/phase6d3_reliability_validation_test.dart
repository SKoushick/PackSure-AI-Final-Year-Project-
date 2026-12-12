import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:packsure_ai/core/database/app_database.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_engine_service.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_models.dart';
import 'package:packsure_ai/core/legal_engine/verified_rule_catalog.dart';
import 'package:packsure_ai/core/repositories/packsure_repositories.dart';
import 'package:packsure_ai/core/storage/app_file_storage.dart';
import 'package:packsure_ai/features/image_quality/domain/image_quality_service.dart';
import 'package:packsure_ai/features/ocr/domain/declaration_field_extractor.dart';
import 'package:packsure_ai/features/ocr/domain/ocr_models.dart';
import 'package:packsure_ai/features/reports/domain/inspection_pdf_generator.dart';

Uint8List _makeCrisp1080pPng() {
  final image = img.Image(width: 1920, height: 1080);
  img.fill(image, color: img.ColorRgb8(230, 230, 230));
  for (int y = 120; y < 960; y += 24) {
    for (int x = 120; x < 1800; x += 24) {
      img.fillRect(
        image,
        x1: x,
        y1: y,
        x2: x + 10,
        y2: y + 10,
        color: img.ColorRgb8(25, 25, 25),
      );
    }
  }
  return Uint8List.fromList(img.encodePng(image));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Phase 6D-3 Offline Reliability, Recovery & Error Handling', () {
    test('persists full offline inspection across SQLite DB close/reopen, prevents duplicate sync keys, and survives missing image files in PDF', () async {
      final tempDir = Directory.systemTemp.createTempSync('packsure_6d3_db_');
      addTearDown(() {
        if (tempDir.existsSync()) {
          tempDir.deleteSync(recursive: true);
        }
      });
      final dbFile = File('${tempDir.path}/packsure_6d3.sqlite');
      final storage = AppFileStorage(overrideRoot: tempDir);

      late final String inspId;
      late final String snapshotSha;
      late final String? origPdfSha;
      late final String frontRelPath;

      // Session 1: Create offline inspection, images, OCR, legal eval, PDF, sync queue
      final db1 = AppDatabase(NativeDatabase(dbFile));
      try {
        final inspRepo = InspectionRepository(db1, storage);
        final ocrRepo = OcrRepository(db1);
        final reportRepo = ReportRepository(db1, storage);
        final syncRepo = OfflineSyncRepository(db1);
        const engine = LegalRuleEngineService();
        final pdfGen = InspectionPdfGenerator(assetDirOverride: 'assets/fonts');

        inspId = await inspRepo.createDraftInspection(
          inspectorId: 'demo-inspector-1',
          productName: 'HarvestBite Oat Cookies',
          category: 'Biscuits',
          packageType: 'Pre-packed Retail Pouch',
          saleChannel: 'RETAIL',
        );

        final pngBytes = _makeCrisp1080pPng();
        final frontImgId = await inspRepo.savePanelImage(
          inspectionId: inspId,
          panelType: 'FRONT',
          imageBytes: pngBytes,
          iqaStatus: 'PASS',
          blurScore: 145.0,
          glarePct: 1.2,
          luminanceMean: 150.0,
        );
        final savedImgs = await inspRepo.getPanelImagesForInspection(inspId);
        frontRelPath = savedImgs.first.localFilePath;

        await ocrRepo.saveCandidateDeclarations(
          inspectionId: inspId,
          extractionIdByImageId: const {},
          candidates: [
            CandidateDeclaration(
              fieldKey: 'net_qty',
              extractedValue: '200 g',
              sourceImageId: frontImgId,
              ocrConfidence: 92.5,
              fieldExtractionConfidence: 95.0,
              status: ExtractionStatus.highConfidence,
              scriptCode: 'LATIN',
            ),
            CandidateDeclaration(
              fieldKey: 'mrp',
              extractedValue: 'Rs. 45.00',
              sourceImageId: frontImgId,
              ocrConfidence: 94.0,
              fieldExtractionConfidence: 95.0,
              status: ExtractionStatus.highConfidence,
              scriptCode: 'LATIN',
            ),
          ],
        );

        final eval = engine.evaluateInspection(
          input: LegalValidationInput(
            inspectionId: inspId,
            referenceDate: '2026-12-12',
            productName: 'HarvestBite Oat Cookies',
            productCategory: 'Biscuits',
            packageType: 'Pre-packed Retail Pouch',
            saleChannel: 'RETAIL',
            declaredNetQtyValue: 200,
            declaredNetQtyUnit: 'g',
            declarations: [
              LegalEvidenceReference(
                sourceImageId: frontImgId,
                fieldKey: 'net_qty',
                extractedValue: '200 g',
                correctedValue: '200 g',
                ocrConfidence: 92.5,
                originTier: 'INSPECTOR_CONFIRMED',
                extractionStatus: 'HIGH_CONFIDENCE',
              ),
              LegalEvidenceReference(
                sourceImageId: frontImgId,
                fieldKey: 'mrp',
                extractedValue: 'Rs. 45.00',
                ocrConfidence: 94.0,
                originTier: 'AI_SUGGESTION',
                extractionStatus: 'HIGH_CONFIDENCE',
              ),
            ],
          ),
        );

        await inspRepo.saveEngineValidationResults(
          inspectionId: inspId,
          evaluation: eval,
        );

        snapshotSha = await inspRepo.finalizeInspection(
          inspectionId: inspId,
          inspectorId: 'demo-inspector-1',
          finalStatus: 'POTENTIAL_NON_COMPLIANCE',
          ruleBundleVersion: 'v2026.06-VERIFIED-GUARDED',
          ruleSnapshot: VerifiedRuleCatalog.eligibleRules
              .map((r) => r.toSnapshotJson())
              .toList(),
          ocrSnapshot: const [],
        );

        final pdf = await reportRepo.generatePdfReport(
          inspectionId: inspId,
          generatedBy: 'demo-inspector-1',
          generator: pdfGen,
        );
        origPdfSha = pdf.pdfSha256;

        // Duplicate sync prevention
        final firstEnqueue = await syncRepo.enqueueUnique(
          idempotencyKey: 'insp-$inspId-v1',
          userId: 'demo-inspector-1',
          entityType: 'INSPECTION',
          entityId: inspId,
          payload: {'status': 'POTENTIAL_NON_COMPLIANCE'},
        );
        final dupEnqueue = await syncRepo.enqueueUnique(
          idempotencyKey: 'insp-$inspId-v1',
          userId: 'demo-inspector-1',
          entityType: 'INSPECTION',
          entityId: inspId,
          payload: {'status': 'POTENTIAL_NON_COMPLIANCE'},
        );
        expect(firstEnqueue, isTrue);
        expect(dupEnqueue, isFalse);
      } finally {
        await db1.close();
      }

      // Session 2: Reopen DB from disk (simulating app restart)
      final db2 = AppDatabase(NativeDatabase(dbFile));
      try {
        final inspRepo2 = InspectionRepository(db2, storage);
        final ocrRepo2 = OcrRepository(db2);
        final reportRepo2 = ReportRepository(db2, storage);
        final syncRepo2 = OfflineSyncRepository(db2);

        final recoveredInsp = await (db2.select(
          db2.inspections,
        )..where((t) => t.id.equals(inspId))).getSingle();
        expect(recoveredInsp.productName, 'HarvestBite Oat Cookies');
        expect(recoveredInsp.overallStatus, 'POTENTIAL_NON_COMPLIANCE');

        final recoveredSnap = await inspRepo2.getSnapshotForInspection(inspId);
        expect(recoveredSnap?.sha256Hash, snapshotSha);

        final recoveredDecls = await ocrRepo2.getDeclarationsForInspection(
          inspId,
        );
        expect(recoveredDecls, hasLength(2));

        final recoveredReports = await reportRepo2.listReportsForInspection(
          inspId,
        );
        expect(recoveredReports, hasLength(1));
        expect(recoveredReports.first.pdfSha256, origPdfSha);

        final queue = await syncRepo2.listQueue();
        expect(queue, hasLength(1));

        // Simulate missing image file on disk -> PDF regeneration still succeeds safely
        final frontFile = await storage.resolveRelativePath(frontRelPath);
        if (await frontFile.exists()) {
          await frontFile.delete();
        }
        final regenPdf = await reportRepo2.generatePdfReport(
          inspectionId: inspId,
          generatedBy: 'demo-inspector-1',
          generator: InspectionPdfGenerator(assetDirOverride: 'assets/fonts'),
          reportStatus: 'REGENERATED',
        );
        expect(regenPdf.fileSizeBytes, greaterThan(1000));
      } finally {
        await db2.close();
      }
    });

    test('enforces Rule 26(a) <=10g exemption and keeps all 7 pending/conflicting/expired rules inactive', () {
      const engine = LegalRuleEngineService();
      final smallSachet = engine.evaluateInspection(
        input: const LegalValidationInput(
          inspectionId: 'exempt-test-1',
          referenceDate: '2026-12-12',
          productName: 'Masala Sachet 8g',
          productCategory: 'Spices',
          packageType: 'Pre-packed Retail Pouch',
          saleChannel: 'RETAIL',
          declaredNetQtyValue: 8,
          declaredNetQtyUnit: 'g',
          declarations: [],
        ),
      );

      final r26a = smallSachet.results.firstWhere(
        (r) => r.ruleCode == 'LM-R26-A',
      );
      expect(r26a.status, LegalValidationStatus.exempt);
      expect(smallSachet.blockedRuleCount, greaterThanOrEqualTo(7));
      expect(
        smallSachet.results.where(
          (r) =>
              r.verificationStatus !=
                  LegalVerificationStatus.verifiedOfficial &&
              r.executed,
        ),
        isEmpty,
      );
    });

    test('measures actual latency for 1080p IQA, field extraction, legal engine, and PDF generation', () async {
      final png1080p = _makeCrisp1080pPng();

      // 1. IQA 1920x1080
      final iqaService = ImageQualityService();
      final swIqa = Stopwatch()..start();
      final iqa = await iqaService.assessBytes(png1080p);
      swIqa.stop();
      expect(iqa.width, 1920);
      expect(iqa.height, 1080);

      // 2. Field Extraction
      final extractor = DeclarationFieldExtractor();
      const zeroBox = OcrBoundingBox(left: 0, top: 0, width: 100, height: 20);
      const ocrSample = OcrRecognitionResult(
        engineName: 'MLKIT_TEXT_RECOGNITION_V2',
        scriptMode: OcrScriptMode.latin,
        fullText: 'Mfg. by: HarvestBite Foods Pvt. Ltd., Pune\nNet Qty: 200 g\nMRP Rs. 45.00\nPKD: 10/2026\nBest Before 6 months\nCustomer Care: care@harvestbite.in\nCountry of Origin: India',
        processingMs: 0,
        blocks: [
          OcrTextBlock(
            text: 'MRP Rs. 45.00',
            boundingBox: zeroBox,
            lines: [
              OcrTextLine(
                text: 'Mfg. by: HarvestBite Foods Pvt. Ltd., Pune',
                boundingBox: zeroBox,
                confidence: 93,
              ),
              OcrTextLine(
                text: 'Net Qty: 200 g',
                boundingBox: zeroBox,
                confidence: 95,
              ),
              OcrTextLine(
                text: 'MRP Rs. 45.00',
                boundingBox: zeroBox,
                confidence: 94,
              ),
              OcrTextLine(
                text: 'PKD: 10/2026',
                boundingBox: zeroBox,
                confidence: 90,
              ),
              OcrTextLine(
                text: 'Best Before 6 months',
                boundingBox: zeroBox,
                confidence: 88,
              ),
              OcrTextLine(
                text: 'Customer Care: care@harvestbite.in',
                boundingBox: zeroBox,
                confidence: 91,
              ),
              OcrTextLine(
                text: 'Country of Origin: India',
                boundingBox: zeroBox,
                confidence: 96,
              ),
            ],
          ),
        ],
        meanOcrConfidence: 92.4,
      );
      final swExt = Stopwatch()..start();
      final candidates = extractor.extractCandidates(const [
        PanelOcrInput(imageId: 'img-1', panelType: 'BACK', ocr: ocrSample),
      ]);
      swExt.stop();
      expect(candidates, isNotEmpty);

      // 3. Legal Engine
      const engine = LegalRuleEngineService();
      final swLegal = Stopwatch()..start();
      final eval = engine.evaluateInspection(
        input: const LegalValidationInput(
          inspectionId: 'perf-1',
          referenceDate: '2026-12-12',
          productName: 'HarvestBite Cookies',
          productCategory: 'Biscuits',
          packageType: 'Pre-packed Retail Pouch',
          saleChannel: 'RETAIL',
          declaredNetQtyValue: 200,
          declaredNetQtyUnit: 'g',
          declarations: [],
        ),
      );
      swLegal.stop();
      expect(eval.executedRuleCount, greaterThan(0));

      // 4. PDF Generation with 1080p image + EN/HI/TA text
      final pdfGen = InspectionPdfGenerator(assetDirOverride: 'assets/fonts');
      final now = DateTime.now().toUtc();
      final payload = InspectionReportPayload(
        reportId: 'perf-rep-1',
        reportStatus: 'FINALIZED',
        generatedAtUtc: now,
        appVersion: '1.0.0+1',
        inspection: Inspection(
          id: 'perf-1',
          inspectionCode: 'INSP-PERF-1',
          inspectorId: 'demo-inspector-1',
          productName: 'HarvestBite Cookies (हिन्दी / தமிழ்)',
          category: 'Biscuits',
          packageType: 'Pre-packed Retail Pouch',
          saleChannel: 'RETAIL',
          referenceDate: '2026-12-12',
          overallStatus: 'COMPLIANT',
          syncState: 'LOCAL_ONLY',
          offlineClientUuid: 'offline-perf-1',
          createdAt: now,
        ),
        inspectorName: 'Demo Inspector',
        inspectorRole: 'INSPECTOR',
        snapshot: null,
        images: [
          ReportImageEvidence(
            image: InspectionImage(
              id: 'img-1',
              inspectionId: 'perf-1',
              panelType: 'FRONT',
              localFilePath: 'front.png',
              fileSizeBytes: png1080p.length,
              iqaStatus: 'PASS',
              capturedAt: now,
            ),
            bytes: png1080p,
            fileAvailable: true,
          ),
        ],
        declarations: const [],
        validations: const [],
        reviews: const [],
        weightVerifications: const [],
        auditLogs: const [],
      );
      final swPdf = Stopwatch()..start();
      final pdfBytes = await pdfGen.buildPdf(payload);
      swPdf.stop();
      expect(pdfBytes.length, greaterThan(1000));

      // Print measured timings for Phase 6D-3E report
      // ignore: avoid_print
      print(
        'PHASE_6D_3_BENCHMARK: IQA_1080p=${swIqa.elapsedMilliseconds}ms '
        'FieldExtract=${swExt.elapsedMilliseconds}ms '
        'LegalEngine=${swLegal.elapsedMilliseconds}ms '
        'Pdf1080p=${swPdf.elapsedMilliseconds}ms',
      );
    });
  });
}
