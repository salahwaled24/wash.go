import 'package:flutter/material.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_radius.dart';
import '../../../../../../core/utils/app_spacing.dart';
import '../../../../../../core/utils/app_text_style.dart';
import '../../../../../../l10n/app_localizations.dart';

class PlateWidget extends StatelessWidget {
  final String carType;
  final TextEditingController firstController;
  final TextEditingController secondController;
  final bool isReadOnly;

  const PlateWidget({
    super.key,
    required this.carType,
    required this.firstController,
    required this.secondController,
    this.isReadOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    final isPrivate = carType == AppLocalizations.of(context)!.privateCar;
    final plateColor = isPrivate ? AppColors.orangeColor : AppColors.redColor;
    final textColor = isPrivate ? AppColors.blackColor : AppColors.whiteColor;

    return Container(
      decoration: BoxDecoration(
        color: plateColor,
        borderRadius: BorderRadius.circular(AppRadius.r8),
        border: Border.all(color: AppColors.blackColor, width: 2),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: _buildTextField(
                secondController,
                isReadOnly,
                context,
                "-",
              ),
            ),
            const VerticalDivider(
              color: AppColors.blackColor,
              thickness: 2,
              width: 2,
            ),
            Expanded(
              flex: 2,
              child: _buildTextField(
                firstController,
                isReadOnly,
                context,
                "--",
              ),
            ),
            const VerticalDivider(
              color: AppColors.blackColor,

              thickness: 2,
              width: 2,
            ),
            Expanded(
              flex: 1,
              child: Center(
                child: Text(
                  AppLocalizations.of(context)!.oman,
                  style: AppTextStyles.inter400_14.copyWith(
                    color: textColor,
                    fontSize: 22,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    bool isReadOnly,
    BuildContext context,
    String hintText,
  ) {
    final isPrivate = carType == AppLocalizations.of(context)!.privateCar;

    final textColor = isPrivate ? AppColors.blackColor : AppColors.whiteColor;

    return TextFormField(
      controller: controller,
      readOnly: isReadOnly,
      textAlign: TextAlign.center,
      style: AppTextStyles.inter500_18.copyWith(
        color: carType == "خاص" ? AppColors.blackColor : AppColors.whiteColor,
        letterSpacing: AppSpacing.s8,
      ),
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: hintText,

        hintStyle: TextStyle(color: textColor, fontSize: 24),
        contentPadding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
      ),
    );
  }
}
