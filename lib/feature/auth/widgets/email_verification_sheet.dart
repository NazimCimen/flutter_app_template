import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_template/app/common/widgets/custom_button.dart';
import 'package:flutter_template/app/common/componets/custom_snack_bars.dart';
import 'package:flutter_template/app/config/routes/app_routes.dart';
import 'package:flutter_template/data/repository/auth_repository.dart';
import 'package:flutter_template/core/utils/size/constant_size.dart';
import 'package:flutter_template/core/di/di_container.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';

class EmailVerificationSheet extends StatefulWidget {
  const EmailVerificationSheet({required this.email, required this.password, super.key});

  final String email;
  final String password;

  @override
  State<EmailVerificationSheet> createState() => _EmailVerificationSheetState();
}

class _EmailVerificationSheetState extends State<EmailVerificationSheet> {
  Timer? _resendTimer;
  Timer? _verificationCheckTimer;
  int _remainingSeconds = 90;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
    _startVerificationCheckTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _verificationCheckTimer?.cancel();
    super.dispose();
  }

  void _startVerificationCheckTimer() {
    _verificationCheckTimer?.cancel();
    // Poll every 5 seconds as requested
    _verificationCheckTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _checkEmailVerification();
    });
  }

  Future<void> _checkEmailVerification() async {
    // Attempt to login to check verification status
    final result = await getIt<AuthRepository>().login(email: widget.email, password: widget.password);

    result.fold(
      (failure) {
        // Login failed, likely still unverified or other issue.
        // We continue polling.
      },
      (_) {
        // Login success! Email is verified.
        if (mounted) {
          _verificationCheckTimer?.cancel();
          CustomSnackBars.showSuccess(context, StringConstants.emailVerificationSuccess);
          // Close the sheet and navigate to main layout
          Navigator.of(context).pop(); // Close sheet
          context.go(AppRoutes.mainLayout);
        }
      },
    );
  }

  void _startResendTimer() {
    setState(() {
      _remainingSeconds = 90;
    });

    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  Future<void> _resendEmail() async {
    setState(() {
      _isLoading = true;
    });

    final result = await getIt<AuthRepository>().sendVerificationEmail(email: widget.email);

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      result.fold((failure) => CustomSnackBars.showError(context: context, message: failure.errorMessage), (_) {
        CustomSnackBars.showSuccess(context, StringConstants.emailVerificationResendSuccess);
        _startResendTimer();
      });
    }
  }

  String get _buttonText {
    if (_remainingSeconds > 0) {
      final minutes = _remainingSeconds ~/ 60;
      final seconds = _remainingSeconds % 60;
      final timeStr = '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
      return StringConstants.emailVerificationResendTimer(timeStr);
    }
    return StringConstants.emailVerificationResendBtn;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: context.cXLargeValue, vertical: context.cMediumValue),
      width: double.infinity,
      decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor),
      child: Column(
        children: [
          const Spacer(flex: 2),

          // Icon
          Icon(Icons.mark_email_unread_outlined, size: 64, color: Theme.of(context).colorScheme.primary),
          SizedBox(height: context.cXLargeValue),

          // Title
          Text(
            StringConstants.emailVerificationCheckTitle,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, letterSpacing: -0.5),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.cMediumValue),

          // Description
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                height: 1.5,
              ),
              children: [
                TextSpan(text: StringConstants.emailVerificationSentTo1),
                TextSpan(
                  text: widget.email,
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w600),
                ),
                TextSpan(text: StringConstants.emailVerificationSentTo2),
              ],
            ),
          ),
          SizedBox(height: context.cMediumValue),
          Container(
            padding: EdgeInsets.symmetric(horizontal: context.cMediumValue, vertical: context.cSmallValue),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.1)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.security, size: 14, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  '${StringConstants.emailVerificationFrom}: ',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
                Flexible(
                  child: Text(
                    'Offerly <team@offerly.nazimcimen.com>',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          const Spacer(flex: 3),
          // Spam Notice
          Text(
            StringConstants.emailVerificationSpamCheck,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.8),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.cMediumValue),

          // Action Button
          CustomButton(
            onPressed: (_remainingSeconds > 0 || _isLoading) ? null : _resendEmail,
            text: _buttonText,
            isLoading: _isLoading,
          ),

          const Spacer(),
        ],
      ),
    );
  }
}
