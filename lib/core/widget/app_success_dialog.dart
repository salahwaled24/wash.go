import 'package:flutter/material.dart';
import 'package:user_wash_go/core/utils/app_assets.dart';
import '../utils/app_colors.dart';
import '../utils/app_spacing.dart';
import '../utils/app_radius.dart';
import '../utils/app_text_style.dart';

Future<void> showAppSuccessDialog(
  BuildContext context, {
  required String message,
  VoidCallback? onDone,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) => AppSuccessDialog(
      message: message,
      assetPath: IconAssets.checkMarkIcon,
    ),
  ).then((_) {
    if (onDone != null) {
      onDone();
    }
  });
}

class AppSuccessDialog extends StatelessWidget {
  final String message;
  final String assetPath;

  const AppSuccessDialog({
    super.key,
    required this.message,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.r20),
      ),
      backgroundColor: AppColors.whiteColor,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              assetPath,
              width: 80,
              height: 80,
            ),
            const SizedBox(height: AppSpacing.s24),
            Text(
              message,
              style: AppTextStyles.inter500_18.copyWith(
                color: AppColors.scanderyColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
