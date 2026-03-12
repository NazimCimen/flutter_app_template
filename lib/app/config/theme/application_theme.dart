import 'package:flutter_template/app/config/theme/app_colors.dart';
import 'package:flutter_template/core/utils/enum/font_family_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_template/app/config/theme/custom_color_sheme.dart';
import 'package:flutter/services.dart';

/// Application theme for the app
abstract class ApplicationTheme {
  ThemeData get themeData;
  ColorScheme get colorScheme;
}

/// Custom light theme for project design
final class CustomLightTheme implements ApplicationTheme {
  @override
  ColorScheme get colorScheme => CustomColorScheme.lightScheme;
  @override
  ThemeData get themeData => ThemeData(
    colorScheme: CustomColorScheme.lightScheme,
    useMaterial3: true,
    fontFamily: FontFamilyEnum.Manrope.name,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    sliderTheme: SliderThemeData(
      activeTrackColor: colorScheme.primary,
      inactiveTrackColor: Colors.grey.shade300,
      thumbColor: colorScheme.primary,
      overlayColor: colorScheme.primary.withValues(alpha: 0.2),
      trackHeight: 4,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
      overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundLight,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    ),
    dividerColor: colorScheme.outlineVariant,
  );
}

/// Custom Dark theme for project design
final class CustomDarkTheme implements ApplicationTheme {
  @override
  ColorScheme get colorScheme => CustomColorScheme.darkScheme;
  @override
  ThemeData get themeData => ThemeData(
    colorScheme: CustomColorScheme.darkScheme,
    useMaterial3: true,
    fontFamily: FontFamilyEnum.Manrope.name,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    sliderTheme: SliderThemeData(
      activeTrackColor: colorScheme.primary,
      inactiveTrackColor: Colors.grey.shade300,
      thumbColor: colorScheme.primary,
      overlayColor: colorScheme.primary.withValues(alpha: 0.2),
      trackHeight: 4,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
      overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
    ),
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.backgroundDark),
    dividerColor: colorScheme.outline,
  );
}
