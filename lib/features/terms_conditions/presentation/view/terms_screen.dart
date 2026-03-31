import 'package:flutter/material.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../core/service/localization_heleper.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.semiWhiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s4,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.scanderyColor,
                    ),
                  ),
                  Text(
                    context.l10n.termsAndConditions,
                    style: AppTextStyles.inter400_16.copyWith(
                      color: AppColors.scanderyColor,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 60),

              Text(
                context.l10n.termsAndConditionsContent,
                style: AppTextStyles.inter400_14.copyWith(
                  color: AppColors.greyColor,
                  height: 1.8,
                ),
                textAlign: TextAlign.end,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
