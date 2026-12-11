import 'dart:io';
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:packsure_ai/core/database/app_database.dart';
import 'package:packsure_ai/core/repositories/packsure_repositories.dart';
import 'package:packsure_ai/core/storage/app_file_storage.dart';
import 'package:packsure_ai/features/camera/domain/camera_permission_service.dart';
import 'package:packsure_ai/features/camera/presentation/package_camera_screen.dart';
import 'package:packsure_ai/features/image_quality/domain/image_quality_service.dart';

class _FakeCameraPermissionGateway implements CameraPermissionGateway {
  _FakeCameraPermissionGateway(this.status);

  CameraAccessStatus status;
  int requestCount = 0;
  int settingsCount = 0;

  @override
  Future<CameraAccessStatus> checkStatus() async => status;

  @override
  Future<CameraAccessStatus> requestPermission() async {
    requestCount++;
    return status;
  }

  @override
  Future<bool> openSettings() async {
    settingsCount++;
    return true;
  }
}

Uint8List _encodePng(img.Image image) =>
    Uint8List.fromList(img.encodePng(image));

img.Image _makeCrispTextLikeImage({int width = 800, int height = 600}) {
  final image = img.Image(width: width, height: height);
  img.fill(image, color: img.ColorRgb8(210, 210, 210));
  // Draw sharp dark stripes/blocks simulating printed label text
  for (int y = 40; y < height - 40; y += 24) {
    for (int x = 40; x < width - 40; x += 24) {
      if (((x ~/ 24) + (y ~/ 24)) % 2 == 0) {
        img.fillRect(
          image,
          x1: x,
          y1: y,
          x2: x + 12,
          y2: y + 12,
          color: img.ColorRgb8(25, 25, 25),
        );
      }
    }
  }
  return image;
}

void main() {
  group('ImageQualityService (real pixel analysis)', () {
    final service = ImageQualityService();

    test('accepts high-res sharp well-lit image as goodQuality', () async {
      final bytes = _encodePng(_makeCrispTextLikeImage());
      final report = await service.assessBytes(bytes);
      expect(report.verdict, ImageQualityVerdict.goodQuality);
      expect(report.suitableForOcr, isTrue);
      expect(report.width, 800);
      expect(report.height, 600);
      expect(report.orientation, 'LANDSCAPE');
      expect(report.blurVariance, greaterThanOrEqualTo(80.0));
      expect(report.issues, isEmpty);
    });

    test('flags uniform/blurry image as retakeRecommended', () async {
      final flat = img.Image(width: 800, height: 600);
      img.fill(flat, color: img.ColorRgb8(130, 130, 130));
      final report = await service.assessBytes(_encodePng(flat));
      expect(report.verdict, ImageQualityVerdict.retakeRecommended);
      expect(report.suitableForOcr, isFalse);
      expect(report.blurVariance, lessThan(80.0));
      expect(report.issues.any((i) => i.contains('Blurry')), isTrue);
    });

    test('flags dark underexposed image as retakeRecommended', () async {
      final dark = _makeCrispTextLikeImage();
      for (final p in dark) {
        p.r = 12;
        p.g = 12;
        p.b = 12;
      }
      final report = await service.assessBytes(_encodePng(dark));
      expect(report.verdict, ImageQualityVerdict.retakeRecommended);
      expect(report.meanLuminance, lessThan(45.0));
      expect(report.issues.any((i) => i.contains('dark')), isTrue);
    });

    test('flags specular glare image as retakeRecommended', () async {
      final glare = _makeCrispTextLikeImage();
      // Flood top 25% with pure white specular reflection (>= 248)
      img.fillRect(
        glare,
        x1: 0,
        y1: 0,
        x2: 800,
        y2: 180,
        color: img.ColorRgb8(255, 255, 255),
      );
      final report = await service.assessBytes(_encodePng(glare));
      expect(report.verdict, ImageQualityVerdict.retakeRecommended);
      expect(report.glarePercent, greaterThan(6.0));
      expect(report.issues.any((i) => i.contains('glare')), isTrue);
    });

    test('flags low-resolution image as retakeRecommended', () async {
      final small = _makeCrispTextLikeImage(width: 320, height: 240);
      final report = await service.assessBytes(_encodePng(small));
      expect(report.verdict, ImageQualityVerdict.retakeRecommended);
      expect(report.issues.any((i) => i.contains('Low resolution')), isTrue);
    });

    test('returns unableToAssess on empty or corrupt bytes', () async {
      final emptyReport = await service.assessBytes(Uint8List(0));
      expect(emptyReport.verdict, ImageQualityVerdict.unableToAssess);
      expect(emptyReport.suitableForOcr, isFalse);

      final corruptReport =
          await service.assessBytes(Uint8List.fromList([1, 2, 3, 4, 5]));
      expect(corruptReport.verdict, ImageQualityVerdict.unableToAssess);
      expect(corruptReport.suitableForOcr, isFalse);
    });
  });

  group('PackageCameraScreen permission & initialization states', () {
    testWidgets('shows permission denied UI and requests on tap',
        (tester) async {
      final gateway =
          _FakeCameraPermissionGateway(CameraAccessStatus.denied);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            cameraPermissionProvider.overrideWithValue(gateway),
          ],
          child: const MaterialApp(
            home: PackageCameraScreen(panelType: 'FRONT'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Camera Permission Required'), findsOneWidget);
      expect(find.text('Grant Camera Permission'), findsOneWidget);

      await tester.tap(find.text('Grant Camera Permission'));
      await tester.pumpAndSettle();
      expect(gateway.requestCount, 2);
    });

    testWidgets('shows Open App Settings when permanently denied',
        (tester) async {
      final gateway = _FakeCameraPermissionGateway(
        CameraAccessStatus.permanentlyDenied,
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            cameraPermissionProvider.overrideWithValue(gateway),
          ],
          child: const MaterialApp(
            home: PackageCameraScreen(panelType: 'BACK'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Open App Settings'), findsOneWidget);
      await tester.tap(find.text('Open App Settings'));
      await tester.pumpAndSettle();
      expect(gateway.settingsCount, 1);
    });

    testWidgets('shows Camera Unavailable when no camera hardware reported',
        (tester) async {
      final gateway =
          _FakeCameraPermissionGateway(CameraAccessStatus.granted);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            cameraPermissionProvider.overrideWithValue(gateway),
          ],
          child: MaterialApp(
            home: PackageCameraScreen(
              panelType: 'SIDE',
              availableCamerasOverride: () async => <CameraDescription>[],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Retry Camera'), findsOneWidget);
    });
  });

  group('InspectionRepository image storage & deletion', () {
    test('saves, retrieves, and safely deletes panel images & files',
        () async {
      final tempDir =
          await Directory.systemTemp.createTemp('packsure_phase5a_');
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final storage = AppFileStorage(overrideRoot: tempDir);
      final repo = InspectionRepository(db, storage);

      final inspId = await repo.createDraftInspection(
        inspectorId: 'demo-inspector-1',
        productName: 'Camera Storage Test Tea',
        category: 'Beverages',
        packageType: 'Carton',
        saleChannel: 'RETAIL',
      );

      final imageBytes = _encodePng(_makeCrispTextLikeImage());
      final frontId = await repo.savePanelImage(
        inspectionId: inspId,
        panelType: 'FRONT',
        imageBytes: imageBytes,
        iqaStatus: 'PASS',
        blurScore: 150.0,
        glarePct: 1.0,
        luminanceMean: 120.0,
      );

      final savedList = await repo.getPanelImagesForInspection(inspId);
      expect(savedList, hasLength(1));
      expect(savedList.first.id, frontId);
      final savedFile =
          await storage.resolveRelativePath(savedList.first.localFilePath);
      expect(await savedFile.exists(), isTrue);

      await repo.deletePanelImage(
        imageId: frontId,
        inspectorId: 'demo-inspector-1',
      );

      final afterDelete = await repo.getPanelImagesForInspection(inspId);
      expect(afterDelete, isEmpty);
      expect(await savedFile.exists(), isFalse);

      // Deleting an already-missing file path should not throw
      final deletedMissing =
          await storage.deleteRelativePath(savedList.first.localFilePath);
      expect(deletedMissing, isFalse);
    });
  });
}
