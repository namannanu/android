import 'dart:io';
import 'package:logger/logger.dart';
import 'lib/common/services/api_service.dart';

void main() async {
  final logger = Logger();

  logger.i('🔍 Testing API Connection...');
  logger.i('==================================');

  final apiService = ApiService();

  // Test 1: Basic connection
  logger.i('\n1. Testing basic connection...');
  try {
    final response = await apiService.testConnection();
    final isConnected = response['success'] == true;
    if (isConnected) {
      logger.i('✅ Connection successful!');
      logger.d('Response: ${response['message'] ?? 'No message'}');
    } else {
      logger.e('❌ Connection failed!');
    }
  } catch (e) {
    logger.e('❌ Connection error: $e');
  }

  // Test 2: Test authentication
  logger.i('\n2. Testing authentication...');
  try {
    final loginResult = await apiService.loginUser('test@demo.com', 'test123');
    logger.i('🔐 Login result: ${loginResult['status']}');
    logger.i('📝 Message: ${loginResult['message']}');
  } catch (e) {
    logger.e('❌ Login error: $e');
  }

  logger.i('\n✅ API connection tests completed!');
  exit(0);
}
