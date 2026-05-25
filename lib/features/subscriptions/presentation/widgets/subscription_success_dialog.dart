import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';

class SubscriptionSuccessDialog extends StatelessWidget {
  const SubscriptionSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.r20.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.s24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/icons/checkMarkIcon.png',
              width: 80.w,
              height: 80.h,
            ),
            SizedBox(height: 24.h),
            Text(
              'تم ارسال الطلب بنجاح',
              style: AppTextStyles.inter500_18.copyWith(
                color: AppColors.scanderyColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
