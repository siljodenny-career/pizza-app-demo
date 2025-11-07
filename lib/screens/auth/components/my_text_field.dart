import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? Function(String?) validator;
  final bool obscureText;

  final String? hintText;
  final String? errorMsg;
  final Widget? sufixIcon;
  final Widget? prefixIcon;
  final FocusNode? focusNode;
  final VoidCallback? onTap;
  final String? Function(String?)? onChanged;

  const MyTextField({
    super.key,
    this.hintText,
    this.errorMsg,
    this.sufixIcon,
    this.prefixIcon,
    this.focusNode,
    this.onTap,
    this.onChanged,
    required this.keyboardType,
    required this.validator,
    required this.obscureText,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      keyboardType: keyboardType,
      focusNode: focusNode,
      onTap: onTap,
      onChanged: onChanged,
      validator: validator,
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        errorText: errorMsg,
        suffixIcon: sufixIcon,
        prefixIcon: prefixIcon,
        enabledBorder: OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(),
      ),
    );
  }
}
