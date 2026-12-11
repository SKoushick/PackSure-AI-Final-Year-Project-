enum OcrScriptMode {
  latin('LATIN', 'English / Latin'),
  devanagari('DEVANAGARI', 'Hindi (Devanagari)'),
  tamilUnsupported('TAMIL_UNSUPPORTED', 'Tamil (Manual Transcription)');

  const OcrScriptMode(this.code, this.label);
  final String code;
  final String label;
}

enum ExtractionStatus {
  highConfidence('HIGH_CONFIDENCE', 'High Confidence'),
  lowConfidence('LOW_CONFIDENCE', 'Low Confidence'),
  manualReviewRequired('MANUAL_REVIEW_REQUIRED', 'Manual Review Required'),
  unableToExtract('UNABLE_TO_EXTRACT', 'Unable to Extract'),
  unsupportedScript('UNSUPPORTED_SCRIPT', 'Unsupported Script');

  const ExtractionStatus(this.dbValue, this.label);
  final String dbValue;
  final String label;

  static ExtractionStatus fromDb(String raw) {
    for (final v in ExtractionStatus.values) {
      if (v.dbValue == raw) return v;
    }
    return ExtractionStatus.manualReviewRequired;
  }
}

class OcrBoundingBox {
  const OcrBoundingBox({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    this.imageWidth = 0,
    this.imageHeight = 0,
  });

  final double left;
  final double top;
  final double width;
  final double height;
  final int imageWidth;
  final int imageHeight;

  Map<String, dynamic> toJson() => {
        'x': left,
        'y': top,
        'w': width,
        'h': height,
        if (imageWidth > 0) 'imgW': imageWidth,
        if (imageHeight > 0) 'imgH': imageHeight,
      };

  static OcrBoundingBox? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    final x = (json['x'] as num?)?.toDouble();
    final y = (json['y'] as num?)?.toDouble();
    final w = (json['w'] as num?)?.toDouble();
    final h = (json['h'] as num?)?.toDouble();
    if (x == null || y == null || w == null || h == null) return null;
    return OcrBoundingBox(
      left: x,
      top: y,
      width: w,
      height: h,
      imageWidth: (json['imgW'] as num?)?.toInt() ?? 0,
      imageHeight: (json['imgH'] as num?)?.toInt() ?? 0,
    );
  }
}

class OcrTextLine {
  const OcrTextLine({
    required this.text,
    required this.boundingBox,
    this.confidence,
    this.recognizedLanguages = const [],
  });

  final String text;
  final OcrBoundingBox boundingBox;

  /// Percentage 0..100 when supplied by ML Kit; null when unavailable.
  final double? confidence;
  final List<String> recognizedLanguages;

  Map<String, dynamic> toJson() => {
        'text': text,
        'bbox': boundingBox.toJson(),
        if (confidence != null) 'confidence': confidence,
        'languages': recognizedLanguages,
      };
}

class OcrTextBlock {
  const OcrTextBlock({
    required this.text,
    required this.boundingBox,
    required this.lines,
  });

  final String text;
  final OcrBoundingBox boundingBox;
  final List<OcrTextLine> lines;

  Map<String, dynamic> toJson() => {
        'text': text,
        'bbox': boundingBox.toJson(),
        'lines': lines.map((l) => l.toJson()).toList(),
      };
}

class OcrRecognitionResult {
  const OcrRecognitionResult({
    required this.scriptMode,
    required this.engineName,
    required this.fullText,
    required this.blocks,
    required this.processingMs,
    this.meanOcrConfidence,
    this.imageWidth = 0,
    this.imageHeight = 0,
    this.isUnsupportedScript = false,
    this.errorMessage,
  });

  final OcrScriptMode scriptMode;
  final String engineName;
  final String fullText;
  final List<OcrTextBlock> blocks;
  final int processingMs;

  /// Null when the recognizer did not supply line confidence values.
  final double? meanOcrConfidence;
  final int imageWidth;
  final int imageHeight;
  final bool isUnsupportedScript;
  final String? errorMessage;

  Map<String, dynamic> toRawPayloadJson() => {
        'scriptMode': scriptMode.code,
        'engineName': engineName,
        'fullText': fullText,
        'processingMs': processingMs,
        'meanOcrConfidence': meanOcrConfidence,
        'imageWidth': imageWidth,
        'imageHeight': imageHeight,
        'isUnsupportedScript': isUnsupportedScript,
        if (errorMessage != null) 'errorMessage': errorMessage,
        'blocks': blocks.map((b) => b.toJson()).toList(),
      };
}

class CandidateDeclaration {
  const CandidateDeclaration({
    required this.fieldKey,
    required this.extractedValue,
    required this.sourceImageId,
    required this.ocrConfidence,
    required this.fieldExtractionConfidence,
    required this.status,
    required this.scriptCode,
    this.boundingBox,
  });

  final String fieldKey;
  final String extractedValue;
  final String? sourceImageId;

  /// Null when recognizer does not provide confidence or extraction failed.
  final double? ocrConfidence;
  final double fieldExtractionConfidence;
  final ExtractionStatus status;
  final String scriptCode;
  final OcrBoundingBox? boundingBox;
}
