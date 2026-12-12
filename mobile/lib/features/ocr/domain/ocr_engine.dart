import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image/image.dart' as img;

import 'ocr_models.dart';

abstract class OnDeviceOcrEngine {
  Future<OcrRecognitionResult> recognizeImageFile({
    required String filePath,
    required OcrScriptMode scriptMode,
  });

  Future<void> dispose();
}

class MlKitOnDeviceOcrEngine implements OnDeviceOcrEngine {
  TextRecognizer? _latinRecognizer;
  TextRecognizer? _devanagariRecognizer;

  TextRecognizer _recognizerFor(OcrScriptMode mode) {
    if (mode == OcrScriptMode.devanagari) {
      return _devanagariRecognizer ??= TextRecognizer(
        script: TextRecognitionScript.devanagiri,
      );
    }
    return _latinRecognizer ??= TextRecognizer(
      script: TextRecognitionScript.latin,
    );
  }

  @override
  Future<OcrRecognitionResult> recognizeImageFile({
    required String filePath,
    required OcrScriptMode scriptMode,
  }) async {
    final sw = Stopwatch()..start();

    if (scriptMode == OcrScriptMode.tamilUnsupported) {
      sw.stop();
      return OcrRecognitionResult(
        scriptMode: scriptMode,
        engineName: 'MLKIT_V2_UNSUPPORTED_TAMIL',
        fullText: '',
        blocks: const [],
        processingMs: sw.elapsedMilliseconds,
        isUnsupportedScript: true,
        errorMessage: 'Automatic Tamil OCR is not supported by Google ML Kit Text Recognition v2. Preserve the image and use manual transcription.',
      );
    }

    final file = File(filePath);
    if (!await file.exists()) {
      sw.stop();
      return OcrRecognitionResult(
        scriptMode: scriptMode,
        engineName: 'MLKIT_V2_${scriptMode.code}',
        fullText: '',
        blocks: const [],
        processingMs: sw.elapsedMilliseconds,
        errorMessage: 'Image file not found on device storage.',
      );
    }

    final bytes = await file.readAsBytes();
    if (bytes.isEmpty) {
      sw.stop();
      return OcrRecognitionResult(
        scriptMode: scriptMode,
        engineName: 'MLKIT_V2_${scriptMode.code}',
        fullText: '',
        blocks: const [],
        processingMs: sw.elapsedMilliseconds,
        errorMessage: 'Image file is empty or unreadable.',
      );
    }

    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      sw.stop();
      return OcrRecognitionResult(
        scriptMode: scriptMode,
        engineName: 'MLKIT_V2_${scriptMode.code}',
        fullText: '',
        blocks: const [],
        processingMs: sw.elapsedMilliseconds,
        errorMessage: 'Corrupt or unsupported image format.',
      );
    }

    final imgW = decoded.width;
    final imgH = decoded.height;

    try {
      final recognizer = _recognizerFor(scriptMode);
      final inputImage = InputImage.fromFilePath(filePath);
      final recognized = await recognizer.processImage(inputImage);
      sw.stop();

      final confidences = <double>[];
      final blocks = <OcrTextBlock>[];

      for (final b in recognized.blocks) {
        final lines = <OcrTextLine>[];
        for (final l in b.lines) {
          final double? lineConfPct = l.confidence != null
              ? (l.confidence! * 100.0)
              : null;
          if (lineConfPct != null) {
            confidences.add(lineConfPct);
          }
          lines.add(
            OcrTextLine(
              text: l.text,
              boundingBox: OcrBoundingBox(
                left: l.boundingBox.left,
                top: l.boundingBox.top,
                width: l.boundingBox.width,
                height: l.boundingBox.height,
                imageWidth: imgW,
                imageHeight: imgH,
              ),
              confidence: lineConfPct,
              recognizedLanguages: l.recognizedLanguages,
            ),
          );
        }
        blocks.add(
          OcrTextBlock(
            text: b.text,
            boundingBox: OcrBoundingBox(
              left: b.boundingBox.left,
              top: b.boundingBox.top,
              width: b.boundingBox.width,
              height: b.boundingBox.height,
              imageWidth: imgW,
              imageHeight: imgH,
            ),
            lines: lines,
          ),
        );
      }

      final double? meanConf = confidences.isEmpty
          ? null
          : confidences.reduce((a, b) => a + b) / confidences.length;

      return OcrRecognitionResult(
        scriptMode: scriptMode,
        engineName: 'MLKIT_V2_${scriptMode.code}',
        fullText: recognized.text,
        blocks: blocks,
        processingMs: sw.elapsedMilliseconds,
        meanOcrConfidence: meanConf,
        imageWidth: imgW,
        imageHeight: imgH,
      );
    } catch (e) {
      sw.stop();
      return OcrRecognitionResult(
        scriptMode: scriptMode,
        engineName: 'MLKIT_V2_${scriptMode.code}',
        fullText: '',
        blocks: const [],
        processingMs: sw.elapsedMilliseconds,
        imageWidth: imgW,
        imageHeight: imgH,
        errorMessage: 'On-device OCR failed: $e',
      );
    }
  }

  @override
  Future<void> dispose() async {
    await _latinRecognizer?.close();
    await _devanagariRecognizer?.close();
    _latinRecognizer = null;
    _devanagariRecognizer = null;
  }
}

final ocrEngineProvider = Provider<OnDeviceOcrEngine>((ref) {
  final engine = MlKitOnDeviceOcrEngine();
  ref.onDispose(() {
    engine.dispose();
  });
  return engine;
});
