import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';

class SubscriptionActions extends StatelessWidget {
  final String primaryBtnText;
  final VoidCallback primaryBtnAction;
  final String? secondaryBtnText;
  final VoidCallback? secondaryBtnAction;

  const SubscriptionActions({
    super.key,
    required this.primaryBtnText,
    required this.primaryBtnAction,
    this.secondaryBtnText,
    this.secondaryBtnAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ElevatedButton(
          onPressed: primaryBtnAction,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blueColor.withOpacity(0.3),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.r12.r),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s24.w,
              vertical: AppSpacing.s8.h,
            ),
          ),
          child: Text(
            primaryBtnText,
            style: AppTextStyles.inter400_16.copyWith(
              color: AppColors.scanderyColor,
            ),
          ),
        ),

        if (secondaryBtnText != null && secondaryBtnAction != null)
          InkWell(
            onTap: secondaryBtnAction,
            child: Text(
              secondaryBtnText!,
              style: AppTextStyles.inter400_16.copyWith(
                color: AppColors.scanderyColor,
              ),
            ),
          ),
      ],
    );
  }
}
