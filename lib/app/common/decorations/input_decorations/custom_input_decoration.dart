import 'package:flutter_template/core/utils/size/app_border_radius_extensions.dart';
import 'package:flutter_template/app/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Custom input decorations for the app
@immutable
final class CustomInputDecoration {
  const CustomInputDecoration._();
  /** return BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05),
      ),
    ); */
  /// Custom input decoration
  static InputDecoration inputDecoration({required BuildContext context, String? hintText}) => InputDecoration(
    fillColor: Theme.of(context).colorScheme.surface,
    filled: true,
    hintText: hintText,
    hintStyle: Theme.of(
      context,
    ).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.tertiary, fontWeight: FontWeight.w500),
    labelStyle: Theme.of(
      context,
    ).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.tertiary, fontWeight: FontWeight.w500),
    errorStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.error),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 2, color: Theme.of(context).colorScheme.error),
      borderRadius: context.borderRadiusAllLow,
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 2, color: Theme.of(context).colorScheme.tertiary),
      borderRadius: context.borderRadiusAllLow,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: context.borderRadiusAllLow,
      borderSide: BorderSide(width: 2, color: Theme.of(context).colorScheme.primary),
    ),
  );

  /// Custom auth input decoration
  static InputDecoration authInputDecoration({
    required BuildContext context,
    required String labelText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) => InputDecoration(
    filled: true,
    fillColor: Theme.of(context).colorScheme.surface,
    prefixIcon: Icon(prefixIcon, color: AppColors.grey),
    labelText: labelText,
    labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.grey),
    suffixIcon: suffixIcon,
    border: OutlineInputBorder(
      borderRadius: context.cBorderRadiusAllMedium,
      borderSide: BorderSide(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: context.cBorderRadiusAllMedium,
      borderSide: BorderSide(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: context.cBorderRadiusAllMedium,
      borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: context.cBorderRadiusAllMedium,
      borderSide: BorderSide(color: Theme.of(context).colorScheme.error, width: 1.5),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Theme.of(context).colorScheme.error, width: 2),
    ),
  );

  /// Custom search input decoration
  static InputDecoration searchInputDecoration({
    required BuildContext context,
    required String hintText,
    required Widget? suffixIcon,
  }) => InputDecoration(
    hintText: hintText,
    hintStyle: Theme.of(
      context,
    ).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4)),
    prefixIcon: Icon(
      Icons.search_rounded,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
      size: 20,
    ),
    suffixIcon: suffixIcon,
    border: InputBorder.none,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  );
}
