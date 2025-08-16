import 'package:flutter/material.dart';
import '../../common/services/api_service.dart';

/// Simple API Test Runner for debugging frontend connectivity
class ApiTestRunner {
  static final ApiService _apiService = ApiService();

  /// Test basic API connectivity and display results
  static Future<void> runFrontendApiTest(BuildContext context) async {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 16),
            Text('Testing API connectivity...'),
          ],
        ),
      ),
    );

    try {
      // Run comprehensive API test
      final testResults = {
        'isConnected': await _apiService.testFrontendConnectivity(),
      };

      // Close loading dialog
      if (context.mounted) Navigator.of(context).pop();

      // Show results
      if (context.mounted) {
        _showTestResults(context, testResults);
      }
    } catch (e) {
      // Close loading dialog
      if (context.mounted) Navigator.of(context).pop();

      // Show error
      if (context.mounted) {
        _showError(context, e.toString());
      }
    }
  }

  /// Test only basic connection
  static Future<void> runQuickConnectionTest(BuildContext context) async {
    try {
      final response = await _apiService.testConnection();
      final isConnected = response['success'] == true;

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isConnected
                  ? '✅ API Connected Successfully'
                  : '⚠️ API Unavailable - Using Demo Mode',
            ),
            backgroundColor: isConnected ? Colors.green : Colors.orange,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Connection Test Failed: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  /// Test mock authentication
  static Future<void> runMockAuthTest(BuildContext context) async {
    try {
      final result = await _apiService.loginUser('test@demo.com', 'test123');
      final status = result['status'] ?? 'unknown';
      final message = result['message'] ?? 'No message';

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Mock Login: $status - $message'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Mock Auth Failed: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  static void _showTestResults(
    BuildContext context,
    Map<String, dynamic> results,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('API Test Results'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Backend URL: ${results['baseUrl']}'),
              Text('Timeout: ${results['timeout']}s'),
              Text('Demo Mode: ${results['isDemoMode']}'),
              const Divider(),
              const Text(
                'Test Results:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ..._buildTestResultsWidgets(results['tests'] ?? {}),
            ],
          ),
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

  static List<Widget> _buildTestResultsWidgets(Map<String, dynamic> tests) {
    return tests.entries.map((entry) {
      final testName = entry.key;
      final testResult = entry.value as Map<String, dynamic>;
      final status = testResult['status'] as String? ?? 'unknown';
      final isSuccess = status == 'success';

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(
              isSuccess ? Icons.check_circle : Icons.error,
              color: isSuccess ? Colors.green : Colors.red,
              size: 16,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '$testName: $status',
                style: TextStyle(color: isSuccess ? Colors.green : Colors.red),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  static void _showError(BuildContext context, String error) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('API Test Error'),
        content: Text('Failed to run API tests:\n\n$error'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

/// Widget to add API test buttons to any screen
class ApiTestWidget extends StatelessWidget {
  final bool showFullTests;

  const ApiTestWidget({super.key, this.showFullTests = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.bug_report, color: Colors.orange),
                const SizedBox(width: 8),
                Text(
                  'API Debug Tools',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () =>
                        ApiTestRunner.runQuickConnectionTest(context),
                    icon: const Icon(Icons.wifi, size: 16),
                    label: const Text('Quick Test'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => ApiTestRunner.runMockAuthTest(context),
                    icon: const Icon(Icons.login, size: 16),
                    label: const Text('Auth Test'),
                  ),
                ),
              ],
            ),
            if (showFullTests) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => ApiTestRunner.runFrontendApiTest(context),
                  icon: const Icon(Icons.analytics, size: 16),
                  label: const Text('Full API Test'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
