import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';
import '../../../common/services/api_service.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  static AuthController get instance => Get.find();

  final ApiService _apiService = ApiService();
  final GetStorage _storage = GetStorage();
  final Logger _logger = Logger();

  // Observable variables
  final Rx<UserModel?> user = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isLoggedIn = false.obs;
  final RxString authToken = ''.obs;
  final RxBool isPasswordVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserFromStorage();
  }

  // Load user data from local storage
  void _loadUserFromStorage() {
    final userData = _storage.read('user');
    final token = _storage.read('auth_token');

    if (userData != null && token != null) {
      user.value = UserModel.fromJson(userData);
      authToken.value = token;
      isLoggedIn.value = true;
    }
  }

  // Save user data to local storage
  void _saveUserToStorage(UserModel userModel, String token) {
    _storage.write('user', userModel.toJson());
    _storage.write('auth_token', token);
  }

  // Register new user
  Future<bool> registerUser({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      final response = await _apiService.registerUser({
        'name': username,
        'email': email,
        'password': password,
      });

      if (response['status'] == 'success') {
        final token = response['token'];
        authToken.value = token;
        isLoggedIn.value = true;

        // Save token to storage
        _storage.write('auth_token', token);

        Get.snackbar('Success', 'Account created successfully! Please login.');
        return true;
      } else {
        Get.snackbar('Error', response['message'] ?? 'Registration failed');
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'Registration failed: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Login user
  Future<bool> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      final response = await _apiService.loginUser(email, password);

      if (response['status'] == 'success') {
        final userData = response['data']['user'];
        final token = response['token'];

        user.value = UserModel.fromJson(userData);
        authToken.value = token;
        isLoggedIn.value = true;

        _saveUserToStorage(user.value!, token);

        Get.snackbar('Success', 'Logged in successfully!');
        return true;
      } else {
        Get.snackbar('Error', response['message'] ?? 'Login failed');
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'Login failed: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Logout user
  Future<void> logout() async {
    try {
      if (authToken.value.isNotEmpty) {
        await _apiService.logoutUser(authToken.value);
      }
    } catch (e) {
      // Even if API call fails, we still log out locally
      _logger.w('Logout API call failed: $e');
    }

    user.value = null;
    authToken.value = '';
    isLoggedIn.value = false;

    _storage.remove('user');
    _storage.remove('auth_token');

    Get.snackbar('Success', 'Logged out successfully!');
    Get.offAllNamed('/login'); // Navigate to login screen
  }

  // Update user profile
  Future<bool> updateUserProfile(UserModel updatedUser) async {
    try {
      isLoading.value = true;

      // Call API to update user profile
      // This would typically involve making a PUT request to your backend

      user.value = updatedUser;
      _saveUserToStorage(updatedUser, authToken.value);

      Get.snackbar('Success', 'Profile updated successfully!');
      return true;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update profile: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Get current user
  UserModel? get currentUser => user.value;

  // Check if user is verified (placeholder - can be implemented when backend supports it)
  bool get isUserVerified => true; // For now, assume all users are verified

  // Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }
}
