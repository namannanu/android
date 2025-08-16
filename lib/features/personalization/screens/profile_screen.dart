// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constant/colors.dart';
import '../../authentication/controllers/auth_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: TColors.primary,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Obx(() {
        if (!authController.isLoggedIn.value) {
          return _buildLoginPrompt(context);
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Profile Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: TColors.linearGradientclay,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white,
                      child: authController.currentUser?.profileImageUrl != null
                          ? ClipOval(
                              child: Image.network(
                                authController.currentUser!.profileImageUrl!,
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                            )
                          : const Icon(
                              Icons.person,
                              size: 50,
                              color: TColors.primary,
                            ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      authController.currentUser?.fullName ?? 'User',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      authController.currentUser?.email ?? '',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: authController.isUserVerified
                            ? TColors.success.withOpacity(0.2)
                            : TColors.warning.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            authController.isUserVerified
                                ? Icons.verified
                                : Icons.warning,
                            size: 16,
                            color: authController.isUserVerified
                                ? TColors.success
                                : TColors.warning,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            authController.isUserVerified
                                ? 'Verified'
                                : 'Not Verified',
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  color: authController.isUserVerified
                                      ? TColors.success
                                      : TColors.warning,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Profile Options
              _buildProfileOption(
                context,
                Icons.face,
                'Face Verification',
                'Setup or manage face recognition',
                () => Get.toNamed('/face-verification'),
              ),
              _buildProfileOption(
                context,
                Icons.person_outline,
                'Edit Profile',
                'Update your personal information',
                () => _showEditProfileDialog(context, authController),
              ),
              _buildProfileOption(
                context,
                Icons.confirmation_number,
                'My Tickets',
                'View your purchased tickets',
                () {
                  final navigationController = Get.find();
                  navigationController.selectedIndex.value = 2;
                },
              ),
              _buildProfileOption(
                context,
                Icons.security,
                'Security Settings',
                'Change password and security options',
                () => Get.snackbar('Info', 'Security settings coming soon!'),
              ),
              _buildProfileOption(
                context,
                Icons.settings,
                'Configuration Settings',
                'App configuration and preferences',
                () => Get.toNamed('/settings'),
              ),
              _buildProfileOption(
                context,
                Icons.help_outline,
                'Help & Support',
                'Get help and contact support',
                () => Get.snackbar('Info', 'Help center coming soon!'),
              ),
              _buildProfileOption(
                context,
                Icons.info_outline,
                'About',
                'App version and information',
                () => _showAboutDialog(context),
              ),

              const SizedBox(height: 24),

              // Logout Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _showLogoutDialog(context, authController),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: TColors.error,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildLoginPrompt(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person_outline, size: 80, color: TColors.gray),
            const SizedBox(height: 24),
            Text(
              'Please Login',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'Login to access your profile and manage your account',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: TColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Get.toNamed('/login'),
              style: ElevatedButton.styleFrom(
                backgroundColor: TColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
              child: const Text('Login Now'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: TColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: TColors.primary),
        ),
        title: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          subtitle,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: TColors.textSecondary),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: Colors.white,
      ),
    );
  }

  void _showEditProfileDialog(
    BuildContext context,
    AuthController authController,
  ) {
    final firstNameController = TextEditingController(
      text: authController.currentUser?.firstName ?? '',
    );
    final lastNameController = TextEditingController(
      text: authController.currentUser?.lastName ?? '',
    );
    final phoneController = TextEditingController(
      text: authController.currentUser?.phoneNumber ?? '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: firstNameController,
                decoration: const InputDecoration(
                  labelText: 'First Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: lastNameController,
                decoration: const InputDecoration(
                  labelText: 'Last Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Update profile logic here
              Navigator.of(context).pop();
              Get.snackbar('Success', 'Profile update feature coming soon!');
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About Thrillathon'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Version: 1.0.0'),
            SizedBox(height: 8),
            Text(
              'Your gateway to amazing events with secure face verification.',
            ),
            SizedBox(height: 16),
            Text('Features:'),
            Text('• Browse and book event tickets'),
            Text('• Secure face recognition'),
            Text('• Digital ticket management'),
            Text('• Real-time event updates'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthController authController) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              authController.logout();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: TColors.error,
              foregroundColor: Colors.white,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
