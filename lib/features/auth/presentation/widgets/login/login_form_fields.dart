import 'package:flutter/material.dart';
import '../../../../../core/function/formate_phone_number.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/constant_manager.dart';
import '../../../../../core/widget/app_text_form_field.dart';
import '../../../../../l10n/app_localizations.dart';


class PhoneInputField extends StatelessWidget {
  final TextEditingController controller;

  const PhoneInputField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          AppLocalizations.of(context)!.phoneNumber,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontFamily: AppConstants.textFamily,
            color: AppColors.scanderyColor,
          ),
        ),
        const SizedBox(height: 4),
        AppTextFormField(
          keyboardType: TextInputType.phone,
          prefix: Text(
            "968",
            style: theme().textTheme.bodyMedium!.copyWith(
              color: AppColors.blackColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          controller: controller,
          validator: (value) => PhoneUtils.validatePhone(value, context),
        ),
      ],
    );
  }
}

class PasswordInputField extends StatelessWidget {
  final TextEditingController controller;

  const PasswordInputField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    var tr = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          tr.password,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontFamily: AppConstants.textFamily,
            color: AppColors.scanderyColor,
          ),
        ),
        const SizedBox(height: 4),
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
