import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_radius.dart';
import '../../../../../core/utils/app_spacing.dart';
import '../../../../../core/utils/app_text_style.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../layout/data/model/subscription_model.dart';

class PackageItemRow extends StatelessWidget {
  final SubscriptionModel subscription;
  final VoidCallback onDeleteTap;

  const PackageItemRow({
    super.key,
    required this.subscription,
    required this.onDeleteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onDeleteTap,
          child: const Icon(
            Icons.delete,
            color: AppColors.scanderyColor,
            size: 20,
          ),
        ),
        const Spacer(),
        const SizedBox(width: AppSpacing.s12),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              subscription.displayTitle,
              textAlign: TextAlign.end,
              style: AppTextStyles.inter400_14.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
            Text(
              '${AppLocalizations.of(context)!.price} ${subscription.displayPrice}',
              textAlign: TextAlign.end,
              style: AppTextStyles.inter400_12.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        const SizedBox(width: AppSpacing.s12),
        Text(
          "X1",
          style: AppTextStyles.inter400_16.copyWith(
            color: AppColors.scanderyColor,
            fontSize: 14,
          ),
        ),
        const SizedBox(width: AppSpacing.s8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.r8),
            border: Border.all(color: AppColors.primaryColor),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.r8),
            child: CachedNetworkImage(
              imageUrl: subscription.displayImage,
              width: 50,
              height: 48,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                width: 50,
                height: 48,
                color: AppColors.greyColor.withOpacity(0.2),
              ),
              errorWidget: (context, url, error) => Container(
                width: 50,
                height: 48,
                color: AppColors.greyColor.withOpacity(0.2),
                child: const Icon(Icons.error, size: 16),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
