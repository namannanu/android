import '../config/app_config.dart';

class ApiConstants {
  static String get api => AppConfig.apiBaseUrl;
  static String get baseUrl => AppConfig.apiBaseUrl;

  // Static fallback values for when config is not available
  static const String fallbackApi = "https://correct-three.vercel.app";
  static const String fallbackBaseUrl = "https://correct-three.vercel.app";
}
