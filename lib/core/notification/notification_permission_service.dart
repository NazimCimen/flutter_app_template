import 'package:flutter_template/core/notification/local_notification_service.dart';
import 'package:flutter_template/core/notification/notification_constants.dart';

/// Service for managing notification permissions and scheduling
abstract class NotificationPermissionService {
  /// Requests notification permission and schedules notifications if granted
  Future<NotificationPermissionResult> requestAndScheduleNotifications();

  /// Cancels all scheduled notifications
  Future<void> disableNotifications();
}

/// Implementation of notification permission service
class NotificationPermissionServiceImpl implements NotificationPermissionService {
  final LocalNotificationService _notificationService;

  NotificationPermissionServiceImpl({required LocalNotificationService notificationService})
    : _notificationService = notificationService;

  @override
  Future<NotificationPermissionResult> requestAndScheduleNotifications() async {
    try {
      // Request permission
      final granted = await _notificationService.requestPermissions();

      if (!granted) {
        return NotificationPermissionResult.denied;
      }

      // Schedule notifications
      await _notificationService.showDailyNotification(notificationModel: NotificationConstants.scheduledDailyReminder);

      return NotificationPermissionResult.granted;
    } catch (e) {
      return NotificationPermissionResult.error;
    }
  }

  @override
  Future<void> disableNotifications() async {
    await _notificationService.cancelAllNotifications();
  }
}

/// Result of notification permission request
enum NotificationPermissionResult {
  /// Permission granted and notifications scheduled
  granted,

  /// Permission denied by user
  denied,

  /// Error occurred during permission request or scheduling
  error,
}
