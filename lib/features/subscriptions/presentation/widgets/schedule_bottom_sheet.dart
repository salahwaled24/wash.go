import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../core/service/localization_heleper.dart';

class ScheduleBottomSheet extends StatefulWidget {
  final Function(DateTime scheduledDateTime) onContinue;

  const ScheduleBottomSheet({super.key, required this.onContinue});

  @override
  State<ScheduleBottomSheet> createState() => _ScheduleBottomSheetState();
}

class _ScheduleBottomSheetState extends State<ScheduleBottomSheet> {
  late DateTime selectedDate;
  late TimeOfDay selectedTime;

  final List<DateTime> dates = [];
  final List<TimeOfDay> times = [];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    for (int i = 0; i < 7; i++) {
      dates.add(now.add(Duration(days: i)));
    }
    
    // Generate some mock time slots
    times.addAll([
      const TimeOfDay(hour: 10, minute: 0),
      const TimeOfDay(hour: 12, minute: 0),
      const TimeOfDay(hour: 14, minute: 0),
      const TimeOfDay(hour: 16, minute: 0),
      const TimeOfDay(hour: 18, minute: 0),
      const TimeOfDay(hour: 20, minute: 0),
    ]);

    // Set defaults
    selectedDate = dates.first;
    selectedTime = times.first;
  }

  void _onContinuePressed() {
    DateTime scheduledDateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );
    widget.onContinue(scheduledDateTime);
  }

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
          // Title
          Center(
            child: Text(
              context.l10n.dayAndDate,
              style: AppTextStyles.inter500_16.copyWith(
                color: AppColors.scanderyColor,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s24),
          
          // Dates Row
          Row(
            children: [
              const Icon(Icons.arrow_back_ios, size: 16, color: AppColors.scanderyColor),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(dates.length, (index) {
                      final itemDate = dates[index];
                      final isSelected = selectedDate.year == itemDate.year &&
                                         selectedDate.month == itemDate.month &&
                                         selectedDate.day == itemDate.day;
                      
                      // Using 'E' pattern for abbreviated day name (e.g. Wed) and 'dd' for date
                      final dayName = DateFormat('E', 'en_US').format(itemDate);
                      final dayNumber = DateFormat('dd').format(itemDate);

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedDate = itemDate;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.s8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.s12,
                            vertical: AppSpacing.s8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primaryColor : Colors.transparent,
                            borderRadius: BorderRadius.circular(AppRadius.r12),
                          ),
                          child: Column(
                            children: [
                              Text(
                                dayName,
                                style: AppTextStyles.inter400_14.copyWith(
                                  color: isSelected ? AppColors.whiteColor : AppColors.greyColor,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.s4),
                              Text(
                                dayNumber,
                                style: AppTextStyles.inter400_14.copyWith(
                                  color: isSelected ? AppColors.whiteColor : AppColors.greyColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.scanderyColor),
            ],
          ),
          const SizedBox(height: AppSpacing.s24),

          // Times Grid
          Wrap(
            spacing: AppSpacing.s12,
            runSpacing: AppSpacing.s12,
            alignment: WrapAlignment.center,
            children: List.generate(times.length, (index) {
              final slotTime = times[index];
              final isSelected = selectedTime.hour == slotTime.hour && selectedTime.minute == slotTime.minute;
              
              // Formatting time: creating a mock Date object to format using intl to achieve e.g., '12:00 PM'
              final mockTimeDate = DateTime(2000, 1, 1, slotTime.hour, slotTime.minute);
              final timeString = DateFormat('jm', 'en_US').format(mockTimeDate); // jm = 'h:mm a'
              
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTime = slotTime;
                  });
                },
                child: Container(
                  width: 90,
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.s8),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primaryColor : Colors.transparent,
                    border: Border.all(
                      color: isSelected 
                        ? AppColors.primaryColor 
                        : AppColors.greyColor.withOpacity(0.3),
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.r24),
                  ),
                  child: Text(
                    timeString,
                    style: AppTextStyles.inter400_14.copyWith(
                      // Wait, previously time chips had dark gray. Let's use greyColor.
                      color: isSelected ? AppColors.whiteColor : AppColors.greyColor,
                    ),
                  ),
                ),
              );
            }),
          ),
          
          const SizedBox(height: AppSpacing.s32),

          // Continue Button
          ElevatedButton(
            onPressed: _onContinuePressed,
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
