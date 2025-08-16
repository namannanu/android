import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constant/colors.dart';
import '../../controllers/registration_controller.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the registration controller
    final registrationController = Get.put(RegistrationController());

    // Check if we should resume from a specific step
    final step = registrationController.currentStep.value;

    if (step == 1) {
      // Start with username screen
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAndToNamed('/register/username');
      });
    } else if (step == 2) {
      // Resume from email screen
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAndToNamed('/register/email');
      });
    } else if (step == 3) {
      // Resume from password screen
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAndToNamed('/register/password');
      });
    } else if (step == 4) {
      // Resume from full name screen
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAndToNamed('/register/fullname');
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Account'),
        backgroundColor: TColors.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(child: CircularProgressIndicator()),
    );
  }
}
