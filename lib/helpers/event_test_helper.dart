import 'dart:convert';
import 'package:logger/logger.dart';
import '../common/services/api_service.dart';

class EventTestHelper {
  static final ApiService _apiService = ApiService();
  static final Logger _logger = Logger();

  static Future<void> testEventsAPI() async {
    _logger.i('🔍 Testing Events API...');

    try {
      // Test public events endpoint
      _logger.i('📡 Fetching events from API...');
      final response = await _apiService.getAllEvents();
      final events = (response['data'] as List? ?? [])
          .cast<Map<String, dynamic>>();

      _logger.i('✅ Successfully fetched ${events.length} events');

      if (events.isNotEmpty) {
        final firstEvent = events.first;
        _logger.i('📋 First event sample:');
        _logger.i('Name: ${firstEvent['name']}');
        _logger.i('Location: ${firstEvent['location']}');
        _logger.i('Price: ₹${firstEvent['ticketPrice']}');
        _logger.i('Date: ${firstEvent['date']}');
        _logger.i('Status: ${firstEvent['status']}');

        // Test event details
        final eventId = firstEvent['_id'];
        _logger.i('🔍 Testing event details for ID: $eventId');

        final eventDetails = await _apiService.getEventById(eventId);
        _logger.i('✅ Successfully fetched event details');
        _logger.i('Event details: ${eventDetails['name']}');
      }

      // Test stats
      try {
        _logger.i('📊 Testing event stats...');
        final stats = await _apiService.getEventStats();
        _logger.i('✅ Event stats: ${jsonEncode(stats)}');
      } catch (e) {
        _logger.w('⚠️ Stats endpoint failed: $e');
      }
    } catch (e) {
      _logger.e('❌ Events API test failed: $e');
    }
  }
}
