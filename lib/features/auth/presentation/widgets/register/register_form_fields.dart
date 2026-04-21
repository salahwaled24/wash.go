import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/constant_manager.dart';
import '../../../../../core/widget/app_text_form_field.dart';
import '../../../../../l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LabelAndInput extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final String? prefix;

  const LabelAndInput({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType,
    this.prefix,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            fontFamily: AppConstants.textFamily,
            color: AppColors.scanderyColor,
          ),
        ),
        SizedBox(height: 4.h),
        AppTextFormField(
          keyboardType: keyboardType,
          prefix: prefix != null && prefix!.isNotEmpty
              ? Text(
                  prefix!,
                  style: theme().textTheme.bodyMedium!.copyWith(
                    color: AppColors.blackColor,
                    fontWeight: FontWeight.w700,
                  ),
                )
              : null,
          controller: controller,
          validator: validator,
        ),
      ],
    );
  }
}

class RegisterPasswordInput extends StatelessWidget {
  final TextEditingController controller;

  const RegisterPasswordInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    var tr = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          tr.password,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            fontFamily: AppConstants.textFamily,
            color: AppColors.scanderyColor,
          ),
        ),
        SizedBox(height: 4.h),
        AppTextFormField(
          isPassword: true,
          controller: controller,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return tr.pleaseEnterYourPassword;
            }
            if (value.length < 6) {
              return tr.passwordMustBeAtLeast8Characters;
            }
            return null;
          },
        ),
      ],
    );
  }
}
