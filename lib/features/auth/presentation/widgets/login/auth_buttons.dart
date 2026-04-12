import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/common/request_state.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/constant_manager.dart';
import '../../../../../l10n/app_localizations.dart';

import '../../manager/login_cubit/login_state.dart';
import '../../manager/login_cubit/login_view_model.dart';

class LoginButton extends StatelessWidget {
  final void Function(BuildContext context) onPressed;

  const LoginButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginViewModel, LoginState>(
      buildWhen: (previous, current) =>
          previous.requestState != current.requestState,
      builder: (context, state) {
        final isLoading = state.requestState == RequestState.loading;
        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            padding: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24.0),
            ),
            elevation: 0,
          ),
          onPressed: isLoading ? null : () => onPressed(context),
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: AppColors.whiteColor,
                    strokeWidth: 2.5,
                  ),
                )
              : Text(
                  AppLocalizations.of(context)!.login,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w400,
                    fontFamily: AppConstants.textFamily,
                  ),
                ),
        );
      },
    );
  }
}

class RegisterButton extends StatelessWidget {
  final void Function(BuildContext context) onPressed;

  const RegisterButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.scanderyColor,
        padding: const EdgeInsets.symmetric(vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0),
        ),
        elevation: 0,
      ),
      onPressed: () => onPressed(context),
      child: Text(
        AppLocalizations.of(context)!.newRegister,
        style: const TextStyle(
          fontSize: 16,
          color: AppColors.whiteColor,
          fontWeight: FontWeight.w400,
          fontFamily: AppConstants.textFamily,
        ),
      ),
    );
  }
}
