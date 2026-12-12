import 'dart:io';

import 'package:flutter/services.dart';

class PdfLaunchResult {
  const PdfLaunchResult({required this.success, this.errorMessage});
  final bool success;
  final String? errorMessage;
}

class AndroidPdfLauncher {
  static const _channel = MethodChannel('packsure.ai/pdf_intent');

  static Future<PdfLaunchResult> openPdf(String absolutePath) async {
    if (!File(absolutePath).existsSync()) {
      return const PdfLaunchResult(
        success: false,
        errorMessage: 'PDF file not found on device.',
      );
    }
    try {
      await _channel.invokeMethod<bool>('openPdf', {'filePath': absolutePath});
      return const PdfLaunchResult(success: true);
    } on PlatformException catch (e) {
      return PdfLaunchResult(
        success: false,
        errorMessage: e.message ?? 'Unable to open PDF viewer.',
      );
    } on MissingPluginException {
      return const PdfLaunchResult(
        success: false,
        errorMessage: 'PDF viewer intent is supported on Android devices only.',
      );
    }
  }

  static Future<PdfLaunchResult> sharePdf(
    String absolutePath, {
    String title = 'PackSure AI Inspection Report',
  }) async {
    if (!File(absolutePath).existsSync()) {
      return const PdfLaunchResult(
        success: false,
        errorMessage: 'PDF file not found on device.',
      );
    }
    try {
      await _channel.invokeMethod<bool>('sharePdf', {
        'filePath': absolutePath,
        'title': title,
      });
      return const PdfLaunchResult(success: true);
    } on PlatformException catch (e) {
      return PdfLaunchResult(
        success: false,
        errorMessage: e.message ?? 'Unable to share PDF.',
      );
    } on MissingPluginException {
      return const PdfLaunchResult(
        success: false,
        errorMessage: 'PDF share intent is supported on Android devices only.',
      );
    }
  }
}
