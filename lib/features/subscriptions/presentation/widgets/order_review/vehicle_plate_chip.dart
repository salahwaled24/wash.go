import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_radius.dart';
import '../../../../../core/utils/app_spacing.dart';
import '../../../../../core/utils/app_text_style.dart';

class VehiclePlateChip extends StatelessWidget {
  final String plate;
  final Color color;
  final VoidCallback? onTap;

  const VehiclePlateChip({
    super.key,
    required this.plate,
    this.color = AppColors.primaryColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.s16.w, // 👈
          vertical: 4.h, // 👈 بدل 4
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppRadius.r16.r), // 👈
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryColor.withOpacity(0.3),
              blurRadius: 4.r, // 👈
              offset: Offset(0, 2.h), // 👈
            ),
          ],
        ),
        child: Text(
          plate,
          style: AppTextStyles.inter400_14.copyWith(
            // optional:
            // fontSize: 14.sp,
            color: AppColors.scanderyColor,
          ),
        ),
      ),
    );
  }
}
