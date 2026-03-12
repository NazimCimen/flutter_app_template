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
import 'package:flutter_template/feature/auth/mixin/signup_mixin.dart';
import 'package:flutter_template/feature/auth/widgets/auth_loading_widget.dart';
import 'package:flutter_template/feature/auth/widgets/sign_with_google.dart';
import 'package:flutter_template/feature/auth/widgets/footer.dart';
import 'package:flutter_template/feature/auth/widgets/header.dart';
import 'package:flutter_template/feature/auth/widgets/custom_password_text_field.dart';
import 'package:flutter_template/feature/auth/widgets/custom_text_form_field.dart';
import 'package:flutter_template/feature/auth/widgets/email_verification_sheet.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> with SignupMixin {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthStates>(
      listener: (context, state) {
        if (state is AuthFailure) {
          CustomSnackBars.showError(context: context, message: state.message);
        }
        if (state is AuthSocialSuccess) {
          CustomSnackBars.showSuccess(context, StringConstants.successfullySignedIn);
          context.go(AppRoutes.mainLayout);
        }
        if (state is AuthSuccess) {
          CustomSnackBars.showSuccess(context, StringConstants.signupSuccess);
          showModalBottomSheet<void>(
            context: context,
            enableDrag: false,
            isScrollControlled: true,
            useSafeArea: false,
            builder: (context) =>
                EmailVerificationSheet(email: emailController.text, password: passwordController.text),
          );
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
                                  // Signup title
                                  Header(
                                    title: StringConstants.signUpTitle,
                                    subtitle: StringConstants.signUpSubtitle,
                                  ),
                                  SizedBox(height: context.cXLargeValue),

                                  // Full Name input field
                                  CustomTextFormField(
                                    controller: fullNameController,
                                    validator: (value) => AppValidators.nameValidator(value),
                                    hintText: StringConstants.nameLabel,
                                    prefixIcon: Icons.person_outline,
                                    keyboardType: TextInputType.name,
                                    textInputAction: TextInputAction.next,
                                  ),

                                  SizedBox(height: context.cMediumValue),

                                  // Email input field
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

                                  SizedBox(height: context.cMediumValue),

                                  // Terms and Conditions Checkbox
                                  Row(
                                    children: [
                                      Checkbox(
                                        value: isTermsAgreed,
                                        onChanged: (value) {
                                          onTermsCheckboxChanged(value);
                                        },
                                      ),
                                      InkWell(
                                        onTap: () async {
                                          await urlService.launchTermsConditions();
                                        },
                                        child: Text(
                                          StringConstants.termsAgreement,
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: Theme.of(context).colorScheme.primary,
                                            decoration: TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          StringConstants.termsAcceptance,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodySmall?.copyWith(overflow: TextOverflow.ellipsis),
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: context.cMediumValue),

                                  // Signup button
                                  CustomButton(
                                    onPressed: () => signUp(context),
                                    text: StringConstants.signUpButton,
                                    isLoading: state is AuthLoading,
                                  ),

                                  SizedBox(height: context.cMediumValue),

                                  // Social media login buttons
                                  const SignWithGoogle(),

                                  SizedBox(height: context.cXLargeValue),

                                  // Sign up link
                                  Footer(
                                    text: StringConstants.alreadyHaveAccount,
                                    linkText: StringConstants.loginButton,
                                    onTap: () {
                                      context.go(AppRoutes.login);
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
