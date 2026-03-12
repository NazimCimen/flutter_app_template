import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/utils/size/constant_size.dart';
import 'package:flutter_template/feature/splash/splash_mixin.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with SplashMixin {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: context.cXLargeValue),

            Text(
                  StringConstants.appName,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                    fontSize: 36,
                    letterSpacing: 1.5,
                  ),
                )
                .animate()
                .slideY(begin: 0.3, duration: 1000.ms, curve: Curves.easeOutCubic, delay: 300.ms)
                .fadeIn(duration: 800.ms, curve: Curves.easeOutBack, delay: 300.ms),

            SizedBox(height: context.cXLargeValue * 2),

            SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                  ),
                )
                .animate()
                .fadeIn(duration: 600.ms, delay: 800.ms)
                .scale(begin: const Offset(0.8, 0.8), duration: 400.ms, delay: 800.ms, curve: Curves.easeOutBack)
                .then(delay: 1000.ms)
                .fadeOut(duration: 300.ms),
          ],
        ),
      ),
    );
  }
}
