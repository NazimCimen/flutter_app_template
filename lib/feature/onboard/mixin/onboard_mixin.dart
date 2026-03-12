import 'package:flutter_template/app/config/routes/app_routes.dart';
import 'package:flutter_template/core/cache/cache_enum.dart';
import 'package:flutter_template/core/cache/cache_manager/standart_cache_manager.dart';
import 'package:flutter_template/feature/onboard/onboard_model.dart';
import 'package:flutter_template/feature/onboard/view/onboard_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';

mixin OnboardMixin on State<OnboardView> {
  final PageController pageController = PageController();
  int currentPage = 0;

  final List<OnboardPage> pages = [
    OnboardPage(
      title: StringConstants.onboardPage1Title,
      subtitle: StringConstants.onboardPage1Subtitle,
      icon: Icons.rocket_launch_rounded,
    ),
    OnboardPage(
      title: StringConstants.onboardPage2Title,
      subtitle: StringConstants.onboardPage2Subtitle,
      icon: Icons.auto_awesome_rounded,
    ),
    OnboardPage(
      title: StringConstants.onboardPage3Title,
      subtitle: StringConstants.onboardPage3Subtitle,
      icon: Icons.speed_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
    super.dispose();
  }

  void Function(int)? onPageChanged() => (index) {
    setState(() {
      currentPage = index;
    });
  };

  /// Marks the onboard as shown and navigates to login view.
  /// This prevents the onboard from showing again on future app launches.
  Future<void> markOnboardAsShown() async {
    final cacheService = StandartCacheManager<bool>(boxName: CacheHiveBoxEnum.appSettings.name);
    await cacheService.saveData(data: true, keyName: CacheKeyEnum.onboardVisibility.name);
    if (mounted) {
      context.go(AppRoutes.login);
    }
  }

  void nextPage() {
    if (currentPage < pages.length - 1) {
      pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      markOnboardAsShown();
    }
  }

  void previousPage() {
    if (currentPage > 0) {
      pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }
}
