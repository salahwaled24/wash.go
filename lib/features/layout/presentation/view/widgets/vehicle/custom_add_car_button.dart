import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_spacing.dart';
import '../../../../../../core/utils/app_text_style.dart';
import '../../../../../../l10n/app_localizations.dart';

class CustomAddCarButton extends StatelessWidget {
  const CustomAddCarButton({super.key,required this.onPressed,this.text});
final  void Function()? onPressed;
final String? text;
  @override
  Widget build(BuildContext context) {
    return           ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.blueColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text ??AppLocalizations.of(context)!.addCar,
            style: AppTextStyles.inter400_16.copyWith(color: AppColors.scanderyColor,
                fontSize: 18),
          ),
          const SizedBox(width: AppSpacing.s8),
          Icon(Icons.car_crash_outlined,color: AppColors.scanderyColor,)
        ],
      ),
    );
  }
}
