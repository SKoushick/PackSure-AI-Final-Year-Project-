import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:packsure_ai/core/database/app_database.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_engine_service.dart';
import 'package:packsure_ai/core/legal_engine/legal_rule_models.dart';
import 'package:packsure_ai/core/legal_engine/verified_rule_catalog.dart';
import 'package:packsure_ai/core/repositories/packsure_repositories.dart';
import 'package:packsure_ai/core/security/local_access_controller.dart';
import 'package:packsure_ai/core/storage/app_file_storage.dart';
import 'package:packsure_ai/features/inspector/domain/historical_replay_service.dart';
import 'package:packsure_ai/features/inspector/presentation/historical_replay_screen.dart';
import 'package:packsure_ai/features/inspector/presentation/legal_rule_viewer_screen.dart';
import 'package:packsure_ai/features/ocr/domain/ocr_models.dart';
import 'package:packsure_ai/features/reports/domain/inspection_pdf_generator.dart';

void main() {
  group('Phase 6D-2 Legal Rule Version Viewer', () {
    testWidgets(
      'displays verified, pending, conflicting & expired rules with date-based guard (no activation UI)',
      (tester) async {
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
              home: LegalRuleViewerScreen(initialReferenceDate: '2026-12-12'),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Verified rule visible
        expect(find.textContaining('LM-R6-1A'), findsOneWidget);
        expect(find.text('VERIFIED_OFFICIAL'), findsWidgets);

        // Pending filter distinguishes pending rules and shows PDF limitation
        await tester.tap(find.text('Pending Verification'));
        await tester.pumpAndSettle();
        expect(find.textContaining('LM-R6-10A'), findsOneWidget);
        expect(find.text('PENDING_VERIFICATION'), findsWidgets);
        // No "Activate" button exists in UI
        expect(find.text('Activate'), findsNothing);

        // Conflicting filter distinguishes G.S.R. 826(E)
        await tester.tap(find.text('Conflicting Sources'));
        await tester.pumpAndSettle();
        expect(find.textContaining('LM-R6-4AD'), findsOneWidget);
        expect(find.text('CONFLICTING_SOURCES'), findsWidgets);

        // Expired filter shows expired 2022 rule as INACTIVE on 2026-12-12
        await tester.ensureVisible(find.text('Expired'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Expired'));
        await tester.pumpAndSettle();
        expect(find.textContaining('LM-R5-SCH2-EXP'), findsOneWidget);
        expect(find.textContaining('INACTIVE ('), findsWidgets);
      },
    );
  });

  group('Phase 6D-2 Historical Inspection Replay & Integrity', () {
    test('replays original rules & inputs, preserves original rows, enforces reason, handles missing versions, and generates Replay PDF', () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'packsure_phase6d2_',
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

      final replayService = HistoricalReplayService(
        db: db,
        inspectionRepo: inspRepo,
        ocrRepo: ocrRepo,
        reportRepo: reportRepo,
        engine: engine,
        pdfGenerator: generator,
      );

      final inspId = await inspRepo.createDraftInspection(
        inspectorId: 'demo-inspector-1',
        productName: 'Replay Audit Biscuits',
        category: 'Biscuits',
        packageType: 'Pre-packed Retail Pouch',
        saleChannel: 'RETAIL',
      );

      await ocrRepo.saveCandidateDeclarations(
        inspectionId: inspId,
        extractionIdByImageId: const {},
        candidates: const [
          CandidateDeclaration(
            fieldKey: 'net_qty',
            extractedValue: '200 gm',
            sourceImageId: null,
            ocrConfidence: 62.0,
            fieldExtractionConfidence: 90.0,
            status: ExtractionStatus.lowConfidence,
            scriptCode: 'LATIN',
          ),
        ],
      );
      final decls = await ocrRepo.getDeclarationsForInspection(inspId);
      await ocrRepo.updateDeclarationValue(
        declarationId: decls.first.id,
        correctedValue: '200 g',
        originTier: 'USER_CORRECTION',
      );
      final updatedDecls = await ocrRepo.getDeclarationsForInspection(inspId);

      final input = LegalValidationInput(
        inspectionId: inspId,
        referenceDate: '2026-06-01',
        productName: 'Replay Audit Biscuits',
        productCategory: 'Biscuits',
        packageType: 'Pre-packed Retail Pouch',
        saleChannel: 'RETAIL',
        declaredNetQtyValue: 200.0,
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
              ),
            )
            .toList(),
      );

      final eval = engine.evaluateInspection(input: input);
      await inspRepo.saveEngineValidationResults(
        inspectionId: inspId,
        evaluation: eval,
      );

      // Snapshot includes one valid historical rule + one missing/retired version ID
      final snapshotSha = await inspRepo.finalizeInspection(
        inspectionId: inspId,
        inspectorId: 'demo-inspector-1',
        finalStatus: 'COMPLIANT',
        ruleBundleVersion: 'v2026.06-HISTORICAL',
        ruleSnapshot: const [
          {'ruleId': 'LM-R6-1C', 'versionId': 'LM-R6-1C-v2022.1'},
          {'ruleId': 'LM-RETIRED-99', 'versionId': 'LM-RETIRED-99-v2015.1'},
        ],
        ocrSnapshot: const [],
      );

      final origPdf = await reportRepo.generatePdfReport(
        inspectionId: inspId,
        generatedBy: 'demo-inspector-1',
        generator: generator,
      );

      final preview = await replayService.loadAndReplay(inspId);
      expect(preview.missingRuleVersions, ['LM-RETIRED-99-v2015.1']);
      final missingRes = preview.historicalEvaluation.results.firstWhere(
        (r) => r.versionId == 'LM-RETIRED-99-v2015.1',
      );
      expect(missingRes.executed, isFalse);
      expect(missingRes.status, LegalValidationStatus.unableToVerify);

      // Original + corrected OCR preserved in replay evidence
      final qtyRow = preview.comparisonRows.firstWhere(
        (r) => r.ruleId == 'LM-R6-1C',
      );
      expect(qtyRow.originalVersionId, 'LM-R6-1C-v2022.1');
      expect(qtyRow.replayStatus, 'COMPLIANT');
      expect(qtyRow.evidenceSummary, contains('200 g'));

      // Empty/short replay reason rejected
      expect(
        () => replayService.saveReplayEvaluation(
          inspectionId: inspId,
          inspectorId: 'demo-inspector-1',
          replayReason: 'no',
          preview: preview,
        ),
        throwsArgumentError,
      );

      // Save valid replay
      await replayService.saveReplayEvaluation(
        inspectionId: inspId,
        inspectorId: 'demo-inspector-1',
        replayReason: 'Supervisor historical verification check',
        preview: preview,
      );

      final allVals = await (db.select(
        db.validationResults,
      )..where((t) => t.inspectionId.equals(inspId))).get();
      expect(
        allVals.where((v) => !v.isReevaluation),
        hasLength(eval.results.length),
      );
      expect(
        allVals.where((v) => v.isReevaluation),
        hasLength(
          preview.historicalEvaluation.results.length -
              preview.missingRuleVersions.length,
        ),
      );

      // Snapshot remains untouched
      final snapAfter = await inspRepo.getSnapshotForInspection(inspId);
      expect(snapAfter?.sha256Hash, snapshotSha);

      // Generate Replay PDF without overwriting original PDF
      final replayPdf = await replayService.generateReplayPdf(
        inspectionId: inspId,
        inspectorId: 'demo-inspector-1',
        replayReason: 'Supervisor historical verification check',
        unavailableHistoricalRules: preview.missingRuleVersions,
      );
      expect(replayPdf.reportStatus, 'REPLAY');
      expect(replayPdf.id, isNot(equals(origPdf.id)));
      expect(replayPdf.pdfSha256, isNot(equals(origPdf.pdfSha256)));
      expect((await reportRepo.verifyReportFile(origPdf)).exists, isTrue);
      expect((await reportRepo.verifyReportFile(replayPdf)).exists, isTrue);
    });

    test('enforces Inspector authorization, detects hash mismatch, reconstructs full snapshot rule definition, and isolates SellerLabelChecks', () async {
      final tempDir = Directory.systemTemp.createTempSync(
        'packsure_phase6d2_sec_',
      );
      addTearDown(() {
        if (tempDir.existsSync()) {
          tempDir.deleteSync(recursive: true);
        }
      });

      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final storage = AppFileStorage(overrideRoot: tempDir);
      final inspRepo = InspectionRepository(db, storage);
      final ocrRepo = OcrRepository(db);
      final reportRepo = ReportRepository(db, storage);
      final sellerRepo = SellerCheckRepository(db);
      final engine = LegalRuleEngineService();
      final pdfGen = InspectionPdfGenerator();

      // Seed an isolated seller check
      await sellerRepo.saveCheck(
        sellerId: 'demo-seller-1',
        checkType: 'ONLINE_LISTING',
        productName: 'Seller Biscuits',
        category: 'Biscuits',
        preliminaryScore: 100,
        findings: const [],
      );
      final sellerCountBefore =
          (await db.select(db.sellerLabelChecks).get()).length;

      final inspId = await inspRepo.createDraftInspection(
        inspectorId: 'demo-inspector-1',
        productName: 'Hash Test Pack',
        category: 'Biscuits',
        packageType: 'Pre-packed Retail Pouch',
        saleChannel: 'RETAIL',
      );

      final fullRuleJson = VerifiedRuleCatalog.eligibleRules.first
          .toSnapshotJson();
      final roundTripped = LegalRuleVersionRecord.tryFromSnapshotJson(
        fullRuleJson,
      );
      expect(roundTripped, isNotNull);
      expect(roundTripped!.requirementText, isNotEmpty);

      // Tamper sha256Hash in snapshot to simulate hash mismatch
      final tamperedRuleJson = Map<String, dynamic>.from(fullRuleJson)
        ..['sha256Hash'] = '0000tampered_hash_0000';

      await inspRepo.finalizeInspection(
        inspectionId: inspId,
        inspectorId: 'demo-inspector-1',
        finalStatus: 'COMPLIANT',
        ruleBundleVersion: 'v-tampered-test',
        ruleSnapshot: [tamperedRuleJson],
        ocrSnapshot: const [],
      );

      // Negative authorization tests
      for (final badRole in [AppRole.customer, AppRole.seller, null]) {
        final unauthService = HistoricalReplayService(
          db: db,
          inspectionRepo: inspRepo,
          ocrRepo: ocrRepo,
          reportRepo: reportRepo,
          engine: engine,
          pdfGenerator: pdfGen,
          activeRole: badRole,
        );
        await expectLater(
          unauthService.loadAndReplay(inspId),
          throwsA(isA<UnauthorizedReplayException>()),
        );
      }

      // Authorized inspector sees HISTORICAL_VERSION_UNAVAILABLE on hash mismatch
      final authService = HistoricalReplayService(
        db: db,
        inspectionRepo: inspRepo,
        ocrRepo: ocrRepo,
        reportRepo: reportRepo,
        engine: engine,
        pdfGenerator: pdfGen,
        activeRole: AppRole.inspector,
      );
      final preview = await authService.loadAndReplay(inspId);
      expect(preview.missingRuleVersions, contains(fullRuleJson['versionId']));
      expect(
        preview.historicalEvaluation.results.first.clauseReference,
        'HISTORICAL_VERSION_UNAVAILABLE',
      );

      // SellerLabelChecks remains completely untouched
      final sellerCountAfter =
          (await db.select(db.sellerLabelChecks).get()).length;
      expect(sellerCountAfter, sellerCountBefore);
    });

    testWidgets(
      'HistoricalReplayScreen clearly distinguishes current-rule comparison from historical replay',
      (tester) async {
        final tempDir = Directory.systemTemp.createTempSync(
          'packsure_phase6d2_ui_',
        );
        addTearDown(() {
          if (tempDir.existsSync()) {
            tempDir.deleteSync(recursive: true);
          }
        });

        final db = AppDatabase(NativeDatabase.memory());
        final storage = AppFileStorage(overrideRoot: tempDir);
        final inspRepo = InspectionRepository(db, storage);
        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            appFileStorageProvider.overrideWithValue(storage),
          ],
        );
        late final Inspection inspection;
        late final HistoricalReplayPreview preview;
        await tester.runAsync(() async {
          container
              .read(localAccessProvider.notifier)
              .selectRole(AppRole.inspector);
          final inspId = await inspRepo.createDraftInspection(
            inspectorId: 'demo-inspector-1',
            productName: 'UI Replay Pack',
            category: 'Snacks',
            packageType: 'Pre-packed Retail Pouch',
            saleChannel: 'RETAIL',
          );
          inspection = (await (db.select(
            db.inspections,
          )..where((t) => t.id.equals(inspId))).get()).single;
          preview = await container
              .read(historicalReplayServiceProvider)
              .loadAndReplay(inspId);
        });

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
              home: HistoricalReplayScreen(
                inspection: inspection,
                initialPreview: preview,
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump();

        expect(
          find.textContaining('Original vs. Historical Replay'),
          findsOneWidget,
        );
        final toggleFinder = find.text('Compare with Current Approved Rules');
        await tester.scrollUntilVisible(
          toggleFinder,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(toggleFinder);
        await tester.pump();
        expect(
          find.text(
            'Comparison Using Current Approved Rules (Not Historical Replay)',
          ),
          findsOneWidget,
        );
        await tester.runAsync(() async {
          container.dispose();
          await db.close();
        });
      },
    );
  });
}
