import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/constant_manager.dart';
import '../../../../../l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterTermsCheckbox extends StatelessWidget {
  final bool agreeToTerms;
  final ValueChanged<bool?> onChanged;
  final String? errorText;

  const RegisterTermsCheckbox({
    super.key,
    required this.agreeToTerms,
    required this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    var tr = AppLocalizations.of(context)!;
    final hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              tr.agreeToTerms,
              style: TextStyle(
                fontSize: 13.sp,
                color: hasError ? Colors.red : AppColors.greyColor,
                fontFamily: AppConstants.textFamily,
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 24.w,
              height: 24.h,
              child: Checkbox(
                value: agreeToTerms,
                onChanged: onChanged,
                activeColor: AppColors.primaryColor,
                side: BorderSide(
                  color: hasError ? Colors.red : AppColors.primaryColor,
                  width: 1.5.w,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),
          ],
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 6, right: 38),
            child: Text(
              errorText!,
              style: TextStyle(color: Colors.red, fontSize: 12.sp),
            ),
          ),
      ],
    );
  }
}
