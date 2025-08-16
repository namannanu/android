// ignore_for_file: avoid_print

import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../common/services/api_service.dart';
import '../../../models/event_model.dart';

class EventController extends GetxController {
  final ApiService _apiService = ApiService();

  // Observable variables
  var events = <EventModel>[].obs;
  var isLoading = false.obs;
  var isLoadingDetails = false.obs;
  var selectedEvent = Rxn<EventModel>();
  var eventStats = {}.obs;

  // Filtered events
  List<EventModel> get upcomingEvents =>
      events.where((event) => event.isUpcoming).toList();

  List<EventModel> get activeEvents =>
      events.where((event) => event.isActive).toList();

  List<EventModel> get completedEvents =>
      events.where((event) => event.isCompleted).toList();

  @override
  void onInit() {
    super.onInit();
    fetchEvents();
  }

  // Fetch all events
  Future<void> fetchEvents() async {
    try {
      isLoading.value = true;

      // Debug authentication state
      await _apiService.debugAuthState();

      final response = await _apiService.getAllEvents();

      final eventsList = (response['data'] as List? ?? [])
          .map(
            (eventData) =>
                EventModel.fromJson(eventData as Map<String, dynamic>),
          )
          .toList();

      events.value = eventsList;

      events.sort((a, b) => a.date.compareTo(b.date));
    } catch (e) {
      if (e.toString().contains('Authentication failed') ||
          e.toString().contains('session may have expired')) {
        Get.snackbar(
          'Session Expired',
          'Please log in again to access events.',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          'Error',
          'Failed to fetch events: ${e.toString()}',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  // Fetch a specific event
  Future<EventModel?> fetchEvent(String eventId) async {
    try {
      isLoadingDetails.value = true;
      selectedEvent.value = null; // Clear previous event data

      print('🔍 Fetching event details for ID: $eventId');

      final response = await _apiService.getEventById(eventId);

      // Handle different response structures
      Map<String, dynamic> eventData;
      if (response['data'] != null && response['data']['event'] != null) {
        eventData = response['data']['event'] as Map<String, dynamic>;
      } else if (response['data'] != null) {
        eventData = response['data'] as Map<String, dynamic>;
      } else {
        eventData = response;
      }

      final event = EventModel.fromJson(eventData);
      selectedEvent.value = event;

      // Update the event in the list if it exists
      final index = events.indexWhere((e) => e.id == eventId);
      if (index != -1) {
        events[index] = event;
      }

      return event;
    } catch (e) {
      print('❌ Error fetching event details: $e');

      // Clear the selected event on error
      selectedEvent.value = null;

      Get.snackbar(
        'Error',
        'Failed to fetch event details. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      return null;
    } finally {
      isLoadingDetails.value = false;
    }
  }

  // Create a new event (for organizers/admins)
  Future<bool> createEvent(Map<String, dynamic> eventData) async {
    try {
      isLoading.value = true;

      final response = await _apiService.createEvent(eventData);
      final newEvent = EventModel.fromJson(
        response['data'] as Map<String, dynamic>,
      );
      events.add(newEvent);
      events.sort((a, b) => a.date.compareTo(b.date));

      Get.snackbar(
        'Success',
        'Event created successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to create event: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Update an existing event
  Future<bool> updateEvent(
    String eventId,
    Map<String, dynamic> eventData,
  ) async {
    try {
      isLoading.value = true;

      final response = await _apiService.updateEvent(eventId, eventData);
      final updatedEvent = EventModel.fromJson(
        response['data'] as Map<String, dynamic>,
      );

      final index = events.indexWhere((e) => e.id == eventId);
      if (index != -1) {
        events[index] = updatedEvent;
      }

      if (selectedEvent.value?.id == eventId) {
        selectedEvent.value = updatedEvent;
      }

      Get.snackbar(
        'Success',
        'Event updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update event: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Delete an event
  Future<bool> deleteEvent(String eventId) async {
    try {
      isLoading.value = true;

      await _apiService.deleteEvent(eventId);
      events.removeWhere((e) => e.id == eventId);

      if (selectedEvent.value?.id == eventId) {
        selectedEvent.value = null;
      }

      Get.snackbar(
        'Success',
        'Event deleted successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );

      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to delete event: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Fetch event statistics
  Future<void> fetchEventStats() async {
    try {
      final response = await _apiService.getEventStats();
      eventStats.value = response;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to fetch event statistics: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Helper methods
  void selectEvent(EventModel event) {
    selectedEvent.value = event;
  }

  void clearSelectedEvent() {
    selectedEvent.value = null;
  }

  // Search events
  List<EventModel> searchEvents(String query) {
    if (query.isEmpty) return events;

    return events.where((event) {
      return event.name.toLowerCase().contains(query.toLowerCase()) ||
          event.description?.toLowerCase().contains(query.toLowerCase()) ==
              true ||
          event.location.toLowerCase().contains(query.toLowerCase()) ||
          event.organizerName.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Filter events by status
  List<EventModel> getEventsByStatus(String status) {
    return events.where((event) => event.status == status).toList();
  }

  // Get events by date range
  List<EventModel> getEventsInDateRange(DateTime start, DateTime end) {
    return events.where((event) {
      return event.date.isAfter(start.subtract(Duration(days: 1))) &&
          event.date.isBefore(end.add(Duration(days: 1)));
    }).toList();
  }

  // Refresh events
  Future<void> refreshEvents() async {
    await fetchEvents();
  }
}
