import 'package:flutter_template/app/common/decorations/input_decorations/custom_input_decoration.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String hintText;
  final IconData prefixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  const CustomTextFormField({
    required this.controller,
    required this.validator,
    required this.hintText,
    required this.prefixIcon,
    required this.keyboardType,
    required this.textInputAction,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      decoration: CustomInputDecoration.authInputDecoration(
        context: context,
        labelText: hintText,
        prefixIcon: prefixIcon,
      ),
    );
  }
}
