import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:get/get.dart';
import '../../../common/services/face_recognition_service.dart';
import '../../../utils/constant/colors.dart';

class LiveFaceDetectionScreen extends StatefulWidget {
  const LiveFaceDetectionScreen({super.key});

  @override
  State<LiveFaceDetectionScreen> createState() =>
      _LiveFaceDetectionScreenState();
}

class _LiveFaceDetectionScreenState extends State<LiveFaceDetectionScreen> {
  final FaceRecognitionService _faceService = FaceRecognitionService();
  bool _isCameraInitialized = false;
  bool _isBusy = false;
  String _statusMessage = 'Initializing camera...';

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      final initialized = await _faceService.initialize();
      if (mounted) {
        setState(() {
          _isCameraInitialized = initialized;
          _statusMessage = initialized
              ? 'Position your face in the frame'
              : 'Failed to initialize camera';
        });
      }

      if (initialized) {
        _startFaceDetection();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _statusMessage = 'Error: $e';
        });
      }
    }
  }

  void _startFaceDetection() {
    _faceService.startLiveDetection(
      (faces) {
        if (!mounted || _isBusy) return;
        setState(() {
          if (faces.isEmpty) {
            _statusMessage = 'No face detected';
          } else if (faces.length > 1) {
            _statusMessage = 'Multiple faces detected';
          } else {
            _statusMessage = 'Face detected';
          }
        });
      },
      (error) {
        if (!mounted) return;
        setState(() {
          _statusMessage = error;
        });
      },
    );
  }

  @override
  void dispose() {
    _faceService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Face Detection'),
        backgroundColor: TColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          // Camera Preview
          if (_isCameraInitialized && _faceService.cameraController != null)
            Center(
              child: AspectRatio(
                aspectRatio:
                    1 / _faceService.cameraController!.value.aspectRatio,
                child: CameraPreview(_faceService.cameraController!),
              ),
            ),

          // Status Overlay
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: Colors.black54,
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _statusMessage,
                    style: const TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Get.back(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: TColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                    ),
                    child: const Text('Done'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
