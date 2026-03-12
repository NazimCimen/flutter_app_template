import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_template/app/common/componets/custom_snack_bars.dart';
import 'package:flutter_template/app/common/widgets/custom_button.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/app/config/routes/app_routes.dart';
import 'package:flutter_template/core/utils/size/constant_size.dart';
import 'package:flutter_template/feature/auth/bloc/auth_cubit.dart';
import 'package:flutter_template/feature/auth/widgets/auth_loading_widget.dart';
import 'package:flutter_template/feature/auth/widgets/custom_password_text_field.dart';
import 'package:flutter_template/feature/auth/widgets/header.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final TextEditingController _passwordController = TextEditingController();
  final ValueNotifier<bool> _obscureText = ValueNotifier<bool>(true);
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _passwordController.dispose();
    _obscureText.dispose();
    super.dispose();
  }

  void _changeObscureText() {
    _obscureText.value = !_obscureText.value;
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      await context.read<AuthCubit>().updatePassword(_passwordController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthStates>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          CustomSnackBars.showSuccess(context, StringConstants.passwordChangedSuccess);
          // Navigate to Home or Login depending on flow.
          // Since they are logged in, go to Home.
          context.go(AppRoutes.mainLayout);
        } else if (state is AuthFailure) {
          CustomSnackBars.showError(context: context, message: state.message);
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: state is AuthLoading
              ? const AuthLoadingWidget()
              : SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(context.cMediumValue),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Header(
                            title: StringConstants.passwordLabel, 
                            subtitle: StringConstants.forgotPasswordSubtitle,
                          ),
                          SizedBox(height: context.cXLargeValue),
                          ValueListenableBuilder<bool>(
                            valueListenable: _obscureText,
                            builder: (context, isObscure, _) {
                              return CustomPasswordTextField(
                                controller: _passwordController,
                                hintText: StringConstants.passwordLabel,
                                obsecureText: isObscure,
                                changeObsecureText: _changeObscureText,
                              );
                            },
                          ),
                          SizedBox(height: context.cMediumValue),
                          CustomButton(
                            text: StringConstants.confirm,
                            onPressed: _submit,
                            isLoading: state is AuthLoading,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        );
      },
    );
  }
}
