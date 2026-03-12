import 'package:flutter_template/app/config/theme/app_colors.dart';
import 'package:flutter_template/core/utils/size/app_border_radius_extensions.dart';
import 'package:flutter_template/core/utils/size/constant_size.dart';
import 'package:flutter_template/core/utils/size/padding_extension.dart';
import 'package:flutter/material.dart';

/// A reusable information banner component
class CustomInfoBanner extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? borderColor;
  final EdgeInsetsGeometry? margin;
  final Widget? trailing;

  const CustomInfoBanner({
    required this.text,
    required this.icon,
    this.backgroundColor,
    this.iconColor,
    this.borderColor,
    this.margin,
    this.trailing,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? EdgeInsets.symmetric(vertical: context.cSmallValue),
      padding: context.paddingAllMedium,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.primaryColor.withValues(alpha: 0.08),
        borderRadius: context.borderRadiusAllMedium,
        border: Border.all(color: borderColor ?? AppColors.primaryColor.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, size: context.cMediumValue + 2, color: iconColor ?? AppColors.primaryColor),
          SizedBox(width: context.cSmallValue),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                height: 1.4,
              ),
            ),
          ),
          if (trailing != null) ...[SizedBox(width: context.cSmallValue), trailing!],
        ],
      ),
    );
  }
}
