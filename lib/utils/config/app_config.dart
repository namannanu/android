import 'package:get_storage/get_storage.dart';

class AppConfig {
  static final GetStorage _storage = GetStorage();

  // Configuration Keys
  static const String _apiBaseUrlKey = 'api_base_url';
  static const String _connectionTimeoutKey = 'connection_timeout';
  static const String _useMockAuthKey = 'use_mock_auth';
  static const String _isDemoModeKey = 'is_demo_mode';
  static const String _enableDebugLoggingKey = 'enable_debug_logging';
  static const String _themeMode = 'theme_mode';
  static const String _primaryColorKey = 'primary_color';
  static const String _fontFamilyKey = 'font_family';
  static const String _languageKey = 'language';

  // Default Values
  static const String _defaultApiBaseUrl = 'https://correct-three.vercel.app';
  static const int _defaultConnectionTimeout = 5;
  static const bool _defaultUseMockAuth = false;
  static const bool _defaultIsDemoMode = false;
  static const bool _defaultEnableDebugLogging = false;
  static const String _defaultThemeMode = 'light';
  static const int _defaultPrimaryColor = 0xFF004354;
  static const String _defaultFontFamily = 'Poppins';
  static const String _defaultLanguage = 'en';

  // API Configuration
  static String get apiBaseUrl =>
      _storage.read(_apiBaseUrlKey) ?? _defaultApiBaseUrl;
  static set apiBaseUrl(String value) => _storage.write(_apiBaseUrlKey, value);

  static int get connectionTimeout =>
      _storage.read(_connectionTimeoutKey) ?? _defaultConnectionTimeout;
  static set connectionTimeout(int value) =>
      _storage.write(_connectionTimeoutKey, value);

  static bool get useMockAuth =>
      _storage.read(_useMockAuthKey) ?? _defaultUseMockAuth;
  static set useMockAuth(bool value) => _storage.write(_useMockAuthKey, value);

  static bool get isDemoMode =>
      _storage.read(_isDemoModeKey) ?? _defaultIsDemoMode;
  static set isDemoMode(bool value) => _storage.write(_isDemoModeKey, value);

  static bool get enableDebugLogging =>
      _storage.read(_enableDebugLoggingKey) ?? _defaultEnableDebugLogging;
  static set enableDebugLogging(bool value) =>
      _storage.write(_enableDebugLoggingKey, value);

  // UI Configuration
  static String get themeMode => _storage.read(_themeMode) ?? _defaultThemeMode;
  static set themeMode(String value) => _storage.write(_themeMode, value);

  static int get primaryColor =>
      _storage.read(_primaryColorKey) ?? _defaultPrimaryColor;
  static set primaryColor(int value) => _storage.write(_primaryColorKey, value);

  static String get fontFamily =>
      _storage.read(_fontFamilyKey) ?? _defaultFontFamily;
  static set fontFamily(String value) => _storage.write(_fontFamilyKey, value);

  static String get language => _storage.read(_languageKey) ?? _defaultLanguage;
  static set language(String value) => _storage.write(_languageKey, value);

  // Reset all settings to defaults
  static void resetToDefaults() {
    _storage.remove(_apiBaseUrlKey);
    _storage.remove(_connectionTimeoutKey);
    _storage.remove(_useMockAuthKey);
    _storage.remove(_isDemoModeKey);
    _storage.remove(_enableDebugLoggingKey);
    _storage.remove(_themeMode);
    _storage.remove(_primaryColorKey);
    _storage.remove(_fontFamilyKey);
    _storage.remove(_languageKey);
  }

  // Clear all app data
  static void clearAllData() {
    _storage.erase();
  }

  // Export configuration as Map
  static Map<String, dynamic> exportConfig() {
    return {
      'api_base_url': apiBaseUrl,
      'connection_timeout': connectionTimeout,
      'use_mock_auth': useMockAuth,
      'is_demo_mode': isDemoMode,
      'enable_debug_logging': enableDebugLogging,
      'theme_mode': themeMode,
      'primary_color': primaryColor,
      'font_family': fontFamily,
      'language': language,
    };
  }

  // Import configuration from Map
  static void importConfig(Map<String, dynamic> config) {
    if (config.containsKey('api_base_url')) {
      apiBaseUrl = config['api_base_url'];
    }
    if (config.containsKey('connection_timeout')) {
      connectionTimeout = config['connection_timeout'];
    }
    if (config.containsKey('use_mock_auth')) {
      useMockAuth = config['use_mock_auth'];
    }
    if (config.containsKey('is_demo_mode')) {
      isDemoMode = config['is_demo_mode'];
    }
    if (config.containsKey('enable_debug_logging')) {
      enableDebugLogging = config['enable_debug_logging'];
    }
    if (config.containsKey('theme_mode')) {
      themeMode = config['theme_mode'];
    }
    if (config.containsKey('primary_color')) {
      primaryColor = config['primary_color'];
    }
    if (config.containsKey('font_family')) {
      fontFamily = config['font_family'];
    }
    if (config.containsKey('language')) {
      language = config['language'];
    }
  }
}
