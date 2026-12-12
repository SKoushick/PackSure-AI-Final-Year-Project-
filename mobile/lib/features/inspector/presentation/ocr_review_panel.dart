import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/repositories/packsure_repositories.dart';
import '../../../core/theme/app_theme.dart';
import '../../ocr/domain/ocr_models.dart';

class OcrReviewPanel extends ConsumerStatefulWidget {
  const OcrReviewPanel({
    super.key,
    required this.panelImages,
    required this.ocrResults,
    required this.declarations,
    required this.scriptMode,
    required this.isProcessing,
    required this.onScriptChanged,
    required this.onRerunOcr,
    required this.onAccept,
    required this.onEdit,
    required this.onMarkUnreadable,
    required this.onMarkNotPresent,
    required this.onRequestRetake,
    required this.onProceedToValidation,
  });

  final List<InspectionImage> panelImages;
  final Map<String, OcrRecognitionResult> ocrResults;
  final List<ExtractedDeclaration> declarations;
  final OcrScriptMode scriptMode;
  final bool isProcessing;
  final ValueChanged<OcrScriptMode> onScriptChanged;
  final VoidCallback onRerunOcr;
  final ValueChanged<ExtractedDeclaration> onAccept;
  final ValueChanged<ExtractedDeclaration> onEdit;
  final ValueChanged<ExtractedDeclaration> onMarkUnreadable;
  final ValueChanged<ExtractedDeclaration> onMarkNotPresent;
  final ValueChanged<String> onRequestRetake;
  final VoidCallback onProceedToValidation;

  @override
  ConsumerState<OcrReviewPanel> createState() => _OcrReviewPanelState();
}

class _OcrReviewPanelState extends ConsumerState<OcrReviewPanel> {
  String? _selectedImageId;
  String? _highlightedDeclId;
  bool _showRawText = false;

  static const Map<String, String> _fieldLabels = {
    'manufacturer': 'Manufacturer / Packer / Importer',
    'product_name': 'Common / Generic Product Name',
    'net_qty': 'Net Quantity & Unit',
    'mrp': 'MRP (Retail Sale Price)',
    'mfg_date': 'Manufacturing / Packing Date',
    'best_before': 'Best Before / Use By',
    'consumer_care': 'Consumer Care Contact',
    'country_of_origin': 'Country of Origin',
  };

  @override
  Widget build(BuildContext context) {
    final activeImage = _resolveActiveImage();
    final activeOcr = activeImage != null
        ? widget.ocrResults[activeImage.id]
        : null;
    final highlightedBox = _resolveHighlightedBox(activeImage?.id);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildScriptSelector(),
        if (widget.scriptMode == OcrScriptMode.tamilUnsupported ||
            (activeOcr?.isUnsupportedScript ?? false))
          _buildTamilUnsupportedBanner(),
        if (activeOcr?.errorMessage != null &&
            !(activeOcr?.isUnsupportedScript ?? false))
          _buildErrorBanner(activeOcr!.errorMessage!),
        if (widget.panelImages.isNotEmpty) ...[
          const SizedBox(height: 10),
          _buildPanelTabs(activeImage),
          const SizedBox(height: 8),
          if (activeImage != null)
            _buildAnnotatedImage(activeImage, activeOcr, highlightedBox),
        ],
        if (activeOcr != null && activeOcr.fullText.trim().isNotEmpty) ...[
          const SizedBox(height: 8),
          _buildRawTextSection(activeOcr.fullText),
        ],
        const SizedBox(height: 12),
        const Text(
          'Candidate Declaration Fields (Review & Correct)',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
        const SizedBox(height: 6),
        if (widget.isProcessing)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (widget.declarations.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'No OCR candidates extracted yet. Tap Run On-Device OCR above or enter fields manually.',
                style: TextStyle(
                  fontSize: 12,
                  color: PackSureColors.textSecondary,
                ),
              ),
            ),
          )
        else
          ...widget.declarations.map(_buildDeclarationCard),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: widget.isProcessing ? null : widget.onProceedToValidation,
          child: const Text('Run Local Legal Validation'),
        ),
      ],
    );
  }

  InspectionImage? _resolveActiveImage() {
    if (widget.panelImages.isEmpty) return null;
    if (_selectedImageId != null) {
      for (final img in widget.panelImages) {
        if (img.id == _selectedImageId) return img;
      }
    }
    for (final img in widget.panelImages) {
      if (img.panelType == 'BACK') return img;
    }
    return widget.panelImages.first;
  }

  OcrBoundingBox? _resolveHighlightedBox(String? activeImageId) {
    if (_highlightedDeclId == null || activeImageId == null) return null;
    for (final d in widget.declarations) {
      if (d.id == _highlightedDeclId && d.sourceImageId == activeImageId) {
        try {
          final map = jsonDecode(d.bboxJson) as Map<String, dynamic>;
          return OcrBoundingBox.fromJson(map);
        } catch (_) {
          return null;
        }
      }
    }
    return null;
  }

  Widget _buildScriptSelector() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'On-Device ML Kit OCR Script',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<OcrScriptMode>(
              initialValue: widget.scriptMode,
              decoration: const InputDecoration(
                isDense: true,
                border: OutlineInputBorder(),
              ),
              items: OcrScriptMode.values
                  .map(
                    (m) => DropdownMenuItem(
                      value: m,
                      child: Text(
                        m.label,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: widget.isProcessing
                  ? null
                  : (m) {
                      if (m != null) widget.onScriptChanged(m);
                    },
            ),
            const SizedBox(height: 8),
            FilledButton.tonalIcon(
              onPressed: widget.isProcessing ? null : widget.onRerunOcr,
              icon: const Icon(Icons.document_scanner_outlined, size: 18),
              label: Text(
                widget.scriptMode == OcrScriptMode.tamilUnsupported
                    ? 'Prepare Manual Tamil Transcription'
                    : 'Run On-Device ML Kit OCR',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTamilUnsupportedBanner() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF6E6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF5D99A)),
      ),
      child: const Text(
        'Tamil OCR Unsupported: Google ML Kit Text Recognition v2 does not support Tamil script. Original package images are preserved below for manual transcription. Unrecognized Tamil text is NOT treated as an empty declaration or violation.',
        style: TextStyle(fontSize: 12, color: Color(0xFF7C4D00)),
      ),
    );
  }

  Widget _buildErrorBanner(String message) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF0F0),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: PackSureColors.danger),
      ),
      child: Text(
        message,
        style: const TextStyle(fontSize: 12, color: PackSureColors.danger),
      ),
    );
  }

  Widget _buildPanelTabs(InspectionImage? active) {
    return Wrap(
      spacing: 8,
      children: widget.panelImages.map((img) {
        final selected = active?.id == img.id;
        return ChoiceChip(
          label: Text('${img.panelType} Panel'),
          selected: selected,
          onSelected: (_) => setState(() => _selectedImageId = img.id),
        );
      }).toList(),
    );
  }

  Widget _buildAnnotatedImage(
    InspectionImage img,
    OcrRecognitionResult? ocr,
    OcrBoundingBox? highlightedBox,
  ) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FutureBuilder<File>(
            future: ref
                .read(appFileStorageProvider)
                .resolveRelativePath(img.localFilePath),
            builder: (context, snap) {
              if (!snap.hasData) {
                return const SizedBox(
                  height: 180,
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final file = snap.data!;
              if (!file.existsSync()) {
                return const SizedBox(
                  height: 140,
                  child: Center(
                    child: Text('Image file missing on device storage'),
                  ),
                );
              }
              return SizedBox(
                height: 220,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.file(file, fit: BoxFit.contain),
                    if (ocr != null &&
                        ocr.imageWidth > 0 &&
                        ocr.imageHeight > 0)
                      CustomPaint(
                        painter: _OcrBoxPainter(
                          blocks: ocr.blocks,
                          imageWidth: ocr.imageWidth,
                          imageHeight: ocr.imageHeight,
                          highlightedBox: highlightedBox,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${img.panelType} • ${ocr?.blocks.length ?? 0} text blocks',
                  style: const TextStyle(
                    fontSize: 11,
                    color: PackSureColors.textSecondary,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => widget.onRequestRetake(img.panelType),
                  icon: const Icon(Icons.camera_alt_outlined, size: 16),
                  label: const Text('Retake'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRawTextSection(String fullText) {
    return Card(
      child: ExpansionTile(
        initiallyExpanded: _showRawText,
        onExpansionChanged: (v) => setState(() => _showRawText = v),
        title: const Text(
          'Raw OCR Output (Preserved)',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: SelectableText(
              fullText,
              style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeclarationCard(ExtractedDeclaration dec) {
    final status = ExtractionStatus.fromDb(dec.extractionStatus);
    final label = _fieldLabels[dec.fieldKey] ?? dec.fieldKey.toUpperCase();
    final hasCorrection =
        dec.correctedValue != null && dec.correctedValue!.trim().isNotEmpty;
    final ocrConfText = dec.ocrConfidence != null
        ? '${dec.ocrConfidence!.toStringAsFixed(0)}%'
        : 'N/A';
    final fieldConfText = dec.fieldExtractionConfidence != null
        ? '${dec.fieldExtractionConfidence!.toStringAsFixed(0)}%'
        : 'N/A';
    final isHighlighted = _highlightedDeclId == dec.id;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isHighlighted ? PackSureColors.teal600 : PackSureColors.border,
          width: isHighlighted ? 1.5 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          setState(() {
            _highlightedDeclId = dec.id;
            if (dec.sourceImageId != null) {
              _selectedImageId = dec.sourceImageId;
            }
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  _statusChip(status),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'OCR Confidence: $ocrConfText • Field Match: $fieldConfText • Origin: ${dec.originTier}',
                style: const TextStyle(
                  fontSize: 11,
                  color: PackSureColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Original OCR: ${dec.extractedValue.isEmpty ? "(none extracted)" : dec.extractedValue}',
                style: const TextStyle(fontSize: 12),
              ),
              if (hasCorrection)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    'Reviewed Value: ${dec.correctedValue}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: PackSureColors.navy800,
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  if (dec.extractedValue.isNotEmpty || hasCorrection)
                    OutlinedButton(
                      onPressed: () => widget.onAccept(dec),
                      child: const Text(
                        'Accept',
                        style: TextStyle(fontSize: 11),
                      ),
                    ),
                  FilledButton.tonal(
                    onPressed: () => widget.onEdit(dec),
                    child: Text(
                      status == ExtractionStatus.unsupportedScript
                          ? 'Transcribe'
                          : 'Edit',
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                  TextButton(
                    onPressed: () => widget.onMarkUnreadable(dec),
                    child: const Text(
                      'Unreadable',
                      style: TextStyle(fontSize: 11),
                    ),
                  ),
                  TextButton(
                    onPressed: () => widget.onMarkNotPresent(dec),
                    child: const Text(
                      'Not Present',
                      style: TextStyle(fontSize: 11),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusChip(ExtractionStatus status) {
    final Color color;
    switch (status) {
      case ExtractionStatus.highConfidence:
        color = PackSureColors.success;
      case ExtractionStatus.lowConfidence:
      case ExtractionStatus.manualReviewRequired:
      case ExtractionStatus.unsupportedScript:
        color = PackSureColors.warning;
      case ExtractionStatus.unableToExtract:
        color = PackSureColors.danger;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        status.dbValue,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _OcrBoxPainter extends CustomPainter {
  _OcrBoxPainter({
    required this.blocks,
    required this.imageWidth,
    required this.imageHeight,
    this.highlightedBox,
  });

  final List<OcrTextBlock> blocks;
  final int imageWidth;
  final int imageHeight;
  final OcrBoundingBox? highlightedBox;

  @override
  void paint(Canvas canvas, Size size) {
    if (imageWidth <= 0 || imageHeight <= 0) return;

    final scale = (size.width / imageWidth) < (size.height / imageHeight)
        ? (size.width / imageWidth)
        : (size.height / imageHeight);
    final drawnW = imageWidth * scale;
    final drawnH = imageHeight * scale;
    final dx = (size.width - drawnW) / 2;
    final dy = (size.height - drawnH) / 2;

    final blockPaint = Paint()
      ..color = PackSureColors.teal600.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    for (final b in blocks) {
      final rect = Rect.fromLTWH(
        dx + b.boundingBox.left * scale,
        dy + b.boundingBox.top * scale,
        b.boundingBox.width * scale,
        b.boundingBox.height * scale,
      );
      canvas.drawRect(rect, blockPaint);
    }

    if (highlightedBox != null && highlightedBox!.width > 0) {
      final hiPaint = Paint()
        ..color = PackSureColors.warning
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5;
      final hiFill = Paint()
        ..color = PackSureColors.warning.withValues(alpha: 0.18)
        ..style = PaintingStyle.fill;
      final rect = Rect.fromLTWH(
        dx + highlightedBox!.left * scale,
        dy + highlightedBox!.top * scale,
        highlightedBox!.width * scale,
        highlightedBox!.height * scale,
      );
      canvas.drawRect(rect, hiFill);
      canvas.drawRect(rect, hiPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _OcrBoxPainter oldDelegate) {
    return oldDelegate.blocks != blocks ||
        oldDelegate.highlightedBox != highlightedBox;
  }
}
