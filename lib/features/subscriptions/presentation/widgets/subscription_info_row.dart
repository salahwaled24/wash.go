import 'package:flutter/material.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/subscription_entity.dart';

class SubscriptionInfoRow extends StatelessWidget {
  final SubscriptionEntity subscription;

  const SubscriptionInfoRow({super.key, required this.subscription});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(localizations.awesomeWashPackage, style: AppTextStyles.inter400_16.copyWith(
          color: AppColors.scanderyColor,
        ),),
        const SizedBox(
          height: AppSpacing.s4,
        ),
        Text(
          subscription.description,
          textAlign: TextAlign.right,
          style: AppTextStyles.inter400_14.copyWith(
            color: AppColors.greyColor,
          ),
        ),
        SizedBox(
          height: AppSpacing.s12,
        ),
        Row(
          children: [


            const SizedBox(width: AppSpacing.s8),
            Expanded(
              child: _buildInfoChip(
                label: localizations.remainingWashes(subscription.remainingWashes),
              ),
            ),
            const SizedBox(width: AppSpacing.s8),
            Expanded(
              child: _buildInfoChip(
                icon: Icons.calendar_month_outlined,
                label: subscription.dateRange,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoChip({
    IconData? icon,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.s8,
      ),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(AppRadius.r20), // pill shape
        border: Border.all(
          color: AppColors.whiteColor,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.greyColor.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.inter400_12.copyWith(
              color: AppColors.scanderyColor,
            ),
          ),
          if (icon != null) ...[
            Expanded(
                flex: 8,
                child: const SizedBox(width: AppSpacing.s8)),
            Icon(
              icon,
              size: 16,
              color: AppColors.scanderyColor,
            ),

          ],
        ],
      ),
    );
  }}
