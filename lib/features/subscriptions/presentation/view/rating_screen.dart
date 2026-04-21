import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:user_wash_go/core/widget/app_text_form_field.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../core/widget/app_success_dialog.dart';
import '../../../../core/service/localization_heleper.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  int _rating = 0;
  final TextEditingController _commentController = TextEditingController();

  void _showSuccessDialog() {
    showAppSuccessDialog(
      context,
      message: context.l10n.successMessage,
      onDone: () => Navigator.pop(context),
    );
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.s24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(height: AppSpacing.s12.h),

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

                SizedBox(width: AppSpacing.s8.w),

                Text(
                  context.l10n.rating,
                  style: AppTextStyles.inter400_16.copyWith(
                    color: AppColors.scanderyColor,
                    fontSize: 18.sp,
                  ),
                ),
              ],
            ),

            SizedBox(height: 80.h),

            Center(
              child: Text(
                context.l10n.shareExperience,
                style: AppTextStyles.inter400_16.copyWith(
                  color: AppColors.scanderyColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: AppSpacing.s4.h),

            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(5, (index) {
                  return IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () {
                      setState(() {
                        _rating = index + 1;
                      });
                    },
                    icon: Icon(
                      index < _rating ? Icons.star : Icons.star_border,
                      color: AppColors.orangeColor,
                      size: 30.sp,
                    ),
                  );
                }),
              ),
            ),

            SizedBox(height: AppSpacing.s32.h),

            Text(
              context.l10n.writeCommentHint,
              style: AppTextStyles.inter400_16.copyWith(
                color: AppColors.scanderyColor,
              ),
            ),

            SizedBox(height: AppSpacing.s12.h),

            AppTextFormField(minLines: 5),

            SizedBox(height: AppSpacing.s12.h),

            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: _showSuccessDialog,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  backgroundColor: Color(0xff80A3E0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.r16.r),
                  ),
                ),
                child: Text(
                  context.l10n.submitButton,
                  style: AppTextStyles.inter400_16.copyWith(
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
