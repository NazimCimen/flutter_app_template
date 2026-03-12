import 'package:flutter/material.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/di/di_container.dart' show getIt;
import 'package:flutter_template/core/notification/notification_permission_service.dart';

class NotificationPermissionView extends StatelessWidget {
  final VoidCallback onComplete;

  const NotificationPermissionView({super.key, required this.onComplete});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Icon(Icons.notifications_active_rounded, size: 72, color: colorScheme.primary),
              const SizedBox(height: 32),
              Text(
                StringConstants.notificationPermissionTitle,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                StringConstants.notificationPermissionDesc,
                style: TextStyle(color: colorScheme.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    await getIt<NotificationPermissionService>().requestAndScheduleNotifications();
                    onComplete();
                  },
                  child: Text(StringConstants.notificationPermissionAllow),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(onPressed: onComplete, child: Text(StringConstants.notificationPermissionDeny)),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
