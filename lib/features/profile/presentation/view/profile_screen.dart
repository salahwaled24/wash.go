import 'package:flutter/material.dart';
import 'package:user_wash_go/core/service/localization_heleper.dart';

import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../core/widget/app_text_form_field.dart';
import '../../../../core/widget/custom_dialog.dart';
import '../../domain/entities/user_entity.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserEntity(
      name: 'محمد عبدالله',
      email: 'wejdan1536@gmail.com',
      phone: '0532275744',
    );

    return Scaffold(
      backgroundColor: AppColors.semiWhiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
          child: Column(
            children: [
              const _ProfileHeader(),

              const SizedBox(height: 40),
              _ProfileInfo(user: user),

              const SizedBox(height: 48),
              _ProfileBody(user: user),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.scanderyColor,
            size: 24,
          ),
        ),
        Text(
          context.l10n.profile,
          style: AppTextStyles.inter400_16.copyWith(
            color: AppColors.scanderyColor,
            fontSize: 18,
          ),
        ),
      ],
    );
  }
}

class _ProfileInfo extends StatelessWidget {
  final UserEntity user;

  const _ProfileInfo({required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          IconAssets.userIcon,
          color: AppColors.blueColor,
          fit: BoxFit.cover,
          scale: .8,
        ),
        const SizedBox(height: AppSpacing.s12),
        Text(
          user.name,
          style: AppTextStyles.inter400_16.copyWith(
            color: AppColors.scanderyColor,
            fontSize: 22,
          ),
        ),
      ],
    );
  }
}

class _ProfileBody extends StatelessWidget {
  final UserEntity user;

  const _ProfileBody({required this.user});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          AppTextFormField(
            controller: TextEditingController(text: user.name),
            readOnly: true,
            enabled: false,
            hintText: context.l10n.fullName,
          ),
          const SizedBox(height: AppSpacing.s16),

          AppTextFormField(
            controller: TextEditingController(text: user.email),
            readOnly: true,
            enabled: false,
            hintText: context.l10n.email,
          ),
          const SizedBox(height: AppSpacing.s16),

          AppTextFormField(
            controller: TextEditingController(text: user.phone),
            readOnly: true,
            enabled: false,
            hintText: context.l10n.phoneNumber,
          ),

          const SizedBox(height: AppSpacing.s24),

          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  text: context.l10n.deleteAccount,
                  backgroundColor: AppColors.scanderyColor,
                  textColor: AppColors.whiteColor,
                  onTap: () => showAppConfirmDialog(
                    context,
                    message: context.l10n.confirmDeleteAccountQuestion,
                    onConfirm: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: _ActionButton(
                  text: context.l10n.editProfile,
                  backgroundColor: AppColors.primaryColor,
                  textColor: AppColors.scanderyColor,
                  onTap: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onTap;

  const _ActionButton({
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r32),
        ),
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
      ),
      child: Text(
        text,
        style: AppTextStyles.inter400_14.copyWith(
          color: textColor,
          fontSize: 16,
        ),
      ),
    );
  }
}
