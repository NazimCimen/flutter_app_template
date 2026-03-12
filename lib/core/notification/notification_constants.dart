import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_template/core/notification/local_notification_model.dart';

/// Notification constants for the app
@immutable
final class NotificationConstants {
  const NotificationConstants._();

  static NotificationModel scheduledDailyReminder = NotificationModel(
    type: NotificationChannelType.articleReminder,
    id: 1,
    title: StringConstants.dailyLocalNotiTitle,
    body: StringConstants.dailyLocalNotiBody,
    hour: 10,
    minute: 00,
  );
}
