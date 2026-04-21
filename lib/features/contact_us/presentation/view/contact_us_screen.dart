import 'package:flutter/material.dart';
import 'package:user_wash_go/core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../core/widget/app_text_form_field.dart';
import '../../../../core/widget/app_success_dialog.dart';
import '../../../../core/service/localization_heleper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  void _submit() {
    if (_subjectController.text.trim().isEmpty ||
        _messageController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.fillAllFields)));
      return;
    }

    showAppSuccessDialog(
      context,
      message: context.l10n.successMessage,
      onDone: () => Navigator.pop(context),
    );
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.semiWhiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.scanderyColor,
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              context.l10n.contactUs,
              style: AppTextStyles.inter400_16.copyWith(
                color: AppColors.scanderyColor,
                fontSize: 21.sp,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.08),
              Center(
                child: ImageIcon(
                  AssetImage(IconAssets.customerServiceIcon),
                  size: 50.sp,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: AppSpacing.s12),
              Center(
                child: Text(
                  context.l10n.contactUs,
                  style: AppTextStyles.inter500_18.copyWith(
                    color: AppColors.scanderyColor,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.s32),
              AppTextFormField(
                textAlign: TextAlign.end,
                controller: _subjectController,
                hintText: context.l10n.subject,
                minLines: 1,
              ),
              const SizedBox(height: AppSpacing.s16),
              AppTextFormField(
                textAlign: TextAlign.end,
                controller: _messageController,
                hintText: context.l10n.messageHint,
                minLines: 5,
              ),
              SizedBox(height: 24.h),

              Center(
                child: ElevatedButton(
                  onPressed: _submit,
                  child: Text(
                    context.l10n.submitButton,
                    style: AppTextStyles.inter400_16.copyWith(
                      color: AppColors.scanderyColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
