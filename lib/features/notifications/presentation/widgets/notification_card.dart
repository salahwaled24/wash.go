import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../domain/entities/notification_entity.dart';

class NotificationCard extends StatelessWidget {
  final NotificationEntity notification;

  const NotificationCard({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppSpacing.s16.h),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s16.w,
        vertical: AppSpacing.s16.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(AppRadius.r20.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.greyColor.withOpacity(0.3),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            notification.title,
            style: AppTextStyles.inter400_16.copyWith(
              color: AppColors.primaryColor,
            ),
            textAlign: TextAlign.end,
          ),

          SizedBox(height: AppSpacing.s4.h),

          Text(
            notification.description,
            style: AppTextStyles.inter400_16.copyWith(
              color: AppColors.primaryColor,
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.end,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
