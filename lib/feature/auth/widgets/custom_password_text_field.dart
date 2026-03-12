import 'package:flutter_template/app/common/decorations/input_decorations/custom_input_decoration.dart';
import 'package:flutter_template/core/utils/app_validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_template/app/config/localization/string_constants.dart';

class CustomPasswordTextField extends StatelessWidget {
  final TextEditingController controller;
  final bool obsecureText;
  final VoidCallback? changeObsecureText;
  final String? hintText;
  const CustomPasswordTextField({
    required this.controller,
    required this.obsecureText,
    this.changeObsecureText,
    this.hintText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) => AppValidators.passwordValidator(value),
      obscureText: obsecureText,
      textInputAction: TextInputAction.done,
      decoration: CustomInputDecoration.authInputDecoration(
        context: context,
        labelText: hintText ?? StringConstants.passwordLabel,
        prefixIcon: Icons.lock_outline_rounded,
        suffixIcon: changeObsecureText != null
            ? IconButton(
                icon: Icon(
                  obsecureText ? Icons.visibility_off : Icons.visibility,
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
                ),
                onPressed: changeObsecureText,
              )
            : null,
      ),
    );
  }
}
