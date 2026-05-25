import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../layout/data/model/subscription_model.dart';
import '../../../../core/widget/info_chip_widget.dart';

class SubscriptionInfoRow extends StatelessWidget {
  final SubscriptionModel subscription;

  const SubscriptionInfoRow({super.key, required this.subscription});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          localizations.awesomeWashPackage,
          style: AppTextStyles.inter400_16.copyWith(
            color: AppColors.scanderyColor,
          ),
        ),

        SizedBox(height: AppSpacing.s4.r),

        Text(
          subscription.displayDescription,
          textAlign: TextAlign.right,
          style: AppTextStyles.inter400_14.copyWith(color: AppColors.greyColor),
        ),

        SizedBox(height: AppSpacing.s12.r),

        Row(
          children: [
            SizedBox(width: AppSpacing.s8.r),

            Expanded(
              child: InfoChipWidget(
                label: localizations.remainingWashes(
                  subscription.remainingWashes,
                ),
              ),
            ),

            SizedBox(width: AppSpacing.s8.r),

            Expanded(
              child: InfoChipWidget(
                icon: Icons.calendar_month_outlined,
                label: subscription.serviceTime.toString(),
                iconColor: AppColors.scanderyColor,
                textColor: AppColors.scanderyColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
