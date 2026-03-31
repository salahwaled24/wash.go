import 'package:flutter/material.dart';
import 'package:user_wash_go/core/service/localization_heleper.dart';

import '../utils/app_colors.dart';
import '../utils/app_radius.dart';
import '../utils/app_spacing.dart';
import '../utils/app_text_style.dart';

class AppConfirmDialog extends StatelessWidget {
  final String message;
  final String confirmText;
  final String cancelText;
  final VoidCallback onConfirm;

  const AppConfirmDialog({
    super.key,
    required this.message,
    required this.confirmText,
    required this.cancelText,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.whiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.r20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// 🔹 Message
            Text(
              message,
              style: AppTextStyles.inter400_16.copyWith(
                color: AppColors.scanderyColor,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppSpacing.s32),

            Row(
              children: [
                Expanded(
                  child: DialogButton(
                    text: cancelText,
                    backgroundColor: AppColors.whiteColor,
                    isOutlined: true,
                    onTap: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: DialogButton(
                    text: confirmText,
                    backgroundColor: AppColors.primaryColor,
                    onTap: () {
                      Navigator.pop(context);
                      onConfirm();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> showAppConfirmDialog(
    BuildContext context, {
      required String message,
      required VoidCallback onConfirm,
    }) {
  final l10n = context.l10n;

  return showDialog(
    context: context,
    builder: (_) => AppConfirmDialog(
      message: message,
      confirmText: l10n.confirm,
      cancelText: l10n.cancel,
      onConfirm: onConfirm,
    ),
  );
}
class DialogButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final bool isOutlined;
  final VoidCallback onTap;

  const DialogButton({
    super.key,
    required this.text,
    required this.backgroundColor,
    this.isOutlined = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44, // 🔥 ارتفاع ثابت زي التصميم
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor:
          isOutlined ? AppColors.whiteColor : backgroundColor,
          elevation: 0,
          side: isOutlined
              ? const BorderSide(color: AppColors.primaryColor)
              : BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.r32),
          ),
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.s8,
          ),
        ),
        child: Text(
          text,
          style: AppTextStyles.inter500_14.copyWith(
            color: isOutlined
                ? AppColors.primaryColor
                : AppColors.scanderyColor,
            fontSize: 14, // 🔥 مظبوط
          ),
        ),
      ),
    );
  }
}