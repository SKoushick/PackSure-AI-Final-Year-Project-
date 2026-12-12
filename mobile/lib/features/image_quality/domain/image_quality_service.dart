import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as img;

enum ImageQualityVerdict {
  goodQuality('PASS', 'Good quality'),
  retakeRecommended('IMAGE_QUALITY_INSUFFICIENT', 'Retake recommended'),
  unableToAssess('UNABLE_TO_ASSESS', 'Unable to assess');

  const ImageQualityVerdict(this.dbStatus, this.label);
  final String dbStatus;
  final String label;
}

class ImageQualityReport {
  const ImageQualityReport({
    required this.verdict,
    required this.width,
    required this.height,
    required this.orientation,
    required this.blurVariance,
    required this.meanLuminance,
    required this.glarePercent,
    required this.suitableForOcr,
    required this.issues,
    required this.guidance,
  });

  final ImageQualityVerdict verdict;
  final int width;
  final int height;
  final String orientation; // PORTRAIT | LANDSCAPE | SQUARE
  final double blurVariance;
  final double meanLuminance;
  final double glarePercent;
  final bool suitableForOcr;
  final List<String> issues;
  final String guidance;
}

/// Real pixel-level Image Quality Assessment using decoded image bytes.
/// Runs off the UI thread via [compute] on mobile devices.
class ImageQualityService {
  static const int minWidth = 640;
  static const int minHeight = 480;
  static const double minLaplacianVariance = 80.0;
  static const double minLuminance = 45.0;
  static const double maxLuminance = 225.0;
  static const double maxGlarePercent = 6.0;

  Future<ImageQualityReport> assessBytes(Uint8List bytes) async {
    if (bytes.isEmpty) {
      return const ImageQualityReport(
        verdict: ImageQualityVerdict.unableToAssess,
        width: 0,
        height: 0,
        orientation: 'UNKNOWN',
        blurVariance: 0,
        meanLuminance: 0,
        glarePercent: 0,
        suitableForOcr: false,
        issues: ['Empty image file'],
        guidance: 'Captured file is empty. Please retake the photo.',
      );
    }
    return compute(_analyzeImageBytes, bytes);
  }

  static ImageQualityReport _analyzeImageBytes(Uint8List bytes) {
    final img.Image? decoded;
    try {
      final raw = img.decodeImage(bytes);
      decoded = raw != null ? img.bakeOrientation(raw) : null;
    } catch (_) {
      return const ImageQualityReport(
        verdict: ImageQualityVerdict.unableToAssess,
        width: 0,
        height: 0,
        orientation: 'UNKNOWN',
        blurVariance: 0,
        meanLuminance: 0,
        glarePercent: 0,
        suitableForOcr: false,
        issues: ['Unsupported or corrupted image data'],
        guidance:
            'Unable to decode image. Please retake in JPEG or PNG format.',
      );
    }

    if (decoded == null || decoded.width <= 0 || decoded.height <= 0) {
      return const ImageQualityReport(
        verdict: ImageQualityVerdict.unableToAssess,
        width: 0,
        height: 0,
        orientation: 'UNKNOWN',
        blurVariance: 0,
        meanLuminance: 0,
        glarePercent: 0,
        suitableForOcr: false,
        issues: ['Unsupported or corrupted image format'],
        guidance: 'Unable to assess image quality. Please retake the photo.',
      );
    }

    final origW = decoded.width;
    final origH = decoded.height;
    final orientation = origW > origH
        ? 'LANDSCAPE'
        : origH > origW
        ? 'PORTRAIT'
        : 'SQUARE';

    final issues = <String>[];
    if (math.min(origW, origH) < minHeight ||
        math.max(origW, origH) < minWidth) {
      issues.add('Low resolution (${origW}x$origH; minimum 640x480)');
    }

    // Downsample to <= 512px max dimension for fast on-device Laplacian + glare check
    final img.Image work = (origW > 512 || origH > 512)
        ? img.copyResize(
            decoded,
            width: origW >= origH ? 512 : null,
            height: origH > origW ? 512 : null,
          )
        : decoded;

    final w = work.width;
    final h = work.height;
    final total = w * h;
    final luma = Float64List(total);
    double sumLuma = 0;
    int glarePixels = 0;

    for (var y = 0; y < h; y++) {
      for (var x = 0; x < w; x++) {
        final px = work.getPixel(x, y);
        final r = px.r.toDouble();
        final g = px.g.toDouble();
        final b = px.b.toDouble();
        final yVal = 0.299 * r + 0.587 * g + 0.114 * b;
        luma[y * w + x] = yVal;
        sumLuma += yVal;

        final maxC = math.max(r, math.max(g, b));
        final minC = math.min(r, math.min(g, b));
        if (yVal > 242.0 && (maxC - minC) < 22.0) {
          glarePixels++;
        }
      }
    }

    final meanLuma = sumLuma / total;
    final glarePct = (glarePixels / total) * 100.0;

    // Discrete 3x3 Laplacian variance on interior pixels
    double sumLap = 0;
    double sumLapSq = 0;
    int lapCount = 0;
    if (w >= 3 && h >= 3) {
      for (var y = 1; y < h - 1; y++) {
        for (var x = 1; x < w - 1; x++) {
          final center = luma[y * w + x];
          final lap =
              luma[(y - 1) * w + x] +
              luma[(y + 1) * w + x] +
              luma[y * w + (x - 1)] +
              luma[y * w + (x + 1)] -
              4.0 * center;
          sumLap += lap;
          sumLapSq += lap * lap;
          lapCount++;
        }
      }
    }
    final meanLap = lapCount > 0 ? sumLap / lapCount : 0.0;
    final lapVar = lapCount > 0
        ? math.max(0.0, (sumLapSq / lapCount) - (meanLap * meanLap))
        : 0.0;

    if (lapVar < minLaplacianVariance) {
      issues.add(
        'Blurry image (Laplacian variance ${lapVar.toStringAsFixed(1)} < $minLaplacianVariance)',
      );
    }
    if (meanLuma < minLuminance) {
      issues.add(
        'Too dark / underexposed (brightness ${meanLuma.toStringAsFixed(1)})',
      );
    } else if (meanLuma > maxLuminance) {
      issues.add('Overexposed (brightness ${meanLuma.toStringAsFixed(1)})');
    }
    if (glarePct > maxGlarePercent) {
      issues.add(
        'Specular glare detected (${glarePct.toStringAsFixed(1)}% > $maxGlarePercent%)',
      );
    }

    final pass = issues.isEmpty;
    return ImageQualityReport(
      verdict: pass
          ? ImageQualityVerdict.goodQuality
          : ImageQualityVerdict.retakeRecommended,
      width: origW,
      height: origH,
      orientation: orientation,
      blurVariance: lapVar,
      meanLuminance: meanLuma,
      glarePercent: glarePct,
      suitableForOcr: pass,
      issues: issues,
      guidance: pass
          ? 'Good quality: sharp focus, balanced lighting, suitable for OCR.'
          : 'Retake recommended: ${issues.join('; ')}.',
    );
  }
}

final imageQualityServiceProvider = Provider<ImageQualityService>(
  (ref) => ImageQualityService(),
);
