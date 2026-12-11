import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../features/ocr/domain/ocr_models.dart';
import '../database/app_database.dart';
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
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now().toUtc();
    final code =
        'INS-${now.year}-${(1000 + (now.millisecondsSinceEpoch % 8999))}';
    final clientUuid = _uuid.v4();
    final refDate = now.toIso8601String().split('T').first;

    await db.transaction(() async {
      await db.into(db.inspections).insert(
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
              syncState: const Value('LOCAL_ONLY'),
              createdAt: now,
            ),
          );

      if (sourceComplaintId != null) {
        await (db.update(db.complaints)
              ..where((t) => t.id.equals(sourceComplaintId)))
            .write(
          ComplaintsCompanion(
            currentStatus: const Value('Inspection Initiated'),
            updatedAt: Value(now),
          ),
        );
      }

      await db.into(db.auditLogs).insert(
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
    await db.into(db.inspectionImages).insert(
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

  Future<List<InspectionImage>> getPanelImagesForInspection(String inspectionId) {
    return (db.select(db.inspectionImages)
          ..where((t) => t.inspectionId.equals(inspectionId))
          ..orderBy([(t) => OrderingTerm.asc(t.capturedAt)]))
        .get();
  }

  Future<void> deletePanelImage({
    required String imageId,
    required String inspectorId,
  }) async {
    final existing = await (db.select(db.inspectionImages)
          ..where((t) => t.id.equals(imageId)))
        .getSingleOrNull();
    if (existing == null) return;

    await storage.deleteRelativePath(existing.localFilePath);
    await db.transaction(() async {
      await (db.delete(db.inspectionImages)..where((t) => t.id.equals(imageId)))
          .go();
      await db.into(db.auditLogs).insert(
            AuditLogsCompanion.insert(
              id: _uuid.v4(),
              actorId: inspectorId,
              actorRole: 'INSPECTOR',
              entityType: 'INSPECTION_IMAGE',
              entityId: imageId,
              action: 'DELETED_IMAGE',
              note: Value('Removed ${existing.panelType} panel image for retake'),
              createdAt: DateTime.now().toUtc(),
            ),
          );
    });
  }

  Future<void> saveValidationResults({
    required String inspectionId,
    required List<({String ruleVersionId, String? declarationId, String status, String explanation})> results,
  }) async {
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await (db.delete(db.validationResults)
            ..where((t) => t.inspectionId.equals(inspectionId)))
          .go();
      for (final r in results) {
        await db.into(db.validationResults).insert(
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
      await db.into(db.inspectorReviews).insert(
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

      await db.into(db.auditLogs).insert(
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
  }) async {
    final now = DateTime.now().toUtc();
    await db.into(db.weightVerifications).insertOnConflictUpdate(
          WeightVerificationsCompanion.insert(
            id: _uuid.v4(),
            inspectionId: inspectionId,
            declaredQtyValue: declaredQtyValue,
            declaredQtyUnit: declaredQtyUnit,
            measuredWeightValue: measuredWeightValue,
            measuredUnit: measuredUnit,
            scaleIdentifier: scaleIdentifier,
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
        .convert(utf8.encode('$inspectionId|$ruleBundleVersion|$ruleJson|$ocrJson'))
        .toString();

    await db.transaction(() async {
      await db.into(db.inspectionSnapshots).insertOnConflictUpdate(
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

      await (db.update(db.inspections)
            ..where((t) => t.id.equals(inspectionId)))
          .write(
        InspectionsCompanion(
          overallStatus: Value(finalStatus),
          syncState: const Value('LOCAL_ONLY'),
          finalizedAt: Value(now),
        ),
      );

      await db.into(db.auditLogs).insert(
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

  Future<List<Inspection>> listInspections({String? query, String? status}) async {
    final all = await (db.select(db.inspections)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
    return all.where((row) {
      final matchesStatus = status == null ||
          status == 'All' ||
          row.overallStatus == status;
      final q = (query ?? '').trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          row.productName.toLowerCase().contains(q) ||
          row.inspectionCode.toLowerCase().contains(q) ||
          row.category.toLowerCase().contains(q);
      return matchesStatus && matchesQuery;
    }).toList();
  }

  Future<InspectionSnapshot?> getSnapshotForInspection(String inspectionId) {
    return (db.select(db.inspectionSnapshots)
          ..where((t) => t.inspectionId.equals(inspectionId)))
        .getSingleOrNull();
  }
}

class OcrRepository {
  OcrRepository(this.db);
  final AppDatabase db;

  Future<void> saveSimulatedOcrExtraction({
    required String inspectionId,
    required String inspectionImageId,
    required List<({String fieldKey, String value, double confidence, Map<String, num> bbox})> fields,
  }) async {
    final now = DateTime.now().toUtc();
    final extractionId = _uuid.v4();
    final meanConf = fields.isEmpty
        ? 0.0
        : fields.map((f) => f.confidence).reduce((a, b) => a + b) /
            fields.length;

    await db.transaction(() async {
      await db.into(db.ocrExtractions).insert(
            OcrExtractionsCompanion.insert(
              id: extractionId,
              inspectionImageId: inspectionImageId,
              engineName: 'PHASE_4B_DEMO_INTERFACE',
              rawPayloadJson: jsonEncode({'simulated': true, 'count': fields.length}),
              meanConfidence: Value(meanConf),
              processingMs: const Value(42),
              extractedAt: now,
            ),
          );

      await (db.delete(db.extractedDeclarations)
            ..where((t) => t.inspectionId.equals(inspectionId)))
          .go();

      for (final f in fields) {
        await db.into(db.extractedDeclarations).insert(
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
    await db.into(db.ocrExtractions).insert(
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
      await (db.delete(db.extractedDeclarations)
            ..where((t) => t.inspectionId.equals(inspectionId)))
          .go();

      for (final c in candidates) {
        final extId =
            c.sourceImageId != null ? extractionIdByImageId[c.sourceImageId!] : null;
        await db.into(db.extractedDeclarations).insert(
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
    await (db.update(db.extractedDeclarations)
          ..where((t) => t.id.equals(declarationId)))
        .write(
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
    return (db.select(db.extractedDeclarations)
          ..where((t) => t.inspectionId.equals(inspectionId)))
        .get();
  }
}

class ProductRepository {
  ProductRepository(this.db);
  final AppDatabase db;

  Future<List<Product>> listProducts() => db.select(db.products).get();

  Future<Product?> findByGtin(String gtin) {
    return (db.select(db.products)
          ..where((t) => t.gtinBarcode.equals(gtin)))
        .getSingleOrNull();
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
      await db.into(db.complaints).insert(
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

      await db.into(db.complaintStatusHistory).insert(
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
      final existing = await (db.select(db.complaints)
            ..where((t) => t.id.equals(complaintId)))
          .getSingle();

      await (db.update(db.complaints)..where((t) => t.id.equals(complaintId)))
          .write(
        ComplaintsCompanion(
          currentStatus: Value(newStatus),
          assignedInspectorId: assignedInspectorId != null
              ? Value(assignedInspectorId)
              : const Value.absent(),
          updatedAt: Value(now),
        ),
      );

      await db.into(db.complaintStatusHistory).insert(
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

  Future<List<Complaint>> listComplaints() {
    return (db.select(db.complaints)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }
}

class LegalRuleRepository {
  LegalRuleRepository(this.db);
  final AppDatabase db;

  Future<List<LegalRuleVersion>> listRuleVersions() {
    return (db.select(db.legalRuleVersions)
          ..orderBy([(t) => OrderingTerm.desc(t.effectiveFrom)]))
        .get();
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
    await db.into(db.sellerLabelChecks).insert(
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
    return (db.select(db.sellerLabelChecks)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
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
    final existing = await (db.select(db.offlineSyncQueue)
          ..where((t) => t.idempotencyKey.equals(idempotencyKey)))
        .getSingleOrNull();
    if (existing != null) return false;

    await db.into(db.offlineSyncQueue).insert(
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
    return (db.select(db.offlineSyncQueue)
          ..orderBy([(t) => OrderingTerm.desc(t.localCreatedAt)]))
        .get();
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
    await db.into(db.reportRecords).insert(
          ReportRecordsCompanion.insert(
            id: id,
            inspectionId: inspectionId,
            generatedBy: generatedBy,
            localPdfPath: relPath,
            snapshotSha256: snapshotSha256,
            generatedAt: now,
          ),
        );
    return (db.select(db.reportRecords)..where((t) => t.id.equals(id)))
        .getSingle();
  }
}

// Riverpod Providers
final appFileStorageProvider = Provider<AppFileStorage>((ref) => AppFileStorage());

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
