import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';

/// A reusable date/time picker widget that displays a horizontal day selector
/// and a grid of time slots. Used in both the OrderReviewScreen (inline)
/// and the ScheduleBottomSheet.
class DateTimePickerWidget extends StatefulWidget {
  /// Called whenever the user selects a new date or time.
  final ValueChanged<DateTime>? onDateTimeChanged;

  /// Initial selected date (defaults to now).
  final DateTime? initialDate;

  /// Initial selected time (defaults to first available slot).
  final TimeOfDay? initialTime;

  const DateTimePickerWidget({
    super.key,
    this.onDateTimeChanged,
    this.initialDate,
    this.initialTime,
  });

  @override
  State<DateTimePickerWidget> createState() => _DateTimePickerWidgetState();
}

class _DateTimePickerWidgetState extends State<DateTimePickerWidget> {
  late DateTime selectedDate;
  late TimeOfDay selectedTime;

  final List<DateTime> dates = [];
  final List<TimeOfDay> times = [
    const TimeOfDay(hour: 10, minute: 0),
    const TimeOfDay(hour: 12, minute: 0),
    const TimeOfDay(hour: 14, minute: 0),
    const TimeOfDay(hour: 16, minute: 0),
    const TimeOfDay(hour: 18, minute: 0),
    const TimeOfDay(hour: 20, minute: 0),
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    for (int i = 0; i < 7; i++) {
      dates.add(now.add(Duration(days: i)));
    }

    selectedDate = widget.initialDate ?? dates.first;
    selectedTime = widget.initialTime ?? times.first;
  }

  void _notifyChange() {
    final dateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );
    widget.onDateTimeChanged?.call(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // --- Day Selector Row ---
        Row(
          children: [
            const Icon(Icons.arrow_back_ios,
                size: 16, color: AppColors.scanderyColor),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(dates.length, (index) {
                    final itemDate = dates[index];
                    final isSelected =
                        selectedDate.year == itemDate.year &&
                            selectedDate.month == itemDate.month &&
                            selectedDate.day == itemDate.day;
                    final dayName =
                        DateFormat('E', 'en_US').format(itemDate);
                    final dayNumber = DateFormat('dd').format(itemDate);

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedDate = itemDate;
                        });
                        _notifyChange();
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.s8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.s12,
                          vertical: AppSpacing.s8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryColor
                              : Colors.transparent,
                          borderRadius:
                              BorderRadius.circular(AppRadius.r12),
                        ),
                        child: Column(
                          children: [
                            Text(
                              dayName,
                              style: AppTextStyles.inter400_14.copyWith(
                                color: isSelected
                                    ? AppColors.whiteColor
                                    : AppColors.greyColor,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.s4),
                            Text(
                              dayNumber,
                              style: AppTextStyles.inter400_14.copyWith(
                                color: isSelected
                                    ? AppColors.whiteColor
                                    : AppColors.greyColor,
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
            const Icon(Icons.arrow_forward_ios,
                size: 16, color: AppColors.scanderyColor),
          ],
        ),
        const SizedBox(height: AppSpacing.s24),

        // --- Time Slots Grid ---
        Wrap(
          spacing: AppSpacing.s12,
          runSpacing: AppSpacing.s12,
          alignment: WrapAlignment.center,
          children: List.generate(times.length, (index) {
            final slotTime = times[index];
            final isSelected = selectedTime.hour == slotTime.hour &&
                selectedTime.minute == slotTime.minute;

            final mockTimeDate =
                DateTime(2000, 1, 1, slotTime.hour, slotTime.minute);
            final timeString =
                DateFormat('jm', 'en_US').format(mockTimeDate);

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedTime = slotTime;
                });
                _notifyChange();
              },
              child: Container(
                width: 90,
                padding:
                    const EdgeInsets.symmetric(vertical: AppSpacing.s8),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryColor
                      : Colors.transparent,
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
                    color: isSelected
                        ? AppColors.whiteColor
                        : AppColors.greyColor,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
