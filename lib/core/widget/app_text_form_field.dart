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
    this.minLines = 1,
    this.textAlign = TextAlign.center,
    this.readOnly = false,
    this.enabled = true,
  });
  final TextAlign textAlign;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool isPassword;
  final bool readOnly;
  final bool enabled;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final Widget? prefix;
  final String? hintText;
final int minLines;
  static const _borderRadius = BorderRadius.all(Radius.circular(16));

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: _borderRadius,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: TextFormField(
          keyboardType: keyboardType,
          textAlign: textAlign,
          obscureText: obscureText || isPassword,
          controller: controller,
          validator: validator,
          focusNode: focusNode,
          readOnly: readOnly,
          enabled: enabled,
          maxLines: minLines,
          style: TextStyle(
            fontSize: 16,
            color: AppColors.blackColor
          ),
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
      ),
    );
  }
}