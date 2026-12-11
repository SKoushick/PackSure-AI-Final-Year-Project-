import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/repositories/packsure_repositories.dart';
import '../../../core/storage/app_file_storage.dart';
import 'declaration_field_extractor.dart';
import 'ocr_engine.dart';
import 'ocr_models.dart';

class InspectionOcrRunSummary {
  const InspectionOcrRunSummary({
    required this.panelResults,
    required this.candidates,
    required this.reusedCachedCount,
  });

  final List<PanelOcrInput> panelResults;
  final List<CandidateDeclaration> candidates;
  final int reusedCachedCount;
}

class InspectionOcrService {
  InspectionOcrService({
    required this.ocrEngine,
    required this.extractor,
    required this.ocrRepository,
    required this.fileStorage,
  });

  final OnDeviceOcrEngine ocrEngine;
  final DeclarationFieldExtractor extractor;
  final OcrRepository ocrRepository;
  final AppFileStorage fileStorage;

  Future<InspectionOcrRunSummary> processInspectionImages({
    required String inspectionId,
    required List<InspectionImage> panelImages,
    required OcrScriptMode scriptMode,
    bool forceReprocess = false,
  }) async {
    final expectedEngine = scriptMode == OcrScriptMode.tamilUnsupported
        ? 'MLKIT_V2_UNSUPPORTED_TAMIL'
        : 'MLKIT_V2_${scriptMode.code}';

    final panelInputs = <PanelOcrInput>[];
    final extractionIdByImageId = <String, String>{};
    var reusedCount = 0;

    for (final img in panelImages) {
      OcrRecognitionResult? result;
      String? extractionId;

      if (!forceReprocess) {
        final cached = await ocrRepository.getLatestExtractionForImage(
          inspectionImageId: img.id,
          engineName: expectedEngine,
        );
        if (cached != null) {
          result = _decodeCachedPayload(cached.rawPayloadJson, scriptMode);
          if (result != null) {
            extractionId = cached.id;
            reusedCount++;
          }
        }
      }

      if (result == null) {
        final file = await fileStorage.resolveRelativePath(img.localFilePath);
        result = await ocrEngine.recognizeImageFile(
          filePath: file.path,
          scriptMode: scriptMode,
        );
        extractionId = await ocrRepository.saveOcrExtractionRecord(
          inspectionImageId: img.id,
          result: result,
        );
      }

      extractionIdByImageId[img.id] = extractionId!;
      panelInputs.add(
        PanelOcrInput(
          imageId: img.id,
          panelType: img.panelType,
          ocr: result,
        ),
      );
    }

    final candidates = extractor.extractCandidates(panelInputs);
    await ocrRepository.saveCandidateDeclarations(
      inspectionId: inspectionId,
      extractionIdByImageId: extractionIdByImageId,
      candidates: candidates,
    );

    return InspectionOcrRunSummary(
      panelResults: panelInputs,
      candidates: candidates,
      reusedCachedCount: reusedCount,
    );
  }

  OcrRecognitionResult? _decodeCachedPayload(
    String rawJson,
    OcrScriptMode scriptMode,
  ) {
    try {
      final map = jsonDecode(rawJson) as Map<String, dynamic>;
      final rawBlocks = (map['blocks'] as List<dynamic>? ?? const []);
      final blocks = rawBlocks.map((bRaw) {
        final b = bRaw as Map<String, dynamic>;
        final rawLines = (b['lines'] as List<dynamic>? ?? const []);
        final lines = rawLines.map((lRaw) {
          final l = lRaw as Map<String, dynamic>;
          return OcrTextLine(
            text: (l['text'] as String?) ?? '',
            boundingBox:
                OcrBoundingBox.fromJson(l['bbox'] as Map<String, dynamic>?) ??
                    const OcrBoundingBox(left: 0, top: 0, width: 0, height: 0),
            confidence: (l['confidence'] as num?)?.toDouble(),
            recognizedLanguages:
                ((l['languages'] as List<dynamic>?) ?? const [])
                    .map((e) => e.toString())
                    .toList(),
          );
        }).toList();
        return OcrTextBlock(
          text: (b['text'] as String?) ?? '',
          boundingBox:
              OcrBoundingBox.fromJson(b['bbox'] as Map<String, dynamic>?) ??
                  const OcrBoundingBox(left: 0, top: 0, width: 0, height: 0),
          lines: lines,
        );
      }).toList();

      return OcrRecognitionResult(
        scriptMode: scriptMode,
        engineName: (map['engineName'] as String?) ?? 'MLKIT_V2_${scriptMode.code}',
        fullText: (map['fullText'] as String?) ?? '',
        blocks: blocks,
        processingMs: (map['processingMs'] as num?)?.toInt() ?? 0,
        meanOcrConfidence: (map['meanOcrConfidence'] as num?)?.toDouble(),
        imageWidth: (map['imageWidth'] as num?)?.toInt() ?? 0,
        imageHeight: (map['imageHeight'] as num?)?.toInt() ?? 0,
        isUnsupportedScript: (map['isUnsupportedScript'] as bool?) ?? false,
        errorMessage: map['errorMessage'] as String?,
      );
    } catch (_) {
      return null;
    }
  }
}

final inspectionOcrServiceProvider = Provider<InspectionOcrService>((ref) {
  return InspectionOcrService(
    ocrEngine: ref.watch(ocrEngineProvider),
    extractor: ref.watch(declarationFieldExtractorProvider),
    ocrRepository: ref.watch(ocrRepoProvider),
    fileStorage: ref.watch(appFileStorageProvider),
  );
});
