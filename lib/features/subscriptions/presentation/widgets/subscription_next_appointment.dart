import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../core/service/localization_heleper.dart';

class SubscriptionNextAppointment extends StatelessWidget {
  final DateTime datetime;

  const SubscriptionNextAppointment({super.key, required this.datetime});

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('d-M-yyyy   h:mm a').format(datetime);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          context.l10n.nextAppointmentLabel,
          style: AppTextStyles.inter500_14.copyWith(
            color: AppColors.scanderyColor,
          ),
        ),

        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.s16.r,
            vertical: AppSpacing.s8.r,
          ),
          decoration: BoxDecoration(
            color: AppColors.blueColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(AppRadius.r24.r),
          ),
          child: Text(
            formattedDate,
            style: AppTextStyles.inter500_14.copyWith(
              color: AppColors.scanderyColor,
            ),
          ),
        ),
      ],
    );
  }
}
