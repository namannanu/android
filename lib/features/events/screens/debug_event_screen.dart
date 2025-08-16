// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/services/api_service.dart';
import '../../../features/authentication/controllers/auth_controller.dart';

class DebugEventScreen extends StatefulWidget {
  const DebugEventScreen({super.key});

  @override
  State<DebugEventScreen> createState() => _DebugEventScreenState();
}

class _DebugEventScreenState extends State<DebugEventScreen> {
  final ApiService _apiService = ApiService();
  final TextEditingController _eventIdController = TextEditingController();
  String _result = '';
  bool _isLoading = false;

  Future<void> _testEventAPI() async {
    setState(() {
      _isLoading = true;
      _result = '';
    });

    try {
      final authController = Get.find<AuthController>();
      final eventId = _eventIdController.text.trim();

      if (eventId.isEmpty) {
        setState(() {
          _result = 'Please enter an event ID';
          _isLoading = false;
        });
        return;
      }

      print('🧪 Testing event API with ID: $eventId');
      print('🔑 Auth token: ${authController.authToken.value}');

      final response = await _apiService.getEventById(eventId);

      setState(() {
        _result = 'Success!\n\n${response.toString()}';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _result = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _testHealthAPI() async {
    setState(() {
      _isLoading = true;
      _result = '';
    });

    try {
      print('🧪 Testing health API');
      final response = await _apiService.testConnection();
      final isHealthy = response['success'] == true;

      setState(() {
        _result = 'Health Check ${isHealthy ? "Success" : "Failed"}!';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _result = 'Health Check Error: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Debug Event API')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Health Check
            ElevatedButton(
              onPressed: _isLoading ? null : _testHealthAPI,
              child: const Text('Test Health API'),
            ),
            const SizedBox(height: 16),

            // Event ID Input
            TextField(
              controller: _eventIdController,
              decoration: const InputDecoration(
                labelText: 'Event ID',
                hintText: 'Enter event ID to test',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Test Event API
            ElevatedButton(
              onPressed: _isLoading ? null : _testEventAPI,
              child: const Text('Test Event API'),
            ),
            const SizedBox(height: 16),

            // Auth Status
            Obx(() {
              final authController = Get.find<AuthController>();
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: authController.isLoggedIn.value
                      ? Colors.green
                      : Colors.red,
                  border: Border.all(
                    color: authController.isLoggedIn.value
                        ? Colors.green
                        : Colors.red,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Auth Status: ${authController.isLoggedIn.value ? "Logged In" : "Not Logged In"}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: authController.isLoggedIn.value
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                    if (authController.isLoggedIn.value) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Token: ${authController.authToken.value.substring(0, 20)}...',
                      ),
                      Text(
                        'User: ${authController.user.value?.email ?? "Unknown"}',
                      ),
                    ],
                  ],
                ),
              );
            }),
            const SizedBox(height: 16),

            // Loading indicator
            if (_isLoading) const Center(child: CircularProgressIndicator()),

            // Result
            if (_result.isNotEmpty)
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      _result,
                      style: const TextStyle(
                        fontSize: 12,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
