import 'package:flutter/material.dart';
import 'package:flutter_template/core/di/di_container.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_template/app/config/routes/app_routes.dart';
import 'package:flutter_template/core/cache/cache_manager/base_cache_manager.dart';
import 'package:flutter_template/core/cache/cache_manager/standart_cache_manager.dart';
import 'package:flutter_template/core/cache/cache_enum.dart';
import 'package:flutter_template/core/notification/local_notification_service.dart';
import 'package:flutter_template/core/notification/notification_constants.dart';
import 'package:flutter_template/feature/splash/splash_view.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

mixin SplashMixin on State<SplashView> {
  late final BaseCacheManager<bool> cacheManager;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await getIt<LocalNotificationService>().showDailyNotification(
        notificationModel: NotificationConstants.scheduledDailyReminder,
      );

      cacheManager = StandartCacheManager<bool>(boxName: CacheHiveBoxEnum.appSettings.name);
      await _checkAuthAndNavigate();
    });
  }

  Future<void> _checkAuthAndNavigate() async {
    await Future<void>.delayed(const Duration(milliseconds: 3000));

    final session = Supabase.instance.client.auth.currentSession;
    final onboardShown = await _getOnboardVisibility();

    if (!onboardShown && mounted) {
      context.go(AppRoutes.onboard);
    } else if (session != null && mounted) {
      if (mounted) context.go(AppRoutes.mainLayout);
    } else {
      if (mounted) context.go(AppRoutes.login);
    }
  }

  /// Retrieves onboard visibility state from cache to determine if onboard has been shown.
  /// Returns false if no cached value exists (first app launch).
  Future<bool> _getOnboardVisibility() async {
    final onboardShown = await cacheManager.getData(keyName: CacheKeyEnum.onboardVisibility.name);
    return onboardShown ?? false;
  }
}
