import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';

enum CameraAccessStatus {
  granted,
  denied,
  permanentlyDenied,
  restricted,
}

abstract class CameraPermissionGateway {
  Future<CameraAccessStatus> checkStatus();
  Future<CameraAccessStatus> requestPermission();
  Future<bool> openSettings();
}

class DeviceCameraPermissionGateway implements CameraPermissionGateway {
  @override
  Future<CameraAccessStatus> checkStatus() async {
    final status = await Permission.camera.status;
    return _mapStatus(status);
  }

  @override
  Future<CameraAccessStatus> requestPermission() async {
    final status = await Permission.camera.request();
    return _mapStatus(status);
  }

  @override
  Future<bool> openSettings() => openAppSettings();

  CameraAccessStatus _mapStatus(PermissionStatus status) {
    if (status.isGranted || status.isLimited) {
      return CameraAccessStatus.granted;
    }
    if (status.isPermanentlyDenied) {
      return CameraAccessStatus.permanentlyDenied;
    }
    if (status.isRestricted) {
      return CameraAccessStatus.restricted;
    }
    return CameraAccessStatus.denied;
  }
}

final cameraPermissionProvider = Provider<CameraPermissionGateway>(
  (ref) => DeviceCameraPermissionGateway(),
);
