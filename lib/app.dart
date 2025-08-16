import 'package:first/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'common/services/api_service.dart';

import 'features/authentication/screens/login_screen.dart';
import 'features/authentication/screens/login_success_screen.dart';
import 'features/authentication/screens/register/register_screen.dart';
import 'features/authentication/screens/register/username_screen.dart';
import 'features/authentication/screens/register/email_screen.dart';
import 'features/authentication/screens/register/password_screen.dart';
import 'features/authentication/screens/register/fullname_screen.dart';
import 'features/events/screens/event_list_screen.dart';
import 'features/events/screens/event_detail_screen.dart';
import 'features/events/screens/debug_event_screen.dart';
import 'features/face/face.dart';
import 'features/onboarding/onboarding.dart';
import 'features/settings/screens/configuration_settings_screen.dart';
import 'features/notifications/screens/notification_screen.dart';
import 'navigation_menu.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Thrillathon',
      themeMode: ThemeMode.system,
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      home: const AuthWrapper(),
      getPages: [
        // Main Navigation
        GetPage(name: '/home', page: () => const NavigationMenu()),

        // Authentication
        GetPage(name: '/login', page: () =>  LoginScreen()),
        GetPage(name: '/register', page: () => const RegisterScreen()),
        GetPage(name: '/login-success', page: () => const LoginSuccessScreen()),

        // Multi-step Registration
        GetPage(name: '/register/username', page: () => const UsernameScreen()),
        GetPage(name: '/register/email', page: () => const EmailScreen()),
        GetPage(name: '/register/password', page: () => const PasswordScreen()),
        GetPage(name: '/register/fullname', page: () => const FullNameScreen()),

        // Onboarding
        GetPage(name: '/onboarding', page: () => const OnBoardingScreen()),

        // Tickets
        // GetPage(name: '/tickets', page: () => const TicketsScreen()),
        //GetPage(name: '/ticket-details',page: () => const TicketDetailsScreen(),),

        // Events
        GetPage(name: '/events', page: () => const EventListScreen()),
        GetPage(
          name: '/event-details',
          page: () => EventDetailScreen(eventId: Get.arguments ?? ''),
        ),
        GetPage(
          name: '/EventDetailScreen',
          page: () =>
              EventDetailScreen(eventId: Get.parameters['eventId'] ?? ''),
        ),
        GetPage(name: '/debug-event', page: () => const DebugEventScreen()),

        // Settings
        GetPage(
          name: '/settings',
          page: () => const ConfigurationSettingsScreen(),
        ),

        // Face Detection
         GetPage(name: '/FaceDetectionScreen', page: () => const FaceDetectionScreen()),

        // Notifications
        GetPage(name: '/notifications', page: () => const NotificationScreen()),
      ],
      debugShowCheckedModeBanner: false,
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  final Logger _logger = Logger();
  bool? isAuthenticated;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    // Delay the auth check to ensure everything is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAuthState();
    });
  }

  Future<void> _checkAuthState() async {
    try {
      // Add a small delay to ensure ApiService is ready
      await Future.delayed(const Duration(milliseconds: 100));

      final apiService = ApiService();
      final token = await apiService.getStoredToken();

      if (mounted) {
        setState(() {
          isAuthenticated = (token != null && token.isNotEmpty);
          isLoading = false;
        });
      }
    } catch (e) {
      _logger.e('Error checking auth state: $e');
      if (mounted) {
        setState(() {
          isAuthenticated = false;
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return isAuthenticated == true
        ? const NavigationMenu()
        : const OnBoardingScreen();
  }
}
