import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:image_picker/image_picker.dart';
import 'package:logger/logger.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;

class FaceRecognitionService {
  final Logger _logger = Logger();
  final ImagePicker _imagePicker = ImagePicker();
  late FaceDetector _faceDetector;
  bool _isInitialized = false;
  CameraController? _cameraController;
  bool _isProcessing = false;

  // Getter for camera controller
  CameraController? get cameraController => _cameraController;

  // Constants for face validation
  static const double maxHeadRotation = 15.0;
  static const double minEyeOpenProbability = 0.5;
  static const double minFaceRatio = 0.15;
  static const double maxFaceRatio = 0.8;

  FaceRecognitionService() {
    _initializeFaceDetector();
  }

  // Initialize the service with camera
  Future<bool> initialize() async {
    try {
      _initializeFaceDetector();
      final cameraInitialized = await initializeCamera();
      if (!cameraInitialized) {
        _logger.e('Failed to initialize camera');
        return false;
      }
      return true;
    } catch (e) {
      _logger.e('Error initializing FaceRecognitionService: $e');
      return false;
    }
  }

  void _initializeFaceDetector() {
    try {
      _faceDetector = FaceDetector(
        options: FaceDetectorOptions(
          enableClassification: true, // Enable face expressions
          enableLandmarks: true, // Enable facial landmarks
          enableContours: true, // Enable facial contours
          enableTracking: true, // Enable face tracking
          minFaceSize: 0.15, // Minimum face size to detect
          performanceMode: FaceDetectorMode.accurate,
        ),
      );
      _isInitialized = true;
      _logger.i('Face detector initialized successfully');
    } catch (e) {
      _logger.e('Error initializing face detector: $e');
      _isInitialized = false;
    }
  }

  // Capture image from camera with improved error handling
  Future<File?> captureImageFromCamera() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.front,
        imageQuality: 85,
        maxWidth: 1280, // Limit image size
        maxHeight: 720,
      );

      if (image != null) {
        final File imageFile = File(image.path);
        final processedImage = await _preprocessImage(imageFile);
        return processedImage;
      }
      return null;
    } catch (e) {
      _logger.e('Error capturing image from camera: $e');
      return null;
    }
  }

  // Pick image from gallery with size checks
  Future<File?> pickImageFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1280,
        maxHeight: 720,
      );

      if (image != null) {
        final File imageFile = File(image.path);
        final processedImage = await _preprocessImage(imageFile);
        return processedImage;
      }
      return null;
    } catch (e) {
      _logger.e('Error picking image from gallery: $e');
      return null;
    }
  }

  // Preprocess image for optimal face detection
  Future<File> _preprocessImage(File imageFile) async {
    try {
      // Read the image
      final bytes = await imageFile.readAsBytes();
      var image = img.decodeImage(bytes);

      if (image == null) throw Exception('Failed to decode image');

      // Normalize image size if too large
      if (image.width > 1280 || image.height > 720) {
        image = img.copyResize(
          image,
          width: 1280,
          height: 720,
          interpolation: img.Interpolation.linear,
        );
      }

      // Enhance contrast slightly for better face detection
      image = img.adjustColor(image, contrast: 1.1);

      // Save processed image
      final tempDir = await getTemporaryDirectory();
      final tempPath =
          '${tempDir.path}/processed_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final processedFile = File(tempPath);
      await processedFile.writeAsBytes(img.encodeJpg(image, quality: 85));

      return processedFile;
    } catch (e) {
      _logger.e('Error preprocessing image: $e');
      return imageFile; // Return original if processing fails
    }
  }

  // Detect faces with improved error handling and recovery
  Future<List<Face>> detectFaces(File imageFile) async {
    if (!_isInitialized) {
      _initializeFaceDetector();
    }

    try {
      final inputImage = InputImage.fromFile(imageFile);
      final faces = await _faceDetector.processImage(inputImage);

      if (faces.isEmpty) {
        _logger.w('No faces detected in the image');
      } else {
        _logger.i('Detected ${faces.length} faces');
      }

      return faces;
    } catch (e) {
      _logger.e('Error detecting faces: $e');
      // Attempt recovery by reinitializing detector
      _initializeFaceDetector();
      return [];
    }
  }

  // Validate face image with comprehensive checks
  Future<FaceValidationResult> validateFaceImage(File imageFile) async {
    try {
      final faces = await detectFaces(imageFile);

      if (faces.isEmpty) {
        return FaceValidationResult(
          isValid: false,
          message:
              'No face detected. Please ensure your face is clearly visible.',
          confidence: 0.0,
        );
      }

      if (faces.length > 1) {
        return FaceValidationResult(
          isValid: false,
          message:
              'Multiple faces detected. Please ensure only your face is in the frame.',
          confidence: 0.0,
        );
      }

      final face = faces.first;
      final validationResult = _validateFaceQuality(face, imageFile);

      return validationResult;
    } catch (e) {
      _logger.e('Error validating face image: $e');
      return FaceValidationResult(
        isValid: false,
        message: 'Error processing image. Please try again.',
        confidence: 0.0,
      );
    }
  }

  // Comprehensive face quality validation
  FaceValidationResult _validateFaceQuality(Face face, File imageFile) {
    double qualityScore = 0.8; // Base score
    List<String> issues = [];

    // Check face size
    final faceSize = face.boundingBox.width * face.boundingBox.height;
    final imageSize = 1280 * 720; // Standard size after preprocessing
    final faceRatio = faceSize / imageSize;

    if (faceRatio < 0.15) {
      qualityScore -= 0.3;
      issues.add('Face is too small. Please move closer to the camera.');
    }

    if (faceRatio > 0.8) {
      qualityScore -= 0.2;
      issues.add('Face is too close. Please move back from the camera.');
    }

    // Check head rotation if landmarks are available
    if (face.headEulerAngleY != null) {
      if (face.headEulerAngleY!.abs() > 20) {
        qualityScore -= 0.2;
        issues.add('Please face the camera directly.');
      }
    }

    // Generate result message
    String message = issues.isEmpty ? 'Face image is valid.' : issues.join(' ');

    return FaceValidationResult(
      isValid: qualityScore >= 0.6,
      message: message,
      confidence: qualityScore,
    );
  }

  // Initialize camera for live detection
  Future<bool> initializeCamera() async {
    if (_cameraController != null) {
      await _cameraController!.dispose();
    }

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        _logger.e('No cameras available');
        return false;
      }

      // Try to get front camera first
      CameraDescription? frontCamera;
      try {
        frontCamera = cameras.firstWhere(
          (camera) => camera.lensDirection == CameraLensDirection.front,
        );
      } catch (e) {
        _logger.w('No front camera found, using first available camera');
        frontCamera = cameras.first;
      }

      _cameraController = CameraController(
        frontCamera,
        ResolutionPreset.medium,
        enableAudio: false,
        imageFormatGroup: Platform.isAndroid
            ? ImageFormatGroup.yuv420
            : ImageFormatGroup.bgra8888,
      );

      await _cameraController!.initialize();

      // Lock the camera orientation to portrait
      await _cameraController!.lockCaptureOrientation(
        DeviceOrientation.portraitUp,
      );

      // Set auto focus mode if supported
      if (_cameraController!.value.isInitialized) {
        try {
          await _cameraController!.setFocusMode(FocusMode.auto);
          await _cameraController!.setExposureMode(ExposureMode.auto);
          await _cameraController!.setFlashMode(FlashMode.off);
        } catch (e) {
          _logger.w('Camera feature not supported: $e');
        }
      }

      return _cameraController!.value.isInitialized;
    } catch (e) {
      _logger.e('Error initializing camera: $e');
      return false;
    }
  }

  // Start live face detection
  Future<void> startLiveDetection(
    void Function(List<Face> faces) onFacesDetected,
    void Function(String error) onError,
  ) async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      // Try to initialize the camera if it's not ready
      final initialized = await initializeCamera();
      if (!initialized) {
        onError(
          'Failed to initialize camera. Please check camera permissions.',
        );
        return;
      }
    }

    try {
      // Stop any existing stream
      await stopLiveDetection();

      // Start new image stream
      await _cameraController!.startImageStream((image) async {
        if (_isProcessing) return;
        _isProcessing = true;

        try {
          final faces = await _processLiveCameraImage(image);
          if (faces.isNotEmpty) {
            onFacesDetected(faces);
          }
        } catch (e) {
          _logger.e('Error processing camera image: $e');
          onError('Error processing camera image. Please try again.');
        } finally {
          _isProcessing = false;
        }
      });
    } catch (e) {
      _logger.e('Error starting live detection: $e');
      onError('Error starting camera stream. Please restart the app.');
    }
  }

  // Process camera image
  Future<List<Face>> _processLiveCameraImage(CameraImage image) async {
    final inputImage = _convertCameraImage(image);
    if (inputImage == null) return [];

    return await _faceDetector.processImage(inputImage);
  }

  // Convert CameraImage to InputImage
  InputImage? _convertCameraImage(CameraImage image) {
    try {
      final camera = _cameraController!.description;
      final rotation =
          InputImageRotationValue.fromRawValue(camera.sensorOrientation) ??
          InputImageRotation.rotation0deg;

      final format =
          InputImageFormatValue.fromRawValue(image.format.raw) ??
          InputImageFormat.yuv420;

      final metadata = InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: rotation,
        format: format,
        bytesPerRow: image.planes[0].bytesPerRow,
      );

      return InputImage.fromBytes(
        bytes: image.planes[0].bytes,
        metadata: metadata,
      );
    } catch (e) {
      _logger.e('Error converting camera image: $e');
      return null;
    }
  }

  // Check if face meets quality criteria
  bool isFaceValid(Face face) {
    if (face.headEulerAngleY != null &&
        face.headEulerAngleY!.abs() > maxHeadRotation) {
      return false;
    }

    if (face.leftEyeOpenProbability != null &&
        face.rightEyeOpenProbability != null) {
      if (face.leftEyeOpenProbability! < minEyeOpenProbability ||
          face.rightEyeOpenProbability! < minEyeOpenProbability) {
        return false;
      }
    }

    return true;
  }

  // Stop live detection
  Future<void> stopLiveDetection() async {
    try {
      if (_cameraController?.value.isStreamingImages ?? false) {
        await _cameraController?.stopImageStream();
      }
    } catch (e) {
      _logger.e('Error stopping live detection: $e');
    }
  }

  // Clean up resources
  void dispose() {
    stopLiveDetection();
    _cameraController?.dispose();
    _faceDetector.close();
  }
}

class FaceValidationResult {
  final bool isValid;
  final String message;
  final double? confidence;

  FaceValidationResult({
    required this.isValid,
    required this.message,
    this.confidence,
  });
}
