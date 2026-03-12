import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/app/common/widgets/custom_button.dart';
import 'package:flutter_template/app/common/componets/custom_snack_bars.dart';
import 'package:flutter_template/app/config/routes/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/utils/app_validators.dart';
import 'package:flutter_template/core/utils/size/constant_size.dart';
import 'package:flutter_template/feature/auth/bloc/auth_cubit.dart';
import 'package:flutter_template/feature/auth/mixin/login_mixin.dart';
import 'package:flutter_template/feature/auth/widgets/auth_loading_widget.dart';
import 'package:flutter_template/feature/auth/widgets/sign_with_google.dart';
import 'package:flutter_template/feature/auth/widgets/footer.dart';
import 'package:flutter_template/feature/auth/widgets/header.dart';
import 'package:flutter_template/feature/auth/widgets/custom_password_text_field.dart';
import 'package:flutter_template/feature/auth/widgets/custom_text_form_field.dart';
import 'package:flutter_template/feature/auth/widgets/forgot_password_sheet.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> with LoginMixin {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthStates>(
      listener: (context, state) {
        if (state is AuthFailure) {
          // Only show "Send Verification Email" action for email verification errors
          if (state.errorCode == 'email_not_confirmed') {
            CustomSnackBars.showError(
              context: context,
              message: state.message,
              action: () {
                context.read<AuthCubit>().sendVerificationEmail(email: emailController.text);
              },
              actionLabel: StringConstants.sendVerificationEmail,
            );
          } else {
            // For all other errors, show only the error message
            CustomSnackBars.showError(context: context, message: state.message);
          }
        }
        if (state is AuthSuccess) {
          CustomSnackBars.showSuccess(context, StringConstants.loginSuccess);
          context.go(AppRoutes.mainLayout);
        }
        if (state is AuthSocialSuccess) {
          CustomSnackBars.showSuccess(context, StringConstants.loginSuccess);
          context.go(AppRoutes.mainLayout);
        }
        if (state is AuthPasswordResetSent) {
          CustomSnackBars.showSuccess(context, StringConstants.resetPasswordSuccess);
        }
      },
      builder: (context, state) {
        return AbsorbPointer(
          absorbing: state is AuthLoading || state is AuthSocialLoading,
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            body: SafeArea(
              child: state is AuthSocialLoading
                  ? const AuthLoadingWidget()
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          padding: EdgeInsets.only(
                            left: context.cXLargeValue,
                            right: context.cXLargeValue,
                            top: context.cMediumValue,
                            bottom: MediaQuery.of(context).viewInsets.bottom + context.cMediumValue,
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(minHeight: constraints.maxHeight),
                            child: Form(
                              key: formKey,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Login title
                                  Header(
                                    title: StringConstants.loginTitle,
                                    subtitle: StringConstants.loginSubtitle,
                                  ),
                                  SizedBox(height: context.cXLargeValue * 1.5), // Email input field
                                  CustomTextFormField(
                                    controller: emailController,
                                    validator: (value) => AppValidators.emailValidator(value),
                                    hintText: StringConstants.emailLabel,
                                    prefixIcon: Icons.email_outlined,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                  ),

                                  SizedBox(height: context.cMediumValue),

                                  // Password input field
                                  ValueListenableBuilder<bool>(
                                    valueListenable: obscureListenable,
                                    builder: (context, isObscure, _) {
                                      return CustomPasswordTextField(
                                        controller: passwordController,
                                        hintText: StringConstants.passwordLabel,
                                        obsecureText: isObscure,
                                        changeObsecureText: changeObsecureText,
                                      );
                                    },
                                  ),

                                  // Forgot Password Button
                                  TextButton(
                                    onPressed: () {
                                      showModalBottomSheet<void>(
                                        context: context,
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        builder: (context) => const ForgotPasswordSheet(),
                                      );
                                    },
                                    child: Text(
                                      StringConstants.forgotPassword,
                                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                        color: Theme.of(context).colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  // Login button
                                  CustomButton(
                                    onPressed: () => login(context),
                                    text: StringConstants.loginButton,
                                    isLoading: state is AuthLoading,
                                  ),

                                  SizedBox(height: context.cMediumValue),

                                  // Social media login buttons
                                  SignWithGoogle(isRequestAvaliable: state is AuthLoading),

                                  SizedBox(height: context.cXLargeValue * 1.5),

                                  // Sign up link
                                  Footer(
                                    text: StringConstants.noAccount,
                                    linkText: StringConstants.signUp,
                                    onTap: () {
                                      context.go(AppRoutes.signup);
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        );
      },
    );
  }
}
