import 'package:flutter/material.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../domain/entities/subscription_entity.dart';

class BuildRatting extends StatelessWidget {
  final SubscriptionEntity subscription;

  const BuildRatting({super.key, required this.subscription});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
            (index) => Icon(
          index < subscription.rating.floor()
              ? Icons.star
              : Icons.star_border,
          color: AppColors.blueColor,
          size: 16,
        ),
      ),
    );
  }
}
