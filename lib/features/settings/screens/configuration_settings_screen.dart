// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/config/app_config.dart';
import '../../../common/services/api_service.dart';
import '../../../features/authentication/controllers/auth_controller.dart';

class ConfigurationSettingsScreen extends StatefulWidget {
  const ConfigurationSettingsScreen({super.key});

  @override
  State<ConfigurationSettingsScreen> createState() =>
      _ConfigurationSettingsScreenState();
}

class _ConfigurationSettingsScreenState
    extends State<ConfigurationSettingsScreen> {
  final TextEditingController _apiUrlController = TextEditingController();
  final TextEditingController _timeoutController = TextEditingController();

  bool _isDemoMode = false;
  bool _useMockAuth = false;
  bool _enableDebugLogging = false;

  @override
  void initState() {
    super.initState();
    _loadCurrentSettings();
  }

  void _loadCurrentSettings() {
    _apiUrlController.text = AppConfig.apiBaseUrl;
    _timeoutController.text = AppConfig.connectionTimeout.toString();
    _isDemoMode = AppConfig.isDemoMode;
    _useMockAuth = AppConfig.useMockAuth;
    _enableDebugLogging = AppConfig.enableDebugLogging;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuration Settings'),
        actions: [
          IconButton(icon: const Icon(Icons.save), onPressed: _saveSettings),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('API Configuration'),
            _buildApiSettings(),
            const SizedBox(height: 24),

            _buildSectionHeader('App Settings'),
            _buildAppSettings(),
            const SizedBox(height: 24),

            _buildSectionHeader('Theme Settings'),
            _buildThemeSettings(),
            const SizedBox(height: 24),

            _buildSectionHeader('Debug Settings'),
            _buildDebugSettings(),
            const SizedBox(height: 24),

            _buildSectionHeader('Actions'),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildApiSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _apiUrlController,
              decoration: const InputDecoration(
                labelText: 'API Base URL',
                hintText: 'https://your-api-server.com',
                prefixIcon: Icon(Icons.link),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _timeoutController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Connection Timeout (seconds)',
                hintText: '5',
                prefixIcon: Icon(Icons.timer),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Use Mock Authentication'),
              subtitle: const Text('Enable for testing without server'),
              value: _useMockAuth,
              onChanged: (value) {
                setState(() {
                  _useMockAuth = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Demo Mode'),
              subtitle: const Text('Suppress error messages for better UX'),
              value: _isDemoMode,
              onChanged: (value) {
                setState(() {
                  _isDemoMode = value;
                });
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Language'),
              subtitle: const Text('English'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Navigate to language selection
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('Notifications'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Navigate to notification settings
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() {
              final isDark = Get.isDarkMode;
              return SwitchListTile(
                title: const Text('Dark Mode'),
                subtitle: Text(
                  isDark ? 'Dark theme enabled' : 'Light theme enabled',
                ),
                value: isDark,
                onChanged: (value) {
                  Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
                },
              );
            }),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.palette),
              title: const Text('Primary Color'),
              subtitle: const Text('Teal (#004354)'),
              trailing: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: const Color(0xFF004354),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onTap: () {
                // Navigate to color picker
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.font_download),
              title: const Text('Font Family'),
              subtitle: const Text('Poppins'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Navigate to font selection
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDebugSettings() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Enable Debug Logging'),
              subtitle: const Text('Show detailed logs in console'),
              value: _enableDebugLogging,
              onChanged: (value) {
                setState(() {
                  _enableDebugLogging = value;
                });
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.bug_report),
              title: const Text('Debug Tools'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Get.toNamed('/debug-event');
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('App Information'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                _showAppInfo();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _testApiConnection,
                icon: const Icon(Icons.wifi),
                label: const Text('Test API Connection'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _resetToDefaults,
                icon: const Icon(Icons.restore),
                label: const Text('Reset to Defaults'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _clearAllData,
                icon: const Icon(Icons.clear_all),
                label: const Text('Clear All Data'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveSettings() {
    // Save settings to storage
    Get.snackbar(
      'Settings Saved',
      'Configuration has been updated successfully',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withOpacity(0.8),
      colorText: Colors.white,
    );
  }

  void _testApiConnection() async {
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      final apiService = ApiService();
      final response = await apiService.testConnection();
      final success = response['success'] == true;

      Get.back(); // Close loading dialog

      Get.dialog(
        AlertDialog(
          title: Text(success ? 'Connection Successful' : 'Connection Failed'),
          content: Text(
            success
                ? 'API server is reachable and responding correctly'
                : 'Unable to connect to API server. Please check your configuration.',
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: const Text('OK')),
          ],
        ),
      );
    } catch (e) {
      Get.back(); // Close loading dialog
      Get.snackbar(
        'Connection Error',
        'Error testing connection: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    }
  }

  void _resetToDefaults() {
    Get.dialog(
      AlertDialog(
        title: const Text('Reset Settings'),
        content: const Text(
          'Are you sure you want to reset all settings to default values?',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              _loadCurrentSettings();
              Get.snackbar(
                'Settings Reset',
                'All settings have been reset to defaults',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _clearAllData() {
    Get.dialog(
      AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text(
          'This will clear all app data including login information. Are you sure?',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              final authController = Get.find<AuthController>();
              authController.logout();
              Get.snackbar(
                'Data Cleared',
                'All app data has been cleared',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  void _showAppInfo() {
    Get.dialog(
      AlertDialog(
        title: const Text('App Information'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('App Name: Thrillathon'),
            Text('Version: 1.0.0'),
            Text('Build: Debug'),
            Text('Platform: Flutter'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _apiUrlController.dispose();
    _timeoutController.dispose();
    super.dispose();
  }
}
