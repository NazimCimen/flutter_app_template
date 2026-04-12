import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/app/config/routes/app_routes.dart';
import 'package:flutter_template/feature/onboard/onboard_model.dart';
import 'package:flutter_template/feature/onboard/view/onboard_view.dart';
import 'package:flutter_template/feature/onboard/view_model/onboard_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';

mixin OnboardMixin on State<OnboardView> {
  final PageController pageController = PageController();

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

  /// Marks the onboard as shown and navigates to login view.
  /// This prevents the onboard from showing again on future app launches.
  Future<void> markOnboardAsShown(BuildContext context) async {
    await context.read<OnboardCubit>().markOnboardAsShown();
    if (context.mounted) {
      context.go(AppRoutes.login);
    }
  }

  void nextPage(BuildContext context) {
    final currentPage = context.read<OnboardCubit>().state.currentPage;
    if (currentPage < pages.length - 1) {
      pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      markOnboardAsShown(context);
    }
  }

  void previousPage(BuildContext context) {
    final currentPage = context.read<OnboardCubit>().state.currentPage;
    if (currentPage > 0) {
      pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }
}
