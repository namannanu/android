import 'package:flutter/material.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

import 'package:gal/gal.dart';
import 'dart:io';
import '../../common/services/face_recognition_service.dart';

class FaceDetectionScreen extends StatefulWidget {
  const FaceDetectionScreen({super.key});

  @override
  State<FaceDetectionScreen> createState() => _FaceDetectionScreenState();
}

class _FaceDetectionScreenState extends State<FaceDetectionScreen> {
  final FaceRecognitionService _faceService = FaceRecognitionService();
  File? _selectedImage;
  String _detectionResult = 'Select an image to detect faces';
  bool _isProcessing = false;
  File? _capturedImageForUpload;

  @override
  void dispose() {
    _faceService.dispose();
    super.dispose();
  }

  Future<void> _pickImageFromGallery() async {
    try {
      setState(() {
        _isProcessing = true;
        _detectionResult = 'Processing...';
      });

      final imageFile = await _faceService.pickImageFromGallery();
      if (imageFile != null) {
        final faces = await _faceService.detectFaces(imageFile);
        setState(() {
          _selectedImage = imageFile;
          _detectionResult = _formatResults(faces);
          _capturedImageForUpload = null;
        });
      }
    } catch (e) {
      _showError('Failed to pick image from gallery: $e');
    } finally {
      setState(() {
        _isProcessing = false;
      });
    }
  }

  Future<void> _openLiveCamera() async {
    try {
      final result = await Navigator.of(context).push<File?>(
        MaterialPageRoute(builder: (context) => const LiveCameraScreen()),
      );

      if (result != null) {
        setState(() {
          _capturedImageForUpload = result;
          _selectedImage = result;
          _detectionResult =
              'Image captured and ready for upload!\n\nThis image was automatically captured after 3-second validation.';
        });
      }
    } catch (e) {
      _showError('Live camera error: $e');
    }
  }

  String _formatResults(List<Face> faces) {
    if (faces.isEmpty) {
      return 'No faces detected\n\nTip: Make sure the face is well-lit and clearly visible in the image.';
    }

    String result = 'Found ${faces.length} face(s)';

    for (int i = 0; i < faces.length; i++) {
      final face = faces[i];
      result += '\n\nFace ${i + 1}:';
      result +=
          '\n• Position: (${face.boundingBox.left.toInt()}, ${face.boundingBox.top.toInt()})';
      result +=
          '\n• Size: ${face.boundingBox.width.toInt()} × ${face.boundingBox.height.toInt()}';

      if (face.leftEyeOpenProbability != null) {
        result +=
            '\n• Left eye open: ${(face.leftEyeOpenProbability! * 100).toStringAsFixed(1)}%';
      }
      if (face.rightEyeOpenProbability != null) {
        result +=
            '\n• Right eye open: ${(face.rightEyeOpenProbability! * 100).toStringAsFixed(1)}%';
      }
      if (face.smilingProbability != null) {
        result +=
            '\n• Smiling: ${(face.smilingProbability! * 100).toStringAsFixed(1)}%';
      }
      if (face.headEulerAngleY != null) {
        result +=
            '\n• Head rotation Y: ${face.headEulerAngleY!.toStringAsFixed(1)}°';
      }
    }

    return result;
  }

  Future<void> _uploadImage() async {
    if (_capturedImageForUpload == null) {
      _showError('No image to upload');
      return;
    }

    setState(() {
      _isProcessing = true;
      _detectionResult = 'Uploading image...';
    });

    try {
      // TODO: Replace with actual API upload implementation
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isProcessing = false;
        _detectionResult =
            'Image uploaded successfully!\n\n✅ API Response: Image processed and saved.';
        _capturedImageForUpload = null;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Image uploaded successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isProcessing = false;
        _detectionResult = 'Upload failed: $e\n\nPlease try again.';
      });
      _showError('Failed to upload image: $e');
    }
  }

  Future<void> _saveImageToGallery() async {
    if (_selectedImage == null) {
      _showError('No image to save');
      return;
    }

    try {
      await Gal.putImage(_selectedImage!.path);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Image saved to gallery successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      _showError('Failed to save image to gallery: $e');
    }
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Face Detection',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image Display
            Container(
              height: 400,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: _selectedImage != null
                    ? Image.file(_selectedImage!, fit: BoxFit.contain)
                    : const Center(
                        child: Icon(
                          Icons.face_retouching_natural,
                          size: 100,
                          color: Colors.grey,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 24),

            // Action Buttons
            ElevatedButton.icon(
              onPressed: _isProcessing ? null : _pickImageFromGallery,
              icon: const Icon(Icons.photo_library),
              label: const Text('Select from Gallery'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.blue,
              ),
            ),

            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: _isProcessing ? null : _openLiveCamera,
              icon: const Icon(Icons.videocam),
              label: const Text('Live Camera Face Detection'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.green,
              ),
            ),

            const SizedBox(height: 16),

            if (_capturedImageForUpload != null)
              ElevatedButton.icon(
                onPressed: _isProcessing ? null : _uploadImage,
                icon: const Icon(Icons.cloud_upload),
                label: const Text('Upload to API'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: Colors.purple,
                ),
              ),

            if (_selectedImage != null && _capturedImageForUpload == null)
              ElevatedButton.icon(
                onPressed: _isProcessing ? null : _saveImageToGallery,
                icon: const Icon(Icons.save),
                label: const Text('Save to Gallery'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: Colors.orange,
                ),
              ),

            const SizedBox(height: 24),

            // Results Display
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Detection Results:',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _detectionResult,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      height: 1.5,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LiveCameraScreen extends StatefulWidget {
  const LiveCameraScreen({super.key});

  @override
  State<LiveCameraScreen> createState() => _LiveCameraScreenState();
}

class _LiveCameraScreenState extends State<LiveCameraScreen> {
  final FaceRecognitionService _faceService = FaceRecognitionService();
  bool _isInitialized = false;
  String _detectionResults = 'Initializing camera...';
  int _faceCount = 0;
  bool _isValidating = false;
  int _validationTimer = 0;
  bool _validationSuccess = false;
  String _validationMessage = '';
  File? _capturedImage;

  static const int _validationDuration = 3; // 3 seconds

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final initialized = await _faceService.initializeCamera();
    if (!mounted) return;

    if (initialized) {
      setState(() {
        _isInitialized = true;
        _detectionResults = 'No faces detected';
      });

      _startFaceDetection();
    } else {
      setState(() {
        _detectionResults = 'Failed to initialize camera';
      });
      _showError('Camera initialization failed');
    }
  }

  void _startFaceDetection() {
    _faceService.startLiveDetection(
      (faces) {
        if (!mounted) return;
        setState(() {
          _faceCount = faces.length;
          _detectionResults = _formatLiveResults(faces);
        });
        _checkValidationConditions(faces);
      },
      (error) {
        if (!mounted) return;
        setState(() {
          _detectionResults = 'Detection error: $error';
        });
      },
    );
  }

  void _checkValidationConditions(List<Face> faces) {
    if (faces.length == 1 && _faceService.isFaceValid(faces.first)) {
      if (!_isValidating && !_validationSuccess) {
        setState(() {
          _isValidating = true;
          _validationTimer = _validationDuration;
          _validationMessage = 'Hold still... ${_validationTimer}s';
        });
        _startValidationCountdown();
      }
    } else if (_isValidating) {
      setState(() {
        _isValidating = false;
        _validationTimer = 0;
        _validationMessage = '';
      });
    }
  }

  void _startValidationCountdown() {
    if (_validationTimer > 0 && _isValidating && !_validationSuccess) {
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted && _isValidating) {
          setState(() {
            _validationTimer--;
            _validationMessage = _validationTimer > 0
                ? 'Hold still... ${_validationTimer}s'
                : 'Perfect! Image captured!';
          });

          if (_validationTimer > 0) {
            _startValidationCountdown();
          } else {
            _captureValidatedImage();
          }
        }
      });
    }
  }

  Future<void> _captureValidatedImage() async {
    final imageFile = await _faceService.captureImageFromCamera();
    if (imageFile != null && mounted) {
      setState(() {
        _validationSuccess = true;
        _isValidating = false;
        _capturedImage = imageFile;
        _validationMessage = 'Image ready for upload!';
      });

      // Return to previous screen with captured image
      if (mounted) {
        Navigator.of(context).pop(_capturedImage);
      }
    }
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  String _formatLiveResults(List<Face> faces) {
    if (faces.isEmpty) {
      return 'No faces detected\n\nMove closer to the camera or improve lighting';
    }

    if (faces.length > 1) {
      return 'Multiple faces detected\n\nOnly one person should be in frame';
    }

    final face = faces.first;
    String result = 'Single face detected ✓';

    // Add face details
    if (face.smilingProbability != null) {
      final smilingPercentage = (face.smilingProbability! * 100).toInt();
      result += '\n😊 Smiling: $smilingPercentage%';
    }

    if (face.leftEyeOpenProbability != null &&
        face.rightEyeOpenProbability != null) {
      final leftEye = (face.leftEyeOpenProbability! * 100).toInt();
      final rightEye = (face.rightEyeOpenProbability! * 100).toInt();
      result += '\n👁️ Eyes: L$leftEye% R$rightEye%';
    }

    if (face.headEulerAngleY != null) {
      final headRotation = face.headEulerAngleY!.abs();
      result += '\n🔄 Head: ${headRotation.toStringAsFixed(1)}°';
    }

    // Add validation status
    if (_isValidating) {
      result += '\n\n🎯 $_validationMessage';
    } else if (_validationSuccess) {
      result += '\n\n✅ $_validationMessage';
    } else if (_faceService.isFaceValid(face)) {
      result += '\n\n✨ Ready for capture!';
    } else {
      result += '\n\n⚠️ Adjust your position';
    }

    return result;
  }

  @override
  void dispose() {
    _faceService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Live Face Detection',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _faceCount > 0 ? Colors.green : Colors.grey,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$_faceCount faces',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          if (_isInitialized)
            const Positioned.fill(
              child: Center(
                child: Text(
                  'Camera Preview',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _detectionResults,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  if (_isValidating || _validationSuccess)
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: Text(
                        _validationMessage,
                        style: TextStyle(
                          color: _validationSuccess
                              ? Colors.green
                              : Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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
