import 'package:flutter/material.dart';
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
      padding: const EdgeInsets.only(
        top: AppSpacing.s24,
        left: AppSpacing.s24,
        right: AppSpacing.s24,
        bottom: AppSpacing.s32,
      ),
      decoration: const BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.r32),
          topRight: Radius.circular(AppRadius.r32),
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
                color: AppColors.scanderyColor,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s24),

          // Reusable date/time picker
          DateTimePickerWidget(
            onDateTimeChanged: (dateTime) {
              _selectedDateTime = dateTime;
            },
          ),

          const SizedBox(height: AppSpacing.s32),

          // Continue Button
          ElevatedButton(
            onPressed: () => widget.onContinue(_selectedDateTime),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.scanderyColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r20),
              ),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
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
