import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'features/authentication/controllers/auth_controller.dart';
import 'common/services/api_service.dart';
import 'app.dart';

void main() async {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize GetStorage
  await GetStorage.init();

  // Initialize ApiService
  final apiService = ApiService();
  await apiService.init();
  Get.put(apiService); // Make ApiService available globally through Get

  // Initialize controllers
  Get.put(AuthController());

  runApp(const App());
}
