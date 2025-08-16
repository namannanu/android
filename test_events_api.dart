import 'package:logger/logger.dart';
import 'lib/common/services/api_service.dart';

void main() async {
  final logger = Logger();
  logger.i('🧪 Testing Events API...');

  final apiService = ApiService();

  try {
    // Test getAllEvents
    logger.i('📋 Testing getAllEvents...');
    final response = await apiService.getAllEvents();
    final events = (response['data'] as List? ?? [])
        .cast<Map<String, dynamic>>();
    logger.i('✅ Success! Found ${events.length} events');

    if (events.isNotEmpty) {
      logger.i('📄 First event details:');
      final firstEvent = events.first;
      logger.d('Event ID: ${firstEvent['_id']}');
      logger.i('Name: ${firstEvent['name']}');
      logger.i('Location: ${firstEvent['location']}');
      logger.i('Date: ${firstEvent['date']}');
      logger.i('Price: ₹${firstEvent['ticketPrice']}');
      logger.i('Status: ${firstEvent['status']}');

      // Test getEventById
      logger.i('🔍 Testing getEventById...');
      final eventId = firstEvent['_id'];
      final detailsResponse = await apiService.getEventById(eventId);
      final eventDetails = detailsResponse['data'] as Map<String, dynamic>;
      logger.i(
        '✅ Success! Event details retrieved for: ${eventDetails['name']}',
      );
    }

    logger.i('🎉 All tests passed! Events API is working correctly.');
  } catch (e) {
    logger.e('❌ Error: $e');
  }
}
