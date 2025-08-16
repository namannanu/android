import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/config/app_config.dart';

class QuickSettingsWidget extends StatelessWidget {
  const QuickSettingsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.settings),
      onSelected: (String value) {
        switch (value) {
          case 'full_settings':
            Get.toNamed('/settings');
            break;
          case 'toggle_theme':
            _toggleTheme();
            break;
          case 'toggle_demo_mode':
            _toggleDemoMode();
            break;
          case 'debug_tools':
            Get.toNamed('/debug-event');
            break;
        }
      },
      itemBuilder: (BuildContext context) => [
        const PopupMenuItem<String>(
          value: 'full_settings',
          child: ListTile(
            leading: Icon(Icons.settings),
            title: Text('Full Settings'),
            dense: true,
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: 'toggle_theme',
          child: ListTile(
            leading: Icon(Get.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            title: Text(Get.isDarkMode ? 'Light Mode' : 'Dark Mode'),
            dense: true,
          ),
        ),
        PopupMenuItem<String>(
          value: 'toggle_demo_mode',
          child: ListTile(
            leading: Icon(
              AppConfig.isDemoMode ? Icons.toggle_off : Icons.toggle_on,
            ),
            title: Text(AppConfig.isDemoMode ? 'Disable Demo' : 'Enable Demo'),
            dense: true,
          ),
        ),
        const PopupMenuItem<String>(
          value: 'debug_tools',
          child: ListTile(
            leading: Icon(Icons.bug_report),
            title: Text('Debug Tools'),
            dense: true,
          ),
        ),
      ],
    );
  }

  void _toggleTheme() {
    final isDark = Get.isDarkMode;
    Get.changeThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
    AppConfig.themeMode = isDark ? 'light' : 'dark';

    Get.snackbar(
      'Theme Changed',
      isDark ? 'Switched to Light Mode' : 'Switched to Dark Mode',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }

  void _toggleDemoMode() {
    AppConfig.isDemoMode = !AppConfig.isDemoMode;

    Get.snackbar(
      'Demo Mode',
      AppConfig.isDemoMode ? 'Demo Mode Enabled' : 'Demo Mode Disabled',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }
}
