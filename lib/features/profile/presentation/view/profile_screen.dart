import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/service/localization_heleper.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../core/common/request_state.dart';
import '../../../../core/function/formate_phone_number.dart';
import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../core/widget/app_text_form_field.dart';
import '../../../../core/widget/custom_dialog.dart';
import '../../data/model/profile_model.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
              AppLocalizations.of(context)!.profile,
              style: AppTextStyles.inter400_16.copyWith(
                color: AppColors.scanderyColor,
                fontSize: 21.sp,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state.requestState == RequestState.loading &&
                state.profile == null) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              );
            }

            if (state.requestState == RequestState.error &&
                state.profile == null) {
              return Center(
                child: Text(
                  state.errorMessage ?? 'Error',
                  style: AppTextStyles.inter400_16,
                ),
              );
            }

            final user = state.profile;
            if (user == null) {
              return const Center(child: Text('No Profile Data'));
            }

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16.w),
              child: Column(
                children: [
                  SizedBox(height: 40.h),
                  _ProfileInfo(user: user),
                  SizedBox(height: 48.h),
                  _ProfileBody(user: user, state: state),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ProfileInfo extends StatelessWidget {
  final ProfileModel user;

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
          user.fullName ?? '',
          style: AppTextStyles.inter400_16.copyWith(
            color: AppColors.scanderyColor,
            fontSize: 22.sp,
          ),
        ),
      ],
    );
  }
}

class _ProfileBody extends StatefulWidget {
  final ProfileModel user;
  final ProfileState state;

  const _ProfileBody({required this.user, required this.state});

  @override
  State<_ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<_ProfileBody> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.user.fullName);
    emailController = TextEditingController(text: widget.user.email);
    phoneController = TextEditingController(
      text: PhoneUtils.formatPhoneForDisplay(widget.user.phoneNumber),
    );

    nameController.addListener(_onFieldChanged);
    emailController.addListener(_onFieldChanged);
  }

  void _onFieldChanged() => setState(() {});

  bool get _hasChanges {
    return nameController.text.trim() != (widget.user.fullName ?? '').trim() ||
        emailController.text.trim() != (widget.user.email ?? '').trim();
  }

  @override
  void didUpdateWidget(covariant _ProfileBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Sync controllers when profile data changes (after successful update)
    if (widget.user != oldWidget.user) {
      nameController.text = widget.user.fullName ?? '';
      emailController.text = widget.user.email ?? '';
      phoneController.text = PhoneUtils.formatPhoneForDisplay(
        widget.user.phoneNumber,
      );
    }
  }

  @override
  void dispose() {
    nameController.removeListener(_onFieldChanged);
    emailController.removeListener(_onFieldChanged);
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    final isUpdating = widget.state.isUpdating;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          if (widget.state.errorMessage != null && !isUpdating) ...[
            Text(
              widget.state.errorMessage!,
              style: const TextStyle(color: Colors.red),
            ),
            SizedBox(height: AppSpacing.s8.h),
          ],
          AppTextFormField(
            controller: nameController,
            hintText: context.l10n.fullName,
          ),
          SizedBox(height: AppSpacing.s16.h),
          AppTextFormField(
            controller: emailController,
            hintText: context.l10n.email,
          ),
          SizedBox(height: AppSpacing.s16.h),
          AppTextFormField(
            controller: phoneController,
            hintText: context.l10n.phoneNumber,
            prefix: Text(
              '968',
              style: TextStyle(
                color: AppColors.blackColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: AppSpacing.s24.h),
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
                    onConfirm: () => Navigator.pop(context),
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.s12.w),
              Expanded(
                child: _ActionButton(
                  text: context.l10n.editProfile,
                  backgroundColor: AppColors.primaryColor,
                  textColor: AppColors.scanderyColor,
                  isLoading: isUpdating,
                  onTap: _hasChanges
                      ? () {
                          FocusScope.of(context).unfocus();
                          cubit.updateProfile(
                            fullName: nameController.text.trim(),
                            email: emailController.text.trim(),
                            profilePicture: widget.user.profilePicture,
                            cityId: widget.user.cityId,
                          );
                        }
                      : null,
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
  final VoidCallback? onTap;
  final bool isLoading;

  const _ActionButton({
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = onTap == null && !isLoading;

    return ElevatedButton(
      onPressed: isLoading ? null : onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: isDisabled
            ? backgroundColor.withOpacity(0.4)
            : backgroundColor,
        disabledBackgroundColor: backgroundColor.withOpacity(0.4),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r32),
        ),
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
      ),
      child: isLoading
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                color: AppColors.scanderyColor,
                strokeWidth: 2.5,
              ),
            )
          : Text(
              text,
              style: AppTextStyles.inter400_14.copyWith(
                color: isDisabled ? textColor.withOpacity(0.5) : textColor,
                fontSize: 16,
              ),
            ),
    );
  }
}
