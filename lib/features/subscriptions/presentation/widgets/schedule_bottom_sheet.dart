import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../core/service/localization_heleper.dart';
import 'date_time_picker_widget.dart';

class ScheduleBottomSheet extends StatefulWidget {
  final Function(DateTime scheduledDateTime) onContinue;

  const ScheduleBottomSheet({super.key, required this.onContinue});

  @override
  State<ScheduleBottomSheet> createState() => _ScheduleBottomSheetState();
}

class _ScheduleBottomSheetState extends State<ScheduleBottomSheet> {
  DateTime _selectedDateTime = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: AppSpacing.s24.h,
        left: AppSpacing.s24.w,
        right: AppSpacing.s24.w,
        bottom: AppSpacing.s32.h, // 👈
      ),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.r32.r), // 👈
          topRight: Radius.circular(AppRadius.r32.r), // 👈
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Text(
              context.l10n.dayAndDate,
              style: AppTextStyles.inter500_16.copyWith(
                // optional:
                // fontSize: 16.sp,
                color: AppColors.scanderyColor,
              ),
            ),
          ),

          SizedBox(height: AppSpacing.s24.h), // 👈
          // Reusable date/time picker
          DateTimePickerWidget(
            onDateTimeChanged: (dateTime) {
              _selectedDateTime = dateTime;
            },
          ),

          SizedBox(height: AppSpacing.s32.h), // 👈
          // Continue Button
          ElevatedButton(
            onPressed: () => widget.onContinue(_selectedDateTime),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.scanderyColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r20.r), // 👈
              ),
              padding: EdgeInsets.symmetric(
                vertical: AppSpacing.s16.h, // 👈
              ),
              elevation: 0,
            ),
            child: Text(
              context.l10n.continueButton,
              style: AppTextStyles.inter500_16.copyWith(
                color: AppColors.whiteColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
