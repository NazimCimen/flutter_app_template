import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_template/app/common/widgets/custom_button.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/utils/app_validators.dart';
import 'package:flutter_template/core/utils/size/constant_size.dart';
import 'package:flutter_template/feature/auth/bloc/auth_cubit.dart';
import 'package:flutter_template/feature/auth/widgets/custom_text_form_field.dart';

class ForgotPasswordSheet extends StatefulWidget {
  const ForgotPasswordSheet({super.key});

  @override
  State<ForgotPasswordSheet> createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<ForgotPasswordSheet> {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: context.cXLargeValue,
        right: context.cXLargeValue,
        top: context.cMediumValue,
        bottom: MediaQuery.of(context).viewInsets.bottom + context.cMediumValue,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: context.cLargeValue),

            // Icon
            Icon(Icons.lock_reset_outlined, size: 48, color: Theme.of(context).colorScheme.primary),
            SizedBox(height: context.cMediumValue),

            // Title
            Text(
              StringConstants.forgotPasswordTitle,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.cSmallValue),

            // Subtitle
            Text(
              StringConstants.forgotPasswordSubtitle,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.cMediumValue),

            // Warning
            Container(
              padding: EdgeInsets.all(context.cSmallValue),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.errorContainer.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Theme.of(context).colorScheme.error.withValues(alpha: 0.2)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Theme.of(context).colorScheme.error, size: 20),
                  SizedBox(width: context.cSmallValue),
                  Expanded(
                    child: Text(
                      StringConstants.forgotPasswordWarning,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onErrorContainer),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: context.cXLargeValue),

            // Email Field
            CustomTextFormField(
              controller: _emailController,
              validator: AppValidators.emailValidator,
              hintText: StringConstants.emailLabel,
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
            ),
            SizedBox(height: context.cXLargeValue),

            // Send Button
            BlocConsumer<AuthCubit, AuthStates>(
              listener: (context, state) {
                if (state is AuthPasswordResetSent) {
                  context.pop(); // Close sheet
                }
                if (state is AuthFailure) {
                  // Error handling
                }
              },
              builder: (context, state) {
                final isLoading = state is AuthLoading;
                return CustomButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      context.read<AuthCubit>().resetPassword(_emailController.text.trim());
                    }
                  },
                  text: StringConstants.sendResetLink,
                  isLoading: isLoading,
                );
              },
            ),
            SizedBox(height: context.cMediumValue),
          ],
        ),
      ),
    );
  }
}
