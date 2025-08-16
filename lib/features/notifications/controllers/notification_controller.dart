import 'package:get/get.dart';
import 'package:logger/logger.dart';
import '../models/notification_model.dart';
import '../../authentication/controllers/auth_controller.dart';

class NotificationController extends GetxController {
  static NotificationController get instance => Get.find();

  final AuthController _authController = Get.find<AuthController>();
  final Logger _logger = Logger();

  // Observable variables
  final RxList<NotificationModel> notifications = <NotificationModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxInt unreadCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    if (_authController.isLoggedIn.value) {
      loadNotifications();
    }
  }

  // Load user notifications
  Future<void> loadNotifications() async {
    if (_authController.currentUser == null) return;

    try {
      isLoading.value = true;

      // For demo purposes, create some sample notifications
      final demoNotifications = _createDemoNotifications();
      notifications.value = demoNotifications;
      _updateUnreadCount();
    } catch (e) {
      _logger.e('Failed to load notifications: $e');
      Get.snackbar('Error', 'Failed to load notifications');
    } finally {
      isLoading.value = false;
    }
  }

  // Create demo notifications
  List<NotificationModel> _createDemoNotifications() {
    final now = DateTime.now();
    return [
      NotificationModel(
        id: 'notif_1',
        userId: _authController.currentUser?.id ?? '',
        title: 'Ticket Purchased Successfully',
        message:
            'Your ticket for Summer Music Festival has been confirmed. Check your email for details.',
        type: 'ticket',
        createdAt: now.subtract(const Duration(hours: 2)),
        actionUrl: '/my-tickets',
      ),
      NotificationModel(
        id: 'notif_2',
        userId: _authController.currentUser?.id ?? '',
        title: 'Payment Confirmed',
        message: 'Your payment of \$85.00 has been processed successfully.',
        type: 'payment',
        createdAt: now.subtract(const Duration(hours: 4)),
        isRead: true,
      ),
      NotificationModel(
        id: 'notif_3',
        userId: _authController.currentUser?.id ?? '',
        title: 'Event Reminder',
        message: 'Don\'t forget! Tech Conference 2025 is tomorrow at 9:00 AM.',
        type: 'event',
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      NotificationModel(
        id: 'notif_4',
        userId: _authController.currentUser?.id ?? '',
        title: 'New Event Available',
        message:
            'Art Gallery Opening is now available for booking. Limited seats!',
        type: 'info',
        createdAt: now.subtract(const Duration(days: 2)),
        isRead: true,
        actionUrl: '/tickets',
      ),
      NotificationModel(
        id: 'notif_5',
        userId: _authController.currentUser?.id ?? '',
        title: 'Welcome to Thrillathon!',
        message:
            'Thank you for joining Thrillathon. Explore amazing events and book your tickets.',
        type: 'success',
        createdAt: now.subtract(const Duration(days: 7)),
        isRead: true,
      ),
    ];
  }

  // Mark notification as read
  Future<void> markAsRead(String notificationId) async {
    try {
      final index = notifications.indexWhere((n) => n.id == notificationId);
      if (index != -1 && !notifications[index].isRead) {
        final updatedNotification = NotificationModel.fromJson({
          ...notifications[index].toJson(),
          'isRead': true,
        });
        notifications[index] = updatedNotification;
        _updateUnreadCount();
      }
    } catch (e) {
      _logger.e('Failed to mark notification as read: $e');
    }
  }

  // Mark all notifications as read
  Future<void> markAllAsRead() async {
    try {
      for (int i = 0; i < notifications.length; i++) {
        if (!notifications[i].isRead) {
          final updatedNotification = NotificationModel.fromJson({
            ...notifications[i].toJson(),
            'isRead': true,
          });
          notifications[i] = updatedNotification;
        }
      }
      _updateUnreadCount();
      Get.snackbar('Success', 'All notifications marked as read');
    } catch (e) {
      _logger.e('Failed to mark all notifications as read: $e');
    }
  }

  // Delete notification
  Future<void> deleteNotification(String notificationId) async {
    try {
      notifications.removeWhere((n) => n.id == notificationId);
      _updateUnreadCount();
      Get.snackbar('Success', 'Notification deleted');
    } catch (e) {
      _logger.e('Failed to delete notification: $e');
      Get.snackbar('Error', 'Failed to delete notification');
    }
  }

  // Clear all notifications
  Future<void> clearAllNotifications() async {
    try {
      notifications.clear();
      unreadCount.value = 0;
      Get.snackbar('Success', 'All notifications cleared');
    } catch (e) {
      _logger.e('Failed to clear notifications: $e');
      Get.snackbar('Error', 'Failed to clear notifications');
    }
  }

  // Send notification (for admin/system use)
  Future<void> sendNotification({
    required String userId,
    required String title,
    required String message,
    required String type,
    String? actionUrl,
    Map<String, dynamic>? data,
  }) async {
    try {
      final notification = NotificationModel(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
        userId: userId,
        title: title,
        message: message,
        type: type,
        createdAt: DateTime.now(),
        actionUrl: actionUrl,
        data: data,
      );

      notifications.insert(0, notification);
      _updateUnreadCount();

      _logger.i('Notification sent: $title');
    } catch (e) {
      _logger.e('Failed to send notification: $e');
    }
  }

  // Update unread count
  void _updateUnreadCount() {
    unreadCount.value = notifications.where((n) => !n.isRead).length;
  }

  // Get notifications by type
  List<NotificationModel> getNotificationsByType(String type) {
    return notifications.where((n) => n.type == type).toList();
  }

  // Get unread notifications
  List<NotificationModel> get unreadNotifications {
    return notifications.where((n) => !n.isRead).toList();
  }

  // Handle notification tap
  void handleNotificationTap(NotificationModel notification) {
    markAsRead(notification.id);

    if (notification.actionUrl != null) {
      Get.toNamed(notification.actionUrl!);
    }
  }

  // Get notification icon
  String getNotificationIcon(String type) {
    switch (type) {
      case 'ticket':
        return '🎫';
      case 'payment':
        return '💳';
      case 'event':
        return '📅';
      case 'success':
        return '✅';
      case 'warning':
        return '⚠️';
      case 'error':
        return '❌';
      default:
        return 'ℹ️';
    }
  }

  // Create notification for ticket purchase
  void notifyTicketPurchased(String ticketName, double amount) {
    sendNotification(
      userId: _authController.currentUser?.id ?? '',
      title: 'Ticket Purchased Successfully',
      message:
          'Your ticket for $ticketName has been confirmed. Amount: \$${amount.toStringAsFixed(2)}',
      type: 'ticket',
      actionUrl: '/my-tickets',
    );
  }

  // Create notification for payment
  void notifyPaymentProcessed(double amount, String status) {
    sendNotification(
      userId: _authController.currentUser?.id ?? '',
      title: 'Payment ${status.toUpperCase()}',
      message:
          'Your payment of \$${amount.toStringAsFixed(2)} has been $status.',
      type: status == 'completed' ? 'success' : 'payment',
    );
  }

  // Create notification for event reminder
  void notifyEventReminder(String eventName, DateTime eventDate) {
    final daysUntil = eventDate.difference(DateTime.now()).inDays;
    String message;

    if (daysUntil == 0) {
      message = '$eventName is today!';
    } else if (daysUntil == 1) {
      message = '$eventName is tomorrow!';
    } else {
      message = '$eventName is in $daysUntil days.';
    }

    sendNotification(
      userId: _authController.currentUser?.id ?? '',
      title: 'Event Reminder',
      message: message,
      type: 'event',
      actionUrl: '/my-tickets',
    );
  }
}
