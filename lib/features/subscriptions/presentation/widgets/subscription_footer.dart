import 'package:flutter/material.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../l10n/app_localizations.dart';

class SubscriptionFooter extends StatelessWidget {
  final bool isPrevious;
  
  const SubscriptionFooter({super.key, required this.isPrevious});

  @override
  Widget build(BuildContext context) {
    if (!isPrevious) return const SizedBox.shrink();

    final localizations = AppLocalizations.of(context)!;
    return Center(
      child: Text(
        localizations.washesLeftHint,
        style: AppTextStyles.inter400_16.copyWith(
          color: AppColors.blueColor,
        ),
      ),
    );
  }
}
