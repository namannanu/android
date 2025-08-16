import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../common/services/api_service.dart';
import '../../authentication/controllers/auth_controller.dart';
import '../../../common/services/face_recognition_service.dart';

class FaceUploadController extends GetxController {
  static FaceUploadController get instance => Get.find();

  final ApiService _apiService = ApiService();
  final AuthController _authController = Get.find<AuthController>();
  final ImagePicker _imagePicker = ImagePicker();
  final FaceRecognitionService _faceService = FaceRecognitionService();

  // Observable variables
  final RxBool isLoading = false.obs;
  final Rx<File?> selectedImage = Rx<File?>(null);
  final RxString validationMessage = ''.obs;

  // Pick image from camera
  Future<void> pickImageFromCamera() async {
    try {
      final image = await _faceService.captureImageFromCamera();
      if (image != null) {
        // Validate face in image
        final validationResult = await _faceService.validateFaceImage(image);
        if (validationResult.isValid) {
          selectedImage.value = image;
          validationMessage.value = 'Face detected successfully';
        } else {
          validationMessage.value = validationResult.message;
          Get.snackbar(
            'Validation Failed',
            validationResult.message,
            backgroundColor: Colors.orange,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to take photo: $e');
    }
  }

  // Pick image from gallery
  Future<void> pickImageFromGallery() async {
    try {
      final image = await _faceService.pickImageFromGallery();
      if (image != null) {
        // Validate face in image
        final validationResult = await _faceService.validateFaceImage(image);
        if (validationResult.isValid) {
          selectedImage.value = image;
          validationMessage.value = 'Face detected successfully';
        } else {
          validationMessage.value = validationResult.message;
          Get.snackbar(
            'Validation Failed',
            validationResult.message,
            backgroundColor: Colors.orange,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to select image: $e');
    }
  }

  // Upload face image to backend
  Future<bool> uploadFaceImage() async {
    if (selectedImage.value == null) {
      Get.snackbar('Error', 'Please select an image first');
      return false;
    }

    if (_authController.currentUser == null) {
      Get.snackbar('Error', 'Please login first');
      return false;
    }

    try {
      isLoading.value = true;

      final response = await _apiService.uploadFaceImage(selectedImage.value!);

      if (response['success'] == true) {
        Get.snackbar('Success', 'Face image uploaded successfully!');
        selectedImage.value = null;
        return true;
      } else {
        Get.snackbar('Error', response['msg'] ?? 'Upload failed');
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'Upload failed: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Clear selected image
  void clearImage() {
    selectedImage.value = null;
    validationMessage.value = '';
  }
}
