import 'package:flutter/material.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';

import '../../../layout/data/model/wash_schedule_model.dart';

class SubscriptionScheduleRow extends StatelessWidget {
  final WashScheduleModel schedule;

  const SubscriptionScheduleRow({super.key, required this.schedule});

  @override
  Widget build(BuildContext context) {
    var tr=AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${schedule.washNumber} ${tr.wash}',
            style: AppTextStyles.inter400_14.copyWith(color: AppColors.greyColor),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s12,
              vertical: AppSpacing.s8,
            ),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              border: Border.all(color: AppColors.greyColor.withOpacity(0.1)),
              borderRadius: BorderRadius.circular(AppRadius.r16),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 14, color: AppColors.scanderyColor),
                const SizedBox(width: AppSpacing.s8),
                Text(
                  '${schedule.date}   ${schedule.time}',
                  style: AppTextStyles.inter400_12.copyWith(color: AppColors.greyColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
