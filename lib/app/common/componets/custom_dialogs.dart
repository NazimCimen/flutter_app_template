import 'package:flutter_template/app/config/theme/app_colors.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter/material.dart';

/// Custom dialogs for the app
@immutable
final class CustomDialogs {
  const CustomDialogs._();

  /// Show the confirmation dialog
  static Future<bool?> showConfirmationDialog({
    required String title,
    required String message,
    required BuildContext context,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title, style: Theme.of(context).textTheme.titleLarge),
        content: Text(message, style: Theme.of(context).textTheme.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(StringConstants.cancel, style: Theme.of(context).textTheme.bodyMedium),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: Text(
              StringConstants.delete,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.red),
            ),
          ),
        ],
      ),
    );
  }
}
