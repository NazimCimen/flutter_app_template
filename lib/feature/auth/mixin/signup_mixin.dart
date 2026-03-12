import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/app/common/componets/custom_snack_bars.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';
import 'package:flutter_template/core/di/di_container.dart';
import 'package:flutter_template/data/data_source/remote/url_service.dart';
import 'package:flutter_template/feature/auth/bloc/auth_cubit.dart';
import 'package:flutter_template/feature/auth/view/signup_view.dart';

mixin SignupMixin on State<SignupView> {
  late final GlobalKey<FormState> _formKey;
  late final TextEditingController _fullNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final ValueNotifier<bool> _obscureVN;
  late final UrlService urlService;
  GlobalKey<FormState> get formKey => _formKey;
  TextEditingController get fullNameController => _fullNameController;
  TextEditingController get emailController => _emailController;
  TextEditingController get passwordController => _passwordController;
  ValueNotifier<bool> get obscureListenable => _obscureVN;
  bool get obscure => _obscureVN.value;
  bool isTermsAgreed = false;

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    _fullNameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _obscureVN = ValueNotifier<bool>(true);
    urlService = getIt<UrlService>();
    super.initState();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _obscureVN.dispose();
    super.dispose();
  }

  Future<void> signUp(BuildContext context) async {
    FocusScope.of(context).unfocus();
    if (_validateForm()) {
      await context.read<AuthCubit>().signup(
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );
    }
  }

  bool _validateForm() {
    final isFormValid = formKey.currentState?.validate() ?? false;
    if (isFormValid && isTermsAgreed) {
      return true;
    } else if (!isTermsAgreed) {
      CustomSnackBars.showError(context: context, message: StringConstants.pleaseAcceptTerms);
      return false;
    }
    return false;
  }

  void changeObsecureText() {
    _obscureVN.value = !_obscureVN.value;
  }

  /// Handles terms and conditions checkbox state changes.
  void onTermsCheckboxChanged(bool? value) {
    setState(() {
      isTermsAgreed = value ?? false;
    });
  }
}
