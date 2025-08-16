import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constant/colors.dart';
import '../controllers/face_upload_controller.dart';
import '../../authentication/controllers/auth_controller.dart';
import './live_face_detection_screen.dart';

class FaceVerificationScreen extends StatelessWidget {
  const FaceVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faceController = Get.put(FaceUploadController());
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Face Verification'),
        backgroundColor: TColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header Section
            const SizedBox(height: 20),
            Icon(
              Icons.face_retouching_natural,
              size: 80,
              color: TColors.primary,
            ),
            const SizedBox(height: 20),
            Text(
              'Secure Face Verification',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: TColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              'Choose a verification method to continue.',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: TColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Verification Options
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: TColors.lightBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: TColors.border),
              ),
              child: Column(
                children: [
                  // Live Detection Option
                  ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: TColors.primary.withOpacity(0.1),
                      child: Icon(Icons.videocam, color: TColors.primary),
                    ),
                    title: Text(
                      'Live Face Detection',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      'Real-time face verification using your camera',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: TColors.textSecondary,
                      ),
                    ),
                    onTap: () => Get.to(() => const LiveFaceDetectionScreen()),
                  ),

                  const Divider(height: 1),

                  // Upload Photo Option
                  ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: TColors.primary.withOpacity(0.1),
                      child: Icon(Icons.photo_camera, color: TColors.primary),
                    ),
                    title: Text(
                      'Upload Photo',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      'Take a photo or choose from your gallery',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: TColors.textSecondary,
                      ),
                    ),
                    onTap: () => _showUploadOptions(context, faceController),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Info Cards
            _buildInfoCard(
              context,
              'Why Face Verification?',
              'Face verification helps ensure secure access to your tickets.',
              Icons.security,
            ),

            const SizedBox(height: 16),

            _buildInfoCard(
              context,
              'Your Privacy Matters',
              'Your data is encrypted and stored securely.',
              Icons.privacy_tip_outlined,
            ),

            const SizedBox(height: 30),

            // Skip Option
            TextButton(
              onPressed: () => Get.offAllNamed('/home'),
              child: Text(
                'Skip for Now',
                style: TextStyle(color: TColors.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showUploadOptions(
    BuildContext context,
    FaceUploadController controller,
  ) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Upload Photo',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.back();
                      controller.pickImageFromCamera();
                    },
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Camera'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: TColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Get.back();
                      controller.pickImageFromGallery();
                    },
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Gallery'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: TColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TColors.lightBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: TColors.primary, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: TColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
