import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ocr_models.dart';

class PanelOcrInput {
  const PanelOcrInput({
    required this.imageId,
    required this.panelType,
    required this.ocr,
  });

  final String imageId;
  final String panelType;
  final OcrRecognitionResult ocr;
}

class _IndexedLine {
  const _IndexedLine({
    required this.imageId,
    required this.panelType,
    required this.scriptCode,
    required this.line,
  });

  final String imageId;
  final String panelType;
  final String scriptCode;
  final OcrTextLine line;
}

/// Deterministic regex + contextual parser for Packaged Commodities declarations.
/// Candidate extractions are never final legal findings and never invent missing values.
class DeclarationFieldExtractor {
  static const List<String> requiredFieldOrder = [
    'manufacturer',
    'product_name',
    'net_qty',
    'mrp',
    'mfg_date',
    'best_before',
    'consumer_care',
    'country_of_origin',
  ];

  List<CandidateDeclaration> extractCandidates(List<PanelOcrInput> panels) {
    if (panels.isEmpty) {
      return requiredFieldOrder
          .map(
            (key) => CandidateDeclaration(
              fieldKey: key,
              extractedValue: '',
              sourceImageId: null,
              ocrConfidence: null,
              fieldExtractionConfidence: 0.0,
              status: ExtractionStatus.unableToExtract,
              scriptCode: OcrScriptMode.latin.code,
            ),
          )
          .toList();
    }

    final allUnsupportedTamil =
        panels.every((p) => p.ocr.isUnsupportedScript);
    if (allUnsupportedTamil) {
      final primaryId = panels.first.imageId;
      return requiredFieldOrder
          .map(
            (key) => CandidateDeclaration(
              fieldKey: key,
              extractedValue: '',
              sourceImageId: primaryId,
              ocrConfidence: null,
              fieldExtractionConfidence: 0.0,
              status: ExtractionStatus.unsupportedScript,
              scriptCode: OcrScriptMode.tamilUnsupported.code,
            ),
          )
          .toList();
    }

    final lines = <_IndexedLine>[];
    for (final p in panels) {
      for (final b in p.ocr.blocks) {
        for (final l in b.lines) {
          final cleaned = l.text.trim();
          if (cleaned.isNotEmpty) {
            lines.add(
              _IndexedLine(
                imageId: p.imageId,
                panelType: p.panelType,
                scriptCode: p.ocr.scriptMode.code,
                line: l,
              ),
            );
          }
        }
      }
    }

    final defaultImageId = panels.first.imageId;
    final defaultScript = panels.first.ocr.scriptMode.code;

    return [
      _extractManufacturer(lines, defaultImageId, defaultScript),
      _extractProductName(lines, defaultImageId, defaultScript),
      _extractNetQty(lines, defaultImageId, defaultScript),
      _extractMrp(lines, defaultImageId, defaultScript),
      _extractMfgDate(lines, defaultImageId, defaultScript),
      _extractBestBefore(lines, defaultImageId, defaultScript),
      _extractConsumerCare(lines, defaultImageId, defaultScript),
      _extractCountryOfOrigin(lines, defaultImageId, defaultScript),
    ];
  }

  CandidateDeclaration _extractManufacturer(
    List<_IndexedLine> lines,
    String defaultImageId,
    String defaultScript,
  ) {
    final anchor = RegExp(
      r'(?:mfg\.?\s*by|mfd\.?\s*by|manufactured\s*by|packed\s*by|marketed\s*by|imported\s*by|निर्माता|पैकर|आयातक)\s*[:\-]?\s*(.+)',
      caseSensitive: false,
    );
    for (var i = 0; i < lines.length; i++) {
      final text = lines[i].line.text.trim();
      final m = anchor.firstMatch(text);
      if (m != null) {
        var val = (m.group(1) ?? '').trim();
        // Append next line if it looks like an address continuation (PIN / Pvt Ltd)
        if (i + 1 < lines.length &&
            lines[i + 1].imageId == lines[i].imageId &&
            !_looksLikeOtherFieldAnchor(lines[i + 1].line.text)) {
          final nextText = lines[i + 1].line.text.trim();
          if (RegExp(r'\b\d{6}\b|road|plot|midc|nagar|india|ltd|pvt',
                  caseSensitive: false)
              .hasMatch(nextText)) {
            val = val.isEmpty ? nextText : '$val, $nextText';
          }
        }
        if (val.isNotEmpty) {
          return _buildMatched(
            fieldKey: 'manufacturer',
            value: val,
            source: lines[i],
            fieldConfidence: 90.0,
          );
        }
      }
    }

    // Heuristic fallback: company suffix + PIN code on same line
    final company = RegExp(
      r'.*\b(?:Pvt\.?\s*Ltd\.?|Ltd\.?|LLP|Industries|Foods|Enterprises)\b.*',
      caseSensitive: false,
    );
    for (final l in lines) {
      if (company.hasMatch(l.line.text)) {
        return _buildMatched(
          fieldKey: 'manufacturer',
          value: l.line.text.trim(),
          source: l,
          fieldConfidence: 68.0,
        );
      }
    }

    return _missing('manufacturer', defaultImageId, defaultScript);
  }

  CandidateDeclaration _extractProductName(
    List<_IndexedLine> lines,
    String defaultImageId,
    String defaultScript,
  ) {
    final anchor = RegExp(
      r'(?:product\s*name|common\s*name|generic\s*name|commodity|उत्पाद\s*का\s*नाम)\s*[:\-]?\s*(.+)',
      caseSensitive: false,
    );
    for (final l in lines) {
      final m = anchor.firstMatch(l.line.text.trim());
      if (m != null && (m.group(1) ?? '').trim().isNotEmpty) {
        return _buildMatched(
          fieldKey: 'product_name',
          value: m.group(1)!.trim(),
          source: l,
          fieldConfidence: 90.0,
        );
      }
    }

    // Heuristic: first clean non-anchor line from FRONT panel (or any panel)
    final frontLines = lines.where((l) => l.panelType == 'FRONT').toList();
    final pool = frontLines.isNotEmpty ? frontLines : lines;
    for (final l in pool) {
      final t = l.line.text.trim();
      if (t.length >= 3 &&
          !_looksLikeOtherFieldAnchor(t) &&
          !RegExp(r'^[\d\s\W]+$').hasMatch(t)) {
        return _buildMatched(
          fieldKey: 'product_name',
          value: t,
          source: l,
          fieldConfidence: 65.0,
        );
      }
    }

    return _missing('product_name', defaultImageId, defaultScript);
  }

  CandidateDeclaration _extractNetQty(
    List<_IndexedLine> lines,
    String defaultImageId,
    String defaultScript,
  ) {
    final anchored = RegExp(
      r'(?:net\s*(?:qty|quantity|wt|weight|vol|volume)|शुद्ध\s*(?:मात्रा|वजन|भार))\s*[:\-]?\s*(\d+(?:\.\d+)?\s*(?:kg|g|gm|gms|grams|ml|l|ltr|litres|ग्राम|किग्रा|मिली|लीटर))(?=$|[\s,.;:)])',
      caseSensitive: false,
    );
    for (final l in lines) {
      final m = anchored.firstMatch(l.line.text);
      if (m != null) {
        return _buildMatched(
          fieldKey: 'net_qty',
          value: _normalizeUnitText(m.group(1)!.trim()),
          source: l,
          fieldConfidence: 94.0,
        );
      }
    }

    final bareQty = RegExp(
      r'\b(\d+(?:\.\d+)?\s*(?:kg|g|gm|gms|ml|l|ltr))\b',
      caseSensitive: false,
    );
    for (final l in lines) {
      final m = bareQty.firstMatch(l.line.text);
      if (m != null) {
        return _buildMatched(
          fieldKey: 'net_qty',
          value: _normalizeUnitText(m.group(1)!.trim()),
          source: l,
          fieldConfidence: 74.0,
        );
      }
    }

    return _missing('net_qty', defaultImageId, defaultScript);
  }

  CandidateDeclaration _extractMrp(
    List<_IndexedLine> lines,
    String defaultImageId,
    String defaultScript,
  ) {
    final anchored = RegExp(
      r'(?:M\.?R\.?P\.?|Max\.?\s*Retail\s*Price|अधिकतम\s*खुदरा\s*मूल्य)\s*(?:\([^)]*\))?\s*[:\-]?\s*(?:₹|Rs\.?|INR)?\s*(\d+(?:\.\d{1,2})?)',
      caseSensitive: false,
    );
    for (final l in lines) {
      final m = anchored.firstMatch(l.line.text);
      if (m != null) {
        final incl = RegExp(r'incl', caseSensitive: false)
                .hasMatch(l.line.text)
            ? ' (Incl. of all taxes)'
            : '';
        return _buildMatched(
          fieldKey: 'mrp',
          value: '₹${m.group(1)!}$incl',
          source: l,
          fieldConfidence: 95.0,
        );
      }
    }

    final currencyOnly = RegExp(r'(?:₹|Rs\.?)\s*(\d+(?:\.\d{1,2})?)',
        caseSensitive: false);
    for (final l in lines) {
      final m = currencyOnly.firstMatch(l.line.text);
      if (m != null) {
        return _buildMatched(
          fieldKey: 'mrp',
          value: '₹${m.group(1)!}',
          source: l,
          fieldConfidence: 72.0,
        );
      }
    }

    return _missing('mrp', defaultImageId, defaultScript);
  }

  CandidateDeclaration _extractMfgDate(
    List<_IndexedLine> lines,
    String defaultImageId,
    String defaultScript,
  ) {
    final anchor = RegExp(
      r'(?:PKD|MFD|Mfg\.?\s*Date|Packed\s*on|Date\s*of\s*Packing|निर्माण\s*तिथि|पैकिंग\s*तिथि)\s*[:\-]?\s*([A-Za-z0-9/\-\s]{4,16})',
      caseSensitive: false,
    );
    for (final l in lines) {
      final m = anchor.firstMatch(l.line.text);
      if (m != null && (m.group(1) ?? '').trim().isNotEmpty) {
        return _buildMatched(
          fieldKey: 'mfg_date',
          value: m.group(1)!.trim(),
          source: l,
          fieldConfidence: 90.0,
        );
      }
    }
    return _missing('mfg_date', defaultImageId, defaultScript);
  }

  CandidateDeclaration _extractBestBefore(
    List<_IndexedLine> lines,
    String defaultImageId,
    String defaultScript,
  ) {
    final anchor = RegExp(
      r'(?:Best\s*Before|Use\s*By|Expiry|EXP|सर्वोत्तम\s*उपयोग)\s*[:\-]?\s*(.+)',
      caseSensitive: false,
    );
    for (final l in lines) {
      final m = anchor.firstMatch(l.line.text.trim());
      if (m != null && (m.group(1) ?? '').trim().isNotEmpty) {
        return _buildMatched(
          fieldKey: 'best_before',
          value: m.group(1)!.trim(),
          source: l,
          fieldConfidence: 90.0,
        );
      }
    }
    return _missing('best_before', defaultImageId, defaultScript);
  }

  CandidateDeclaration _extractConsumerCare(
    List<_IndexedLine> lines,
    String defaultImageId,
    String defaultScript,
  ) {
    final anchor = RegExp(
      r'(?:Consumer\s*Care|Customer\s*Care|Feedback|Helpline|उपभोक्ता\s*सेवा)\s*[:\-]?\s*(.+)',
      caseSensitive: false,
    );
    for (final l in lines) {
      final m = anchor.firstMatch(l.line.text.trim());
      if (m != null && (m.group(1) ?? '').trim().isNotEmpty) {
        return _buildMatched(
          fieldKey: 'consumer_care',
          value: m.group(1)!.trim(),
          source: l,
          fieldConfidence: 90.0,
        );
      }
    }

    final contactPattern = RegExp(
      r'(?:\b1800[\-\s]?\d{3}[\-\s]?\d{3,4}\b|[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,})',
      caseSensitive: false,
    );
    for (final l in lines) {
      if (contactPattern.hasMatch(l.line.text)) {
        return _buildMatched(
          fieldKey: 'consumer_care',
          value: l.line.text.trim(),
          source: l,
          fieldConfidence: 76.0,
        );
      }
    }

    return _missing('consumer_care', defaultImageId, defaultScript);
  }

  CandidateDeclaration _extractCountryOfOrigin(
    List<_IndexedLine> lines,
    String defaultImageId,
    String defaultScript,
  ) {
    final anchor = RegExp(
      r'(?:Country\s*of\s*Origin|Origin|Made\s*in|Product\s*of|उत्पत्ति\s*का\s*देश)\s*[:\-]?\s*([A-Za-z\u0900-\u097F\s]{2,32})',
      caseSensitive: false,
    );
    for (final l in lines) {
      final m = anchor.firstMatch(l.line.text);
      if (m != null && (m.group(1) ?? '').trim().isNotEmpty) {
        return _buildMatched(
          fieldKey: 'country_of_origin',
          value: m.group(1)!.trim(),
          source: l,
          fieldConfidence: 92.0,
        );
      }
    }
    return _missing('country_of_origin', defaultImageId, defaultScript);
  }

  bool _looksLikeOtherFieldAnchor(String text) {
    return RegExp(
      r'^(?:M\.?R\.?P|Net\s*Q|PKD|MFD|Best\s*Before|Use\s*By|EXP|Consumer\s*Care|Customer\s*Care|Country\s*of\s*Origin|Mfg\.?\s*by)',
      caseSensitive: false,
    ).hasMatch(text.trim());
  }

  String _normalizeUnitText(String raw) {
    return raw
        .replaceAll(RegExp(r'\b(?:gms|gm|grams)\b', caseSensitive: false), 'g')
        .replaceAll('ग्राम', 'g')
        .replaceAll('किग्रा', 'kg')
        .replaceAll('मिली', 'ml')
        .replaceAll(RegExp(r'\b(?:ltr|litres)\b', caseSensitive: false), 'L')
        .replaceAll('लीटर', 'L');
  }

  CandidateDeclaration _buildMatched({
    required String fieldKey,
    required String value,
    required _IndexedLine source,
    required double fieldConfidence,
  }) {
    final double? ocrConf = source.line.confidence;
    final ExtractionStatus status;
    if (ocrConf == null) {
      status = ExtractionStatus.manualReviewRequired;
    } else if (ocrConf < 75.0 || fieldConfidence < 70.0) {
      status = ExtractionStatus.lowConfidence;
    } else if (fieldConfidence >= 85.0) {
      status = ExtractionStatus.highConfidence;
    } else {
      status = ExtractionStatus.manualReviewRequired;
    }

    return CandidateDeclaration(
      fieldKey: fieldKey,
      extractedValue: value,
      sourceImageId: source.imageId,
      ocrConfidence: ocrConf,
      fieldExtractionConfidence: fieldConfidence,
      status: status,
      scriptCode: source.scriptCode,
      boundingBox: source.line.boundingBox,
    );
  }

  CandidateDeclaration _missing(
    String fieldKey,
    String defaultImageId,
    String defaultScript,
  ) {
    return CandidateDeclaration(
      fieldKey: fieldKey,
      extractedValue: '',
      sourceImageId: defaultImageId,
      ocrConfidence: null,
      fieldExtractionConfidence: 0.0,
      status: ExtractionStatus.unableToExtract,
      scriptCode: defaultScript,
    );
  }
}

final declarationFieldExtractorProvider = Provider<DeclarationFieldExtractor>(
  (ref) => DeclarationFieldExtractor(),
);
