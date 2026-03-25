import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';

class AppTextFormField extends StatelessWidget {
  const AppTextFormField({
    super.key,
    this.keyboardType,
    this.obscureText = false,
    this.controller,
    this.validator,
    this.focusNode,
    this.isPassword = false,
    this.prefix,
    this.hintText,
  });

  final TextInputType? keyboardType;
  final bool obscureText;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final Widget? prefix;
  final String? hintText;

  static const _borderRadius = BorderRadius.all(Radius.circular(16));

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: _borderRadius,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000), // بدل withOpacity
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextFormField(
        keyboardType: keyboardType,
        textAlign: TextAlign.center,
        obscureText: obscureText || isPassword,
        controller: controller,
        validator: validator,
        focusNode: focusNode,
        maxLines: 1,
        decoration: InputDecoration(
          fillColor: AppColors.whiteColor,
          prefix: prefix,
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
          filled: true,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 20,
          ),
          border: const OutlineInputBorder(
            borderRadius: _borderRadius,
            borderSide: BorderSide.none,
          ),
          enabledBorder: const OutlineInputBorder(
            borderRadius: _borderRadius,
            borderSide: BorderSide.none,
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: _borderRadius,
            borderSide: BorderSide(
              color: AppColors.primaryColor,
              width: 1.2,
            ),
          ),
          errorBorder: const OutlineInputBorder(
            borderRadius: _borderRadius,
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.2,
            ),
          ),
          focusedErrorBorder: const OutlineInputBorder(
            borderRadius: _borderRadius,
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}