import 'package:flutter/material.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_radius.dart';
import '../../../../../core/utils/app_spacing.dart';
import '../../../../../core/utils/app_text_style.dart';

class VehiclePlateChip extends StatelessWidget {
  final String plate;
  final Color color;
  final VoidCallback? onTap;

  const VehiclePlateChip({
    super.key,
    required this.plate,
    this.color = AppColors.primaryColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s16,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppRadius.r16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryColor.withOpacity(0.3),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          plate,
          style: AppTextStyles.inter400_14.copyWith(
            color: AppColors.scanderyColor,
          ),
        ),
      ),
    );
  }
}
