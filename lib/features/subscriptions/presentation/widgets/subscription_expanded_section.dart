import 'package:flutter/material.dart';
import 'package:user_wash_go/features/layout/data/model/subscription_model.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../core/service/localization_heleper.dart';
import 'subscription_schedule_row.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubscriptionExpandedSection extends StatelessWidget {
  final Animation<double> expandAnimation;
  final SubscriptionModel subscription;
  final VoidCallback onScheduleTap;
  final VoidCallback onSaveTap;

  const SubscriptionExpandedSection({
    super.key,
    required this.expandAnimation,
    required this.subscription,
    required this.onScheduleTap,
    required this.onSaveTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizeTransition(
      sizeFactor: expandAnimation,
      axisAlignment: -1.0,
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(color: AppColors.semiWhiteColor, thickness: 1),
            const SizedBox(height: AppSpacing.s16),
            Center(
              child: Text(
                context.l10n.setWashScheduleTitle,
                style: AppTextStyles.inter500_16.copyWith(
                  color: AppColors.scanderyColor,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
            if (subscription.schedules!.isNotEmpty)
              ...subscription.schedules!.map(
                (e) => SubscriptionScheduleRow(schedule: e),
              ),
            const SizedBox(height: AppSpacing.s16),
            _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: onScheduleTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blueColor.withOpacity(0.4),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r20),
              ),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s12),
            ),
            child: Text(
              context.l10n.organizeScheduleButton,
              style: AppTextStyles.inter500_14.copyWith(
                color: AppColors.scanderyColor,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.s12),
        Expanded(
          child: ElevatedButton(
            onPressed: onSaveTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.scanderyColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r20),
              ),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s12),
            ),
            child: Text(
              AppLocalizations.of(context)!.saveButton,
              style: AppTextStyles.inter500_14.copyWith(
                color: AppColors.whiteColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
