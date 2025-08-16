import 'package:flutter/material.dart';
import '../widgets/connection_status_widget.dart';

/// Example of how to integrate the ConnectionStatusWidget into your app
/// This can be added to any screen where you want to show backend status

class ExampleUsageScreen extends StatelessWidget {
  const ExampleUsageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connection Status Example')),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            // Add the connection status widget at the top of any screen
            ConnectionStatusWidget(),

            // Your other content here
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'App Features',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Text(
                    '✅ All features work in demo mode\n'
                    '✅ Automatic fallback to mock data\n'
                    '✅ Fast connection testing (10s timeout)\n'
                    '✅ Clean error handling\n'
                    '✅ Professional user experience',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Quick integration guide:
/// 
/// 1. Import the widget:
///    import '../common/widgets/connection_status_widget.dart';
/// 
/// 2. Add to any screen:
///    const ConnectionStatusWidget()
/// 
/// 3. Customize placement:
///    - At top of screen for immediate visibility
///    - In settings page for technical details
///    - In a drawer for easy access
///    - As a floating indicator
/// 
/// The widget automatically:
/// - Tests backend connection on load
/// - Shows real-time status
/// - Provides user-friendly explanations
/// - Includes manual refresh option
/// - Displays demo mode indicator when needed
