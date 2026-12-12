import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Manages application-private directories for captured package images and
/// locally generated inspection reports. Large binaries are never stored in SQLite.
class AppFileStorage {
  AppFileStorage({this.overrideRoot});

  final Directory? overrideRoot;

  Future<Directory> _rootDir() async {
    if (overrideRoot != null) return overrideRoot!;
    return getApplicationSupportDirectory();
  }

  Future<String> saveInspectionPanelImage({
    required String inspectionId,
    required String panelType,
    required List<int> bytes,
    String extension = 'jpg',
  }) async {
    if (inspectionId.trim().isEmpty) {
      throw ArgumentError.value(
        inspectionId,
        'inspectionId',
        'Must not be empty',
      );
    }
    if (bytes.isEmpty) {
      throw ArgumentError.value(
        bytes,
        'bytes',
        'Image bytes must not be empty',
      );
    }
    final root = await _rootDir();
    final dir = Directory(p.join(root.path, 'packsure_media', inspectionId));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    final fileName =
        '${panelType.toLowerCase()}_${DateTime.now().millisecondsSinceEpoch}.$extension';
    final file = File(p.join(dir.path, fileName));
    await file.writeAsBytes(bytes, flush: true);
    return p.join('packsure_media', inspectionId, fileName);
  }

  Future<String> saveReportTextArtifact({
    required String inspectionId,
    required String content,
  }) async {
    if (inspectionId.trim().isEmpty) {
      throw ArgumentError.value(
        inspectionId,
        'inspectionId',
        'Must not be empty',
      );
    }
    if (content.trim().isEmpty) {
      throw ArgumentError.value(
        content,
        'content',
        'Report content must not be empty',
      );
    }
    final root = await _rootDir();
    final dir = Directory(p.join(root.path, 'packsure_reports', inspectionId));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    final fileName = 'report_${DateTime.now().millisecondsSinceEpoch}.txt';
    final file = File(p.join(dir.path, fileName));
    await file.writeAsString(content, flush: true);
    return p.join('packsure_reports', inspectionId, fileName);
  }

  Future<String> saveReportPdfArtifact({
    required String inspectionId,
    required String reportId,
    required List<int> pdfBytes,
  }) async {
    if (inspectionId.trim().isEmpty) {
      throw ArgumentError.value(
        inspectionId,
        'inspectionId',
        'Must not be empty',
      );
    }
    if (pdfBytes.isEmpty) {
      throw ArgumentError.value(
        pdfBytes,
        'pdfBytes',
        'PDF bytes must not be empty',
      );
    }
    final root = await _rootDir();
    final dir = Directory(p.join(root.path, 'packsure_reports', inspectionId));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    final safeReportId = reportId.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '');
    final fileName =
        'report_${safeReportId}_${DateTime.now().millisecondsSinceEpoch}.pdf';
    final file = File(p.join(dir.path, fileName));
    await file.writeAsBytes(pdfBytes, flush: true);
    return p.join('packsure_reports', inspectionId, fileName);
  }

  Future<File> resolveRelativePath(String relPath) async {
    final root = await _rootDir();
    return File(p.join(root.path, relPath));
  }

  Future<bool> deleteRelativePath(String relPath) async {
    try {
      final file = await resolveRelativePath(relPath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }
}
