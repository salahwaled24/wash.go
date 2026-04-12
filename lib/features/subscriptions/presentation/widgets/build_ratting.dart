import 'package:flutter/material.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../layout/data/model/subscription_model.dart';

class BuildRatting extends StatelessWidget {
  final SubscriptionModel subscription;

  const BuildRatting({super.key, required this.subscription});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
            (index) => Icon(
          index < subscription.displayRating.floor()
              ? Icons.star
              : Icons.star_border,
          color: AppColors.primaryColor,
          size: 20,
        ),
      ),
    );
  }
}
