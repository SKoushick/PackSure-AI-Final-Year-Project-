import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../features/ocr/domain/ocr_models.dart';
import '../../features/reports/domain/inspection_pdf_generator.dart';
import '../database/app_database.dart';
import '../legal_engine/legal_rule_engine_service.dart';
import '../legal_engine/verified_rule_catalog.dart';
import '../storage/app_file_storage.dart';

const _uuid = Uuid();

class InspectionRepository {
  InspectionRepository(this.db, this.storage);

  final AppDatabase db;
  final AppFileStorage storage;

  Future<String> createDraftInspection({
    required String inspectorId,
    required String productName,
    required String category,
    required String packageType,
    String saleChannel = 'RETAIL',
    String? packageId,
    String? sourceComplaintId,
    String? establishmentName,
    String? establishmentAddress,
    String? district,
    String? jurisdiction,
    String? sellerOrManufacturer,
    String? brandName,
    String? barcode,
    String? batchNumber,
    String? inspectionLocation,
    String? inspectionNotes,
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now().toUtc();
    final code =
        'INS-${now.year}-${(1000 + (now.millisecondsSinceEpoch % 8999))}';
    final clientUuid = _uuid.v4();
    final refDate = now.toIso8601String().split('T').first;

    await db.transaction(() async {
      await db
          .into(db.inspections)
          .insert(
            InspectionsCompanion.insert(
              id: id,
              inspectionCode: code,
              inspectorId: inspectorId,
              packageId: Value(packageId),
              sourceComplaintId: Value(sourceComplaintId),
              offlineClientUuid: clientUuid,
              productName: productName,
              category: category,
              packageType: packageType,
              saleChannel: Value(saleChannel),
              referenceDate: refDate,
              overallStatus: const Value('DRAFT'),
              establishmentName: Value(establishmentName),
              establishmentAddress: Value(establishmentAddress),
              district: Value(district),
              jurisdiction: Value(jurisdiction),
              sellerOrManufacturer: Value(sellerOrManufacturer),
              brandName: Value(brandName),
              barcode: Value(barcode),
              batchNumber: Value(batchNumber),
              inspectionLocation: Value(inspectionLocation),
              inspectionNotes: Value(inspectionNotes),
              syncState: const Value('LOCAL_ONLY'),
              createdAt: now,
            ),
          );

      if (sourceComplaintId != null) {
        await (db.update(
          db.complaints,
        )..where((t) => t.id.equals(sourceComplaintId))).write(
          ComplaintsCompanion(
            currentStatus: const Value('INSPECTION_REQUIRED'),
            updatedAt: Value(now),
          ),
        );
      }

      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              id: _uuid.v4(),
              actorId: inspectorId,
              actorRole: 'INSPECTOR',
              entityType: 'INSPECTION',
              entityId: id,
              action: 'CREATED_DRAFT',
              note: Value('Created local draft for $productName'),
              createdAt: now,
            ),
          );
    });

    return id;
  }

  Future<void> updateDraftInspection({
    required String inspectionId,
    required String inspectorId,
    required String productName,
    required String category,
    required String packageType,
    required String saleChannel,
    String? establishmentName,
    String? establishmentAddress,
    String? district,
    String? jurisdiction,
    String? sellerOrManufacturer,
    String? brandName,
    String? barcode,
    String? batchNumber,
    String? inspectionLocation,
    String? inspectionNotes,
  }) async {
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await (db.update(
        db.inspections,
      )..where((t) => t.id.equals(inspectionId))).write(
        InspectionsCompanion(
          productName: Value(productName),
          category: Value(category),
          packageType: Value(packageType),
          saleChannel: Value(saleChannel),
          establishmentName: Value(establishmentName),
          establishmentAddress: Value(establishmentAddress),
          district: Value(district),
          jurisdiction: Value(jurisdiction),
          sellerOrManufacturer: Value(sellerOrManufacturer),
          brandName: Value(brandName),
          barcode: Value(barcode),
          batchNumber: Value(batchNumber),
          inspectionLocation: Value(inspectionLocation),
          inspectionNotes: Value(inspectionNotes),
        ),
      );
      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              id: _uuid.v4(),
              actorId: inspectorId,
              actorRole: 'INSPECTOR',
              entityType: 'INSPECTION',
              entityId: inspectionId,
              action: 'UPDATED_DRAFT',
              note: Value('Updated draft metadata for $productName'),
              createdAt: now,
            ),
          );
    });
  }

  Future<Inspection?> getInspectionById(String inspectionId) {
    return (db.select(
      db.inspections,
    )..where((t) => t.id.equals(inspectionId))).getSingleOrNull();
  }

  Future<WeightVerification?> getWeightVerification(String inspectionId) {
    return (db.select(
      db.weightVerifications,
    )..where((t) => t.inspectionId.equals(inspectionId))).getSingleOrNull();
  }

  Future<List<InspectorReview>> getReviewsForInspection(String inspectionId) {
    return (db.select(db.inspectorReviews)
          ..where((t) => t.inspectionId.equals(inspectionId))
          ..orderBy([(t) => OrderingTerm.desc(t.reviewedAt)]))
        .get();
  }

  Future<List<AuditLog>> getAuditLogsForInspection(String inspectionId) {
    return (db.select(db.auditLogs)
          ..where((t) => t.entityId.equals(inspectionId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Future<List<ValidationResult>> getValidationsForInspection(
    String inspectionId,
  ) {
    return (db.select(db.validationResults)
          ..where((t) => t.inspectionId.equals(inspectionId))
          ..orderBy([(t) => OrderingTerm.desc(t.evaluatedAt)]))
        .get();
  }

  Future<String> savePanelImage({
    required String inspectionId,
    required String panelType,
    required List<int> imageBytes,
    required String iqaStatus,
    double? blurScore,
    double? glarePct,
    double? luminanceMean,
  }) async {
    final relPath = await storage.saveInspectionPanelImage(
      inspectionId: inspectionId,
      panelType: panelType,
      bytes: imageBytes,
    );
    final imgId = _uuid.v4();
    await db
        .into(db.inspectionImages)
        .insert(
          InspectionImagesCompanion.insert(
            id: imgId,
            inspectionId: inspectionId,
            panelType: panelType,
            localFilePath: relPath,
            fileSizeBytes: imageBytes.length,
            iqaStatus: iqaStatus,
            blurScore: Value(blurScore),
            glarePct: Value(glarePct),
            luminanceMean: Value(luminanceMean),
            capturedAt: DateTime.now().toUtc(),
          ),
        );
    return imgId;
  }

  Future<List<InspectionImage>> getPanelImagesForInspection(
    String inspectionId,
  ) {
    return (db.select(db.inspectionImages)
          ..where((t) => t.inspectionId.equals(inspectionId))
          ..orderBy([(t) => OrderingTerm.asc(t.capturedAt)]))
        .get();
  }

  Future<void> deletePanelImage({
    required String imageId,
    required String inspectorId,
  }) async {
    final existing = await (db.select(
      db.inspectionImages,
    )..where((t) => t.id.equals(imageId))).getSingleOrNull();
    if (existing == null) return;

    await storage.deleteRelativePath(existing.localFilePath);
    await db.transaction(() async {
      await (db.delete(
        db.inspectionImages,
      )..where((t) => t.id.equals(imageId))).go();
      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              id: _uuid.v4(),
              actorId: inspectorId,
              actorRole: 'INSPECTOR',
              entityType: 'INSPECTION_IMAGE',
              entityId: imageId,
              action: 'DELETED_IMAGE',
              note: Value(
                'Removed ${existing.panelType} panel image for retake',
              ),
              createdAt: DateTime.now().toUtc(),
            ),
          );
    });
  }

  Future<void> saveValidationResults({
    required String inspectionId,
    required List<
      ({
        String ruleVersionId,
        String? declarationId,
        String status,
        String explanation,
      })
    >
    results,
  }) async {
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await (db.delete(
        db.validationResults,
      )..where((t) => t.inspectionId.equals(inspectionId))).go();
      for (final r in results) {
        await db
            .into(db.validationResults)
            .insert(
              ValidationResultsCompanion.insert(
                id: _uuid.v4(),
                inspectionId: inspectionId,
                legalRuleVersionId: r.ruleVersionId,
                declarationId: Value(r.declarationId),
                status: r.status,
                explanation: r.explanation,
                evaluatedAt: now,
              ),
            );
      }
    });
  }

  Future<void> saveEngineValidationResults({
    required String inspectionId,
    required LegalRuleBundleEvaluation evaluation,
    bool isReevaluation = false,
  }) async {
    await LegalRuleRepository(db).ensureVerifiedCatalogSeeded();
    await db.transaction(() async {
      if (!isReevaluation) {
        await (db.delete(db.validationResults)..where(
              (t) =>
                  t.inspectionId.equals(inspectionId) &
                  t.isReevaluation.equals(false),
            ))
            .go();
      }
      for (final r in evaluation.results) {
        final primaryDeclId = r.evidenceReferences.isNotEmpty
            ? r.evidenceReferences.first.declarationId
            : null;
        final evSummary = r.evidenceReferences
            .map(
              (e) => {
                'fieldKey': e.fieldKey,
                'extracted': e.extractedValue,
                'corrected': e.correctedValue,
                'ocrConfidence': e.ocrConfidence,
                'originTier': e.originTier,
              },
            )
            .toList();
        await db
            .into(db.validationResults)
            .insert(
              ValidationResultsCompanion.insert(
                id: _uuid.v4(),
                inspectionId: inspectionId,
                legalRuleVersionId: r.versionId,
                declarationId: Value(primaryDeclId),
                status: r.status.code,
                explanation: r.explanation,
                referenceDate: Value(r.referenceDate),
                inputValuesJson: Value(jsonEncode(r.inputValuesUsed)),
                evidenceRefsJson: Value(jsonEncode(evSummary)),
                isReevaluation: Value(isReevaluation),
                evaluatedAt: r.evaluatedAtUtc,
              ),
            );
      }
    });
  }

  Future<void> saveInspectorReview({
    required String inspectionId,
    required String inspectorId,
    required String decision,
    required String previousStatus,
    required String newStatus,
    required String rationale,
    String? violationId,
  }) async {
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await db
          .into(db.inspectorReviews)
          .insert(
            InspectorReviewsCompanion.insert(
              id: _uuid.v4(),
              inspectionId: inspectionId,
              violationId: Value(violationId),
              inspectorId: inspectorId,
              decision: decision,
              previousStatus: previousStatus,
              newStatus: newStatus,
              rationale: rationale,
              reviewedAt: now,
            ),
          );

      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              id: _uuid.v4(),
              actorId: inspectorId,
              actorRole: 'INSPECTOR',
              entityType: 'INSPECTION',
              entityId: inspectionId,
              action: decision,
              previousStateJson: Value(jsonEncode({'status': previousStatus})),
              newStateJson: Value(jsonEncode({'status': newStatus})),
              note: Value(rationale),
              createdAt: now,
            ),
          );
    });
  }

  Future<void> saveWeightVerification({
    required String inspectionId,
    required double declaredQtyValue,
    required String declaredQtyUnit,
    required double measuredWeightValue,
    required String measuredUnit,
    required String scaleIdentifier,
    String? remarks,
    String legalBasisStatus = 'MANUAL_REVIEW_REQUIRED',
  }) async {
    final now = DateTime.now().toUtc();
    await db
        .into(db.weightVerifications)
        .insertOnConflictUpdate(
          WeightVerificationsCompanion.insert(
            id: _uuid.v4(),
            inspectionId: inspectionId,
            declaredQtyValue: declaredQtyValue,
            declaredQtyUnit: declaredQtyUnit,
            measuredWeightValue: measuredWeightValue,
            measuredUnit: measuredUnit,
            scaleIdentifier: scaleIdentifier,
            remarks: Value(remarks),
            legalBasisStatus: Value(legalBasisStatus),
            measuredAt: now,
          ),
        );
  }

  Future<String> finalizeInspection({
    required String inspectionId,
    required String inspectorId,
    required String finalStatus, // CONFIRMED_VIOLATION | COMPLIANT | OVERRIDE_COMPLIANT | PENDING_REVIEW
    required String ruleBundleVersion,
    required List<Map<String, dynamic>> ruleSnapshot,
    required List<Map<String, dynamic>> ocrSnapshot,
  }) async {
    final now = DateTime.now().toUtc();
    final ruleJson = jsonEncode(ruleSnapshot);
    final ocrJson = jsonEncode(ocrSnapshot);
    final sha256Hash = sha256
        .convert(
          utf8.encode('$inspectionId|$ruleBundleVersion|$ruleJson|$ocrJson'),
        )
        .toString();

    await db.transaction(() async {
      await db
          .into(db.inspectionSnapshots)
          .insertOnConflictUpdate(
            InspectionSnapshotsCompanion.insert(
              id: _uuid.v4(),
              inspectionId: inspectionId,
              resolvedRuleBundleVersion: ruleBundleVersion,
              ruleSnapshotJson: ruleJson,
              ocrSnapshotJson: ocrJson,
              sha256Hash: sha256Hash,
              createdAt: now,
            ),
          );

      await (db.update(
        db.inspections,
      )..where((t) => t.id.equals(inspectionId))).write(
        InspectionsCompanion(
          overallStatus: Value(finalStatus),
          syncState: const Value('LOCAL_ONLY'),
          finalizedAt: Value(now),
        ),
      );

      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              id: _uuid.v4(),
              actorId: inspectorId,
              actorRole: 'INSPECTOR',
              entityType: 'INSPECTION',
              entityId: inspectionId,
              action: 'FINALIZED_LOCAL',
              newStateJson: Value(
                jsonEncode({'status': finalStatus, 'sha256': sha256Hash}),
              ),
              createdAt: now,
            ),
          );
    });

    return sha256Hash;
  }

  Future<List<Inspection>> listInspections({
    String? query,
    String? status,
    String? jurisdiction,
    String? datePrefix,
  }) async {
    final all = await (db.select(
      db.inspections,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
    return all.where((row) {
      final matchesStatus =
          status == null || status == 'All' || row.overallStatus == status;
      final matchesJur =
          jurisdiction == null ||
          jurisdiction == 'All' ||
          (row.jurisdiction ?? '').toLowerCase() == jurisdiction.toLowerCase();
      final matchesDate =
          datePrefix == null ||
          datePrefix.trim().isEmpty ||
          row.referenceDate.startsWith(datePrefix.trim());
      final q = (query ?? '').trim().toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          row.productName.toLowerCase().contains(q) ||
          row.inspectionCode.toLowerCase().contains(q) ||
          row.category.toLowerCase().contains(q) ||
          (row.establishmentName ?? '').toLowerCase().contains(q) ||
          (row.district ?? '').toLowerCase().contains(q) ||
          (row.jurisdiction ?? '').toLowerCase().contains(q);
      return matchesStatus && matchesJur && matchesDate && matchesQuery;
    }).toList();
  }

  Future<InspectionSnapshot?> getSnapshotForInspection(String inspectionId) {
    return (db.select(
      db.inspectionSnapshots,
    )..where((t) => t.inspectionId.equals(inspectionId))).getSingleOrNull();
  }
}

class OcrRepository {
  OcrRepository(this.db);
  final AppDatabase db;

  Future<void> saveSimulatedOcrExtraction({
    required String inspectionId,
    required String inspectionImageId,
    required List<
      ({
        String fieldKey,
        String value,
        double confidence,
        Map<String, num> bbox,
      })
    >
    fields,
  }) async {
    final now = DateTime.now().toUtc();
    final extractionId = _uuid.v4();
    final meanConf = fields.isEmpty
        ? 0.0
        : fields.map((f) => f.confidence).reduce((a, b) => a + b) /
              fields.length;

    await db.transaction(() async {
      await db
          .into(db.ocrExtractions)
          .insert(
            OcrExtractionsCompanion.insert(
              id: extractionId,
              inspectionImageId: inspectionImageId,
              engineName: 'PHASE_4B_DEMO_INTERFACE',
              rawPayloadJson: jsonEncode({
                'simulated': true,
                'count': fields.length,
              }),
              meanConfidence: Value(meanConf),
              processingMs: const Value(42),
              extractedAt: now,
            ),
          );

      await (db.delete(
        db.extractedDeclarations,
      )..where((t) => t.inspectionId.equals(inspectionId))).go();

      for (final f in fields) {
        await db
            .into(db.extractedDeclarations)
            .insert(
              ExtractedDeclarationsCompanion.insert(
                id: _uuid.v4(),
                inspectionId: inspectionId,
                ocrExtractionId: Value(extractionId),
                fieldKey: f.fieldKey,
                extractedValue: f.value,
                confidence: f.confidence,
                bboxJson: jsonEncode(f.bbox),
                originTier: const Value('AI_SUGGESTION'),
                updatedAt: now,
              ),
            );
      }
    });
  }

  Future<OcrExtraction?> getLatestExtractionForImage({
    required String inspectionImageId,
    required String engineName,
  }) {
    return (db.select(db.ocrExtractions)
          ..where(
            (t) =>
                t.inspectionImageId.equals(inspectionImageId) &
                t.engineName.equals(engineName),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.extractedAt)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<String> saveOcrExtractionRecord({
    required String inspectionImageId,
    required OcrRecognitionResult result,
  }) async {
    final extractionId = _uuid.v4();
    await db
        .into(db.ocrExtractions)
        .insert(
          OcrExtractionsCompanion.insert(
            id: extractionId,
            inspectionImageId: inspectionImageId,
            engineName: result.engineName,
            rawPayloadJson: jsonEncode(result.toRawPayloadJson()),
            meanConfidence: Value(result.meanOcrConfidence),
            processingMs: Value(result.processingMs),
            extractedAt: DateTime.now().toUtc(),
          ),
        );
    return extractionId;
  }

  Future<void> saveCandidateDeclarations({
    required String inspectionId,
    required Map<String, String> extractionIdByImageId,
    required List<CandidateDeclaration> candidates,
  }) async {
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await (db.delete(
        db.extractedDeclarations,
      )..where((t) => t.inspectionId.equals(inspectionId))).go();

      for (final c in candidates) {
        final extId = c.sourceImageId != null
            ? extractionIdByImageId[c.sourceImageId!]
            : null;
        await db
            .into(db.extractedDeclarations)
            .insert(
              ExtractedDeclarationsCompanion.insert(
                id: _uuid.v4(),
                inspectionId: inspectionId,
                ocrExtractionId: Value(extId),
                sourceImageId: Value(c.sourceImageId),
                fieldKey: c.fieldKey,
                extractedValue: c.extractedValue,
                confidence: c.ocrConfidence ?? c.fieldExtractionConfidence,
                ocrConfidence: Value(c.ocrConfidence),
                fieldExtractionConfidence: Value(c.fieldExtractionConfidence),
                extractionStatus: Value(c.status.dbValue),
                scriptCode: Value(c.scriptCode),
                bboxJson: jsonEncode(c.boundingBox?.toJson() ?? {}),
                originTier: const Value('AI_SUGGESTION'),
                updatedAt: now,
              ),
            );
      }
    });
  }

  Future<void> updateDeclarationValue({
    required String declarationId,
    required String correctedValue,
    required String originTier, // USER_CORRECTION | INSPECTOR_CONFIRMED
    String? extractionStatus,
  }) async {
    await (db.update(
      db.extractedDeclarations,
    )..where((t) => t.id.equals(declarationId))).write(
      ExtractedDeclarationsCompanion(
        correctedValue: Value(correctedValue),
        originTier: Value(originTier),
        extractionStatus: extractionStatus != null
            ? Value(extractionStatus)
            : const Value.absent(),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<List<OcrExtraction>> getExtractionsForInspectionImages(
    List<String> imageIds,
  ) {
    if (imageIds.isEmpty) return Future.value(const []);
    return (db.select(db.ocrExtractions)
          ..where((t) => t.inspectionImageId.isIn(imageIds))
          ..orderBy([(t) => OrderingTerm.desc(t.extractedAt)]))
        .get();
  }

  Future<List<ExtractedDeclaration>> getDeclarationsForInspection(
    String inspectionId,
  ) {
    return (db.select(
      db.extractedDeclarations,
    )..where((t) => t.inspectionId.equals(inspectionId))).get();
  }
}

class ProductRepository {
  ProductRepository(this.db);
  final AppDatabase db;

  Future<List<Product>> listProducts() => db.select(db.products).get();

  Future<Product?> findByGtin(String gtin) {
    return (db.select(
      db.products,
    )..where((t) => t.gtinBarcode.equals(gtin))).getSingleOrNull();
  }

  Future<List<Package>> listPackages() => db.select(db.packages).get();
}

class ComplaintRepository {
  ComplaintRepository(this.db);
  final AppDatabase db;

  Future<String> submitComplaint({
    required String customerId,
    required String productName,
    required String category,
    required String storeLocation,
    required String reason,
    required String description,
    String? productId,
    String priority = 'Medium',
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now().toUtc();
    final code =
        'CMP-${now.year}-${(4100 + (now.millisecondsSinceEpoch % 5800))}';

    await db.transaction(() async {
      await db
          .into(db.complaints)
          .insert(
            ComplaintsCompanion.insert(
              id: id,
              complaintCode: code,
              customerId: customerId,
              productId: Value(productId),
              productName: productName,
              category: category,
              storeLocation: storeLocation,
              reason: reason,
              description: description,
              priority: Value(priority),
              currentStatus: const Value('Submitted'),
              syncState: const Value('LOCAL_ONLY'),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db
          .into(db.complaintStatusHistory)
          .insert(
            ComplaintStatusHistoryCompanion.insert(
              id: _uuid.v4(),
              complaintId: id,
              newStatus: 'Submitted',
              changedBy: customerId,
              note: const Value('Submitted locally on device'),
              changedAt: now,
            ),
          );
    });
    return id;
  }

  Future<void> updateStatus({
    required String complaintId,
    required String actorId,
    required String newStatus,
    String? assignedInspectorId,
    String? note,
  }) async {
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      final existing = await (db.select(
        db.complaints,
      )..where((t) => t.id.equals(complaintId))).getSingle();

      await (db.update(
        db.complaints,
      )..where((t) => t.id.equals(complaintId))).write(
        ComplaintsCompanion(
          currentStatus: Value(newStatus),
          assignedInspectorId: assignedInspectorId != null
              ? Value(assignedInspectorId)
              : const Value.absent(),
          updatedAt: Value(now),
        ),
      );

      await db
          .into(db.complaintStatusHistory)
          .insert(
            ComplaintStatusHistoryCompanion.insert(
              id: _uuid.v4(),
              complaintId: complaintId,
              previousStatus: Value(existing.currentStatus),
              newStatus: newStatus,
              changedBy: actorId,
              note: Value(note),
              changedAt: now,
            ),
          );
    });
  }

  Future<void> updateComplaintManagement({
    required String complaintId,
    required String actorId,
    required String newStatus,
    String? newPriority,
    String? assignedInspectorId,
    required String note,
  }) async {
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      final existing = await (db.select(
        db.complaints,
      )..where((t) => t.id.equals(complaintId))).getSingle();

      await (db.update(
        db.complaints,
      )..where((t) => t.id.equals(complaintId))).write(
        ComplaintsCompanion(
          currentStatus: Value(newStatus),
          priority: newPriority != null
              ? Value(newPriority)
              : const Value.absent(),
          assignedInspectorId: assignedInspectorId != null
              ? Value(assignedInspectorId)
              : const Value.absent(),
          updatedAt: Value(now),
        ),
      );

      await db
          .into(db.complaintStatusHistory)
          .insert(
            ComplaintStatusHistoryCompanion.insert(
              id: _uuid.v4(),
              complaintId: complaintId,
              previousStatus: Value(existing.currentStatus),
              newStatus: newStatus,
              changedBy: actorId,
              note: Value(note),
              changedAt: now,
            ),
          );

      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              id: _uuid.v4(),
              actorId: actorId,
              actorRole: 'INSPECTOR',
              entityType: 'COMPLAINT',
              entityId: complaintId,
              action: 'COMPLAINT_UPDATED',
              previousStateJson: Value(
                jsonEncode({
                  'status': existing.currentStatus,
                  'priority': existing.priority,
                }),
              ),
              newStateJson: Value(
                jsonEncode({
                  'status': newStatus,
                  'priority': newPriority ?? existing.priority,
                }),
              ),
              note: Value(note),
              createdAt: now,
            ),
          );
    });
  }

  Future<List<ComplaintStatusHistoryData>> getComplaintHistory(
    String complaintId,
  ) {
    return (db.select(db.complaintStatusHistory)
          ..where((t) => t.complaintId.equals(complaintId))
          ..orderBy([(t) => OrderingTerm.desc(t.changedAt)]))
        .get();
  }

  Future<List<Complaint>> listComplaints({
    String? query,
    String? status,
  }) async {
    final all = await (db.select(
      db.complaints,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
    return all.where((c) {
      final matchesStatus =
          status == null || status == 'All' || c.currentStatus == status;
      final q = (query ?? '').trim().toLowerCase();
      final matchesQ =
          q.isEmpty ||
          c.complaintCode.toLowerCase().contains(q) ||
          c.productName.toLowerCase().contains(q) ||
          c.storeLocation.toLowerCase().contains(q) ||
          c.reason.toLowerCase().contains(q);
      return matchesStatus && matchesQ;
    }).toList();
  }
}

class InspectorProfileRepository {
  InspectorProfileRepository(this.db);
  final AppDatabase db;

  Future<User?> getInspectorProfile([String id = 'demo-inspector-1']) {
    return (db.select(
      db.users,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<void> updateInspectorProfile({
    required String id,
    required String fullName,
    String? designation,
    String? department,
    String? officeName,
    String? jurisdiction,
    String? district,
    String? stateName,
    String? phone,
    String? email,
  }) async {
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await (db.update(db.users)..where((t) => t.id.equals(id))).write(
        UsersCompanion(
          fullName: Value(fullName),
          designation: Value(designation),
          department: Value(department),
          officeName: Value(officeName),
          jurisdiction: Value(jurisdiction),
          district: Value(district),
          stateName: Value(stateName),
          phone: Value(phone),
          email: Value(email),
          updatedAt: Value(now),
        ),
      );
      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              id: _uuid.v4(),
              actorId: id,
              actorRole: 'INSPECTOR',
              entityType: 'INSPECTOR_PROFILE',
              entityId: id,
              action: 'PROFILE_UPDATED',
              note: Value('Updated local demo profile for $fullName'),
              createdAt: now,
            ),
          );
    });
  }
}

class LegalRuleRepository {
  LegalRuleRepository(this.db);
  final AppDatabase db;

  Future<void> ensureVerifiedCatalogSeeded() async {
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      final seenSources = <String>{};
      for (final rv in VerifiedRuleCatalog.allRules) {
        final srcId = rv.definition.sourceId;
        if (seenSources.add(srcId)) {
          await db
              .into(db.legalRuleSources)
              .insertOnConflictUpdate(
                LegalRuleSourcesCompanion.insert(
                  id: srcId,
                  sourceTitle: rv.definition.sourceReference,
                  authority:
                      'Department of Consumer Affairs / Gazette of India',
                  gazetteNotificationNo: Value(rv.definition.clauseReference),
                  officialUrl: 'https://consumeraffairs.gov.in/organisation-and-units/division/legal-metrology/legal-metrology-act-and-rules',
                  publishedDate: Value(rv.effectiveFrom),
                  retrievedAt: now,
                ),
              );
        }
        await db
            .into(db.legalRules)
            .insertOnConflictUpdate(
              LegalRulesCompanion.insert(
                id: rv.definition.ruleId,
                ruleCode: rv.definition.ruleCode,
                actOrRuleName: rv.definition.actOrRuleName,
                clauseReference: rv.definition.clauseReference,
                requiredDeclarationField:
                    rv.definition.requiredDeclarationField,
                createdAt: now,
              ),
            );
        await db
            .into(db.legalRuleVersions)
            .insertOnConflictUpdate(
              LegalRuleVersionsCompanion.insert(
                id: rv.versionId,
                legalRuleId: rv.definition.ruleId,
                sourceId: Value(srcId),
                versionTag: rv.versionTag,
                requirementText: rv.requirementText,
                exemptionsJson: Value(
                  jsonEncode({'description': rv.exemptionsDescription}),
                ),
                effectiveFrom: rv.effectiveFrom,
                effectiveTo: Value(rv.effectiveTo),
                verificationStatus: rv.verificationStatus.code,
                approvalStatus: Value(rv.approvalStatus.code),
                sha256Hash: rv.sha256Hash,
                createdAt: now,
              ),
            );
      }
    });
  }

  Future<List<LegalRuleVersion>> listRuleVersions() {
    return (db.select(
      db.legalRuleVersions,
    )..orderBy([(t) => OrderingTerm.desc(t.effectiveFrom)])).get();
  }
}

class SellerCheckRepository {
  SellerCheckRepository(this.db);
  final AppDatabase db;

  Future<String> saveCheck({
    required String sellerId,
    required String checkType,
    required String productName,
    required String category,
    required double preliminaryScore,
    required List<Map<String, dynamic>> findings,
  }) async {
    final id = _uuid.v4();
    await db
        .into(db.sellerLabelChecks)
        .insert(
          SellerLabelChecksCompanion.insert(
            id: id,
            sellerId: sellerId,
            checkType: checkType,
            productName: productName,
            category: category,
            preliminaryScore: Value(preliminaryScore),
            findingsJson: jsonEncode(findings),
            disclaimerAcknowledged: const Value(true),
            createdAt: DateTime.now().toUtc(),
          ),
        );
    return id;
  }

  Future<List<SellerLabelCheck>> listChecks() {
    return (db.select(
      db.sellerLabelChecks,
    )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();
  }
}

class OfflineSyncRepository {
  OfflineSyncRepository(this.db);
  final AppDatabase db;

  Future<bool> enqueueUnique({
    required String idempotencyKey,
    required String userId,
    required String entityType,
    required String entityId,
    required Map<String, dynamic> payload,
  }) async {
    final existing = await (db.select(
      db.offlineSyncQueue,
    )..where((t) => t.idempotencyKey.equals(idempotencyKey))).getSingleOrNull();
    if (existing != null) return false;

    await db
        .into(db.offlineSyncQueue)
        .insert(
          OfflineSyncQueueCompanion.insert(
            id: _uuid.v4(),
            idempotencyKey: idempotencyKey,
            userId: userId,
            entityType: entityType,
            entityId: entityId,
            payloadJson: jsonEncode(payload),
            syncStatus: const Value('PENDING'),
            localCreatedAt: DateTime.now().toUtc().toIso8601String(),
          ),
        );
    return true;
  }

  Future<List<OfflineSyncQueueData>> listQueue() {
    return (db.select(
      db.offlineSyncQueue,
    )..orderBy([(t) => OrderingTerm.desc(t.localCreatedAt)])).get();
  }
}

class ReportRepository {
  ReportRepository(this.db, this.storage);
  final AppDatabase db;
  final AppFileStorage storage;

  Future<ReportRecord> generateLocalReport({
    required String inspectionId,
    required String generatedBy,
    required String snapshotSha256,
    required String reportBody,
  }) async {
    final relPath = await storage.saveReportTextArtifact(
      inspectionId: inspectionId,
      content: reportBody,
    );
    final id = _uuid.v4();
    final now = DateTime.now().toUtc();
    await db
        .into(db.reportRecords)
        .insert(
          ReportRecordsCompanion.insert(
            id: id,
            inspectionId: inspectionId,
            generatedBy: generatedBy,
            localPdfPath: relPath,
            snapshotSha256: snapshotSha256,
            generatedAt: now,
          ),
        );
    return (db.select(
      db.reportRecords,
    )..where((t) => t.id.equals(id))).getSingle();
  }

  Future<ReportRecord> generatePdfReport({
    required String inspectionId,
    required String generatedBy,
    required InspectionPdfGenerator generator,
    String reportStatus = 'FINALIZED',
    String appVersion = '1.0.0+1',
    String? replayReason,
    List<String> unavailableHistoricalRules = const [],
  }) async {
    final inspection = await (db.select(
      db.inspections,
    )..where((t) => t.id.equals(inspectionId))).getSingleOrNull();
    if (inspection == null) {
      throw StateError('Inspection "$inspectionId" not found.');
    }

    final user = await (db.select(
      db.users,
    )..where((t) => t.id.equals(inspection.inspectorId))).getSingleOrNull();
    final snapshot = await (db.select(
      db.inspectionSnapshots,
    )..where((t) => t.inspectionId.equals(inspectionId))).getSingleOrNull();
    final images =
        await (db.select(db.inspectionImages)
              ..where((t) => t.inspectionId.equals(inspectionId))
              ..orderBy([(t) => OrderingTerm.asc(t.capturedAt)]))
            .get();
    final declarations = await (db.select(
      db.extractedDeclarations,
    )..where((t) => t.inspectionId.equals(inspectionId))).get();
    final validations = await (db.select(
      db.validationResults,
    )..where((t) => t.inspectionId.equals(inspectionId))).get();
    final ruleVersions = await db.select(db.legalRuleVersions).get();
    final rules = await db.select(db.legalRules).get();
    final reviews =
        await (db.select(db.inspectorReviews)
              ..where((t) => t.inspectionId.equals(inspectionId))
              ..orderBy([(t) => OrderingTerm.asc(t.reviewedAt)]))
            .get();
    final weights =
        await (db.select(db.weightVerifications)
              ..where((t) => t.inspectionId.equals(inspectionId))
              ..orderBy([(t) => OrderingTerm.asc(t.measuredAt)]))
            .get();
    final auditLogs =
        await (db.select(db.auditLogs)
              ..where((t) => t.entityId.equals(inspectionId))
              ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
            .get();

    String? locationText;
    if (inspection.sourceComplaintId != null) {
      final complaint =
          await (db.select(db.complaints)
                ..where((t) => t.id.equals(inspection.sourceComplaintId!)))
              .getSingleOrNull();
      locationText = complaint?.storeLocation;
    }

    final rvById = {for (final rv in ruleVersions) rv.id: rv};
    final ruleById = {for (final r in rules) r.id: r};
    final valEntries = validations.map((v) {
      final rv = rvById[v.legalRuleVersionId];
      final rule = rv != null ? ruleById[rv.legalRuleId] : null;
      String? evSummary;
      if (v.evidenceRefsJson != null && v.evidenceRefsJson!.isNotEmpty) {
        try {
          final list = jsonDecode(v.evidenceRefsJson!) as List<dynamic>;
          evSummary = list
              .map((e) {
                final m = e as Map<String, dynamic>;
                final orig = (m['extracted'] ?? '').toString();
                final corr = (m['corrected'] ?? '').toString();
                return '${m['fieldKey']}: ${corr.isNotEmpty ? '$corr (orig: $orig)' : orig}';
              })
              .join('; ');
        } catch (_) {
          evSummary = null;
        }
      }
      return ReportValidationEntry(
        result: v,
        ruleCode: rule?.ruleCode,
        clauseReference: rule?.clauseReference,
        versionTag: rv?.versionTag,
        verificationStatus: rv?.verificationStatus,
        approvalStatus: rv?.approvalStatus,
        evidenceSummary: evSummary,
      );
    }).toList();

    final evidenceList = <ReportImageEvidence>[];
    for (final img in images) {
      Uint8List? bytes;
      bool available = false;
      try {
        final file = await storage.resolveRelativePath(img.localFilePath);
        if (await file.exists()) {
          final raw = await file.readAsBytes();
          if (raw.isNotEmpty) {
            bytes = raw;
            available = true;
          }
        }
      } catch (_) {
        available = false;
      }
      evidenceList.add(
        ReportImageEvidence(image: img, bytes: bytes, fileAvailable: available),
      );
    }

    final reportId = _uuid.v4();
    final now = DateTime.now().toUtc();
    final payload = InspectionReportPayload(
      reportId: reportId,
      reportStatus: reportStatus,
      generatedAtUtc: now,
      appVersion: appVersion,
      inspection: inspection,
      inspectorName: user?.fullName ?? inspection.inspectorId,
      inspectorRole: 'INSPECTOR',
      snapshot: snapshot,
      images: evidenceList,
      declarations: declarations,
      validations: valEntries,
      reviews: reviews,
      weightVerifications: weights,
      auditLogs: auditLogs,
      locationText: locationText,
      replayReason: replayReason,
      unavailableHistoricalRules: unavailableHistoricalRules,
    );

    final pdfBytes = await generator.buildPdf(payload);
    final pdfSha = sha256.convert(pdfBytes).toString();
    final relPath = await storage.saveReportPdfArtifact(
      inspectionId: inspectionId,
      reportId: reportId,
      pdfBytes: pdfBytes,
    );

    await db.transaction(() async {
      await db
          .into(db.reportRecords)
          .insert(
            ReportRecordsCompanion.insert(
              id: reportId,
              inspectionId: inspectionId,
              snapshotId: Value(snapshot?.id),
              generatedBy: generatedBy,
              localPdfPath: relPath,
              snapshotSha256: snapshot?.sha256Hash ?? 'NOT_FINALIZED',
              pdfSha256: Value(pdfSha),
              fileSizeBytes: Value(pdfBytes.length),
              reportStatus: Value(reportStatus),
              generatedAt: now,
            ),
          );
      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              id: _uuid.v4(),
              actorId: generatedBy,
              actorRole: 'INSPECTOR',
              action: 'GENERATED_PDF_REPORT',
              entityType: 'REPORT',
              entityId: reportId,
              newStateJson: Value(
                jsonEncode({
                  'inspectionId': inspectionId,
                  'reportStatus': reportStatus,
                  'pdfSha256': pdfSha,
                  'snapshotSha256': snapshot?.sha256Hash,
                }),
              ),
              createdAt: now,
            ),
          );
    });

    return (db.select(
      db.reportRecords,
    )..where((t) => t.id.equals(reportId))).getSingle();
  }

  Future<List<ReportRecord>> listReportsForInspection(String inspectionId) {
    return (db.select(db.reportRecords)
          ..where((t) => t.inspectionId.equals(inspectionId))
          ..orderBy([(t) => OrderingTerm.desc(t.generatedAt)]))
        .get();
  }

  Future<({bool exists, bool validPdfHeader, bool hashMatches})>
  verifyReportFile(ReportRecord record) async {
    try {
      final file = await storage.resolveRelativePath(record.localPdfPath);
      if (!await file.exists()) {
        return (exists: false, validPdfHeader: false, hashMatches: false);
      }
      final bytes = await file.readAsBytes();
      final isPdf =
          bytes.length >= 5 &&
          bytes[0] == 0x25 && // %
          bytes[1] == 0x50 && // P
          bytes[2] == 0x44 && // D
          bytes[3] == 0x46 && // F
          bytes[4] == 0x2D; // -
      final actualHash = sha256.convert(bytes).toString();
      final hashOk = record.pdfSha256 == null || record.pdfSha256 == actualHash;
      return (exists: true, validPdfHeader: isPdf, hashMatches: hashOk);
    } catch (_) {
      return (exists: false, validPdfHeader: false, hashMatches: false);
    }
  }

  Future<void> deleteReportRecord({
    required String reportId,
    required String actorUserId,
  }) async {
    final existing = await (db.select(
      db.reportRecords,
    )..where((t) => t.id.equals(reportId))).getSingleOrNull();
    if (existing == null) return;

    await db.transaction(() async {
      await (db.delete(
        db.reportRecords,
      )..where((t) => t.id.equals(reportId))).go();
      await db
          .into(db.auditLogs)
          .insert(
            AuditLogsCompanion.insert(
              id: _uuid.v4(),
              actorId: actorUserId,
              actorRole: 'INSPECTOR',
              action: 'DELETED_REPORT',
              entityType: 'REPORT',
              entityId: reportId,
              previousStateJson: Value(
                jsonEncode({
                  'inspectionId': existing.inspectionId,
                  'localPdfPath': existing.localPdfPath,
                }),
              ),
              createdAt: DateTime.now().toUtc(),
            ),
          );
    });
    await storage.deleteRelativePath(existing.localPdfPath);
  }
}

// Riverpod Providers
final appFileStorageProvider = Provider<AppFileStorage>(
  (ref) => AppFileStorage(),
);

final inspectionRepoProvider = Provider<InspectionRepository>(
  (ref) => InspectionRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(appFileStorageProvider),
  ),
);
final ocrRepoProvider = Provider<OcrRepository>(
  (ref) => OcrRepository(ref.watch(appDatabaseProvider)),
);
final productRepoProvider = Provider<ProductRepository>(
  (ref) => ProductRepository(ref.watch(appDatabaseProvider)),
);
final complaintRepoProvider = Provider<ComplaintRepository>(
  (ref) => ComplaintRepository(ref.watch(appDatabaseProvider)),
);
final legalRuleRepoProvider = Provider<LegalRuleRepository>(
  (ref) => LegalRuleRepository(ref.watch(appDatabaseProvider)),
);
final sellerCheckRepoProvider = Provider<SellerCheckRepository>(
  (ref) => SellerCheckRepository(ref.watch(appDatabaseProvider)),
);
final offlineSyncRepoProvider = Provider<OfflineSyncRepository>(
  (ref) => OfflineSyncRepository(ref.watch(appDatabaseProvider)),
);
final reportRepoProvider = Provider<ReportRepository>(
  (ref) => ReportRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(appFileStorageProvider),
  ),
);
final inspectorProfileRepoProvider = Provider<InspectorProfileRepository>(
  (ref) => InspectorProfileRepository(ref.watch(appDatabaseProvider)),
);
