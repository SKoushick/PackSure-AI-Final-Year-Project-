import 'dart:io';
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../image_quality/domain/image_quality_service.dart';
import '../domain/camera_permission_service.dart';

class CapturedPanelResult {
  const CapturedPanelResult({
    required this.panelType,
    required this.bytes,
    required this.qualityReport,
  });

  final String panelType;
  final Uint8List bytes;
  final ImageQualityReport qualityReport;
}

class PackageCameraScreen extends ConsumerStatefulWidget {
  const PackageCameraScreen({
    super.key,
    required this.panelType,
    this.availableCamerasOverride,
  });

  final String panelType; // FRONT | BACK | SIDE
  final Future<List<CameraDescription>> Function()? availableCamerasOverride;

  @override
  ConsumerState<PackageCameraScreen> createState() =>
      _PackageCameraScreenState();
}

class _PackageCameraScreenState extends ConsumerState<PackageCameraScreen>
    with WidgetsBindingObserver {
  CameraController? _controller;
  CameraAccessStatus? _permissionStatus;
  String? _initError;
  bool _isInitializing = true;
  bool _isCapturing = false;

  Uint8List? _capturedBytes;
  ImageQualityReport? _qualityReport;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCameraFlow();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;

    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      controller.dispose();
      _controller = null;
    } else if (state == AppLifecycleState.resumed &&
        _capturedBytes == null &&
        mounted) {
      _initCameraFlow();
    }
  }

  Future<void> _initCameraFlow() async {
    setState(() {
      _isInitializing = true;
      _initError = null;
    });

    final perm = ref.read(cameraPermissionProvider);
    var status = await perm.checkStatus();
    if (status == CameraAccessStatus.denied) {
      status = await perm.requestPermission();
    }

    if (!mounted) return;
    if (status != CameraAccessStatus.granted) {
      setState(() {
        _permissionStatus = status;
        _isInitializing = false;
      });
      return;
    }

    try {
      final cameras = await (widget.availableCamerasOverride != null
          ? widget.availableCamerasOverride!()
          : availableCameras());
      if (cameras.isEmpty) {
        if (!mounted) return;
        setState(() {
          _permissionStatus = status;
          _initError = 'No camera hardware detected on this device.';
          _isInitializing = false;
        });
        return;
      }

      final rear = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      final ctrl = CameraController(
        rear,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );
      await ctrl.initialize();
      if (!mounted) {
        await ctrl.dispose();
        return;
      }
      setState(() {
        _permissionStatus = status;
        _controller = ctrl;
        _isInitializing = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _permissionStatus = status;
        _initError = 'Camera initialization failed: $e';
        _isInitializing = false;
      });
    }
  }

  Future<void> _capturePhoto() async {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.value.isInitialized || _isCapturing) return;

    setState(() => _isCapturing = true);
    try {
      final xFile = await ctrl.takePicture();
      final bytes = await File(xFile.path).readAsBytes();
      final report = await ref
          .read(imageQualityServiceProvider)
          .assessBytes(bytes);

      // Clean up temporary plugin file
      try {
        final tmp = File(xFile.path);
        if (await tmp.exists()) await tmp.delete();
      } catch (_) {}

      if (!mounted) return;
      setState(() {
        _capturedBytes = bytes;
        _qualityReport = report;
        _isCapturing = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isCapturing = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Capture failed: $e')));
    }
  }

  void _retake() {
    setState(() {
      _capturedBytes = null;
      _qualityReport = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFF090D14),
        title: Text(
          'Capture ${widget.panelType} Panel',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isInitializing) {
      return const Center(
        child: CircularProgressIndicator(color: PackSureColors.teal600),
      );
    }

    if (_permissionStatus != CameraAccessStatus.granted) {
      final perm = ref.read(cameraPermissionProvider);
      final permanent =
          _permissionStatus == CameraAccessStatus.permanentlyDenied;
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.no_photography_rounded,
                    size: 44,
                    color: PackSureColors.danger,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Camera Permission Required',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    permanent
                        ? 'Camera access was permanently denied. Enable it in Android App Settings to capture package labels.'
                        : 'PackSure AI needs camera access to capture Front, Back, and Side package panels.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      color: PackSureColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (permanent)
                    FilledButton(
                      onPressed: () => perm.openSettings(),
                      child: const Text('Open App Settings'),
                    )
                  else
                    FilledButton(
                      onPressed: _initCameraFlow,
                      child: const Text('Grant Camera Permission'),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (_initError != null || _controller == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline_rounded,
                    size: 44,
                    color: PackSureColors.danger,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _initError ?? 'Camera unavailable',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: _initCameraFlow,
                    child: const Text('Retry Camera'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (_capturedBytes != null && _qualityReport != null) {
      final r = _qualityReport!;
      final color = r.verdict == ImageQualityVerdict.goodQuality
          ? PackSureColors.success
          : r.verdict == ImageQualityVerdict.retakeRecommended
          ? PackSureColors.warning
          : PackSureColors.danger;

      return Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.memory(_capturedBytes!, fit: BoxFit.contain),
              ),
            ),
          ),
          Container(
            color: const Color(0xFF111827),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(
                      r.suitableForOcr
                          ? Icons.check_circle_rounded
                          : Icons.warning_amber_rounded,
                      color: color,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${r.verdict.label} (${r.width}x${r.height} • ${r.orientation})',
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  r.guidance,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  'Blur Var: ${r.blurVariance.toStringAsFixed(1)} | Brightness: ${r.meanLuminance.toStringAsFixed(0)} | Glare: ${r.glarePercent.toStringAsFixed(1)}%',
                  style: const TextStyle(color: Colors.white54, fontSize: 11),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white38),
                        ),
                        onPressed: _retake,
                        child: const Text('Retake'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: PackSureColors.teal600,
                        ),
                        onPressed: () {
                          Navigator.of(context).pop(
                            CapturedPanelResult(
                              panelType: widget.panelType,
                              bytes: _capturedBytes!,
                              qualityReport: r,
                            ),
                          );
                        },
                        child: const Text('Accept Image'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    }

    // Live Camera Preview + Alignment Frame
    return Stack(
      fit: StackFit.expand,
      children: [
        CameraPreview(_controller!),
        IgnorePointer(
          child: Container(
            margin: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              border: Border.all(
                color: const Color(0xFF5EEAD4).withValues(alpha: 0.85),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 24,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Align ${widget.panelType} label within frame and hold steady',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
              const SizedBox(height: 14),
              FloatingActionButton.large(
                backgroundColor: PackSureColors.teal600,
                onPressed: _isCapturing ? null : _capturePhoto,
                child: _isCapturing
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Icon(
                        Icons.camera_alt_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
