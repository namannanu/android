import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../utils/constant/colors.dart';
import 'auth_controller.dart';

class RegistrationController extends GetxController {
  static RegistrationController get instance => Get.find();

  final GetStorage _storage = GetStorage();

  // Registration data
  final RxString username = ''.obs;
  final RxString email = ''.obs;
  final RxString password = ''.obs;
  final RxString confirmPassword = ''.obs;
  final RxString firstName = ''.obs;
  final RxString lastName = ''.obs;

  // Current step
  final RxInt currentStep = 1.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCachedData();
  }

  // Load cached registration data
  void _loadCachedData() {
    username.value = _storage.read('reg_username') ?? '';
    email.value = _storage.read('reg_email') ?? '';
    password.value = _storage.read('reg_password') ?? '';
    confirmPassword.value = _storage.read('reg_confirm_password') ?? '';
    firstName.value = _storage.read('reg_first_name') ?? '';
    lastName.value = _storage.read('reg_last_name') ?? '';
    currentStep.value = _storage.read('reg_current_step') ?? 1;
  }

  // Save username and move to email screen
  void saveUsernameAndNext(String usernameValue) {
    username.value = usernameValue;
    _storage.write('reg_username', usernameValue);
    currentStep.value = 2;
    _storage.write('reg_current_step', 2);
    Get.toNamed('/register/email');
  }

  // Save email and move to password screen
  void saveEmailAndNext(String emailValue) {
    email.value = emailValue;
    _storage.write('reg_email', emailValue);
    currentStep.value = 3;
    _storage.write('reg_current_step', 3);
    Get.toNamed('/register/password');
  }

  // Save password data and proceed to full name screen
  void savePasswordAndNext(String passwordValue, String confirmPasswordValue) {
    password.value = passwordValue;
    confirmPassword.value = confirmPasswordValue;
    _storage.write('reg_password', passwordValue);
    _storage.write('reg_confirm_password', confirmPasswordValue);
    currentStep.value = 4;
    _storage.write('reg_current_step', 4);
    Get.toNamed('/register/fullname');
  }

  // Save full name and register user
  void saveFullNameAndRegister(
    String firstNameValue,
    String lastNameValue,
  ) async {
    firstName.value = firstNameValue;
    lastName.value = lastNameValue;
    _storage.write('reg_first_name', firstNameValue);
    _storage.write('reg_last_name', lastNameValue);

    // Call registration API
    await _registerUser();
  }

  // Register user with cached data
  Future<void> _registerUser() async {
    try {
      isLoading.value = true;

      final authController = Get.find<AuthController>();
      final success = await authController.registerUser(
        username: username.value,
        email: email.value,
        password: password.value,
      );

      if (success) {
        // Clear cached registration data
        clearRegistrationData();

        // Show success dialog
        Get.dialog(
          AlertDialog(
            title: Row(
              children: [
                Icon(Icons.check_circle, color: TColors.success),
                const SizedBox(width: 8),
                const Text('Account Created!'),
              ],
            ),
            content: const Text(
              'Your account has been created successfully. '
              'Please login to continue.',
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Get.back();
                  Get.offAllNamed('/login');
                },
                child: const Text('Go to Login'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Registration failed: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Clear registration data from cache
  void clearRegistrationData() {
    username.value = '';
    email.value = '';
    password.value = '';
    confirmPassword.value = '';
    firstName.value = '';
    lastName.value = '';
    currentStep.value = 1;

    _storage.remove('reg_username');
    _storage.remove('reg_email');
    _storage.remove('reg_password');
    _storage.remove('reg_confirm_password');
    _storage.remove('reg_first_name');
    _storage.remove('reg_last_name');
    _storage.remove('reg_current_step');
  }

  // Go back to previous step
  void goToPreviousStep() {
    if (currentStep.value > 1) {
      currentStep.value--;
      _storage.write('reg_current_step', currentStep.value);

      switch (currentStep.value) {
        case 1:
          Get.offAndToNamed('/register/username');
          break;
        case 2:
          Get.offAndToNamed('/register/email');
          break;
        case 3:
          Get.offAndToNamed('/register/password');
          break;
      }
    }
  }
}
