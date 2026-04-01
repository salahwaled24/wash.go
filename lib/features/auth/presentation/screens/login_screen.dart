import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/error/failure.dart';
import 'package:user_wash_go/core/utils/app_theme.dart';
import '../../../../core/common/request_state.dart';
import '../../../../core/function/formate_phone_number.dart';
import '../../../../core/routes/pages_route.dart';
import '../../../../core/service/localization_service.dart';
import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/constant_manager.dart';
import '../../../../core/widget/app_text_form_field.dart';
import '../../../../core/widget/custom_dialog.dart';
import '../../../../core/widget/dialog_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/service/localization_heleper.dart';
import '../manager/login_cubit/login_state.dart';
import '../manager/login_cubit/login_view_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final FocusNode _focusNode = FocusNode();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    _focusNode.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed(BuildContext context) {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate()) {
      context.read<LoginViewModel>().login(
        phone:PhoneUtils.formatPhoneForRequest(phoneController.text),
        password: passwordController.text
      );
    }
  }

  void _onRegisterPressed(BuildContext context) {
    Navigator.pushNamed(context, PagesRoute.register);
  }

  @override
  Widget build(BuildContext context) {
    var tr = AppLocalizations.of(context)!;
    final localeProvider = context.watch<LocaleProvider>();

    return BlocListener<LoginViewModel, LoginState>(
      listenWhen: (previous, current) =>
          previous.requestState != current.requestState,
      listener: (context, state) {
        if (state.requestState == RequestState.error) {
          DialogUtils.showMessage(
            context: context,
            locale: Localizations.localeOf(context),
            message: state.errorMessage != null
                ? context.appTr(state.errorMessage!)
                : tr.error_unexpected,
            title: tr.error,
            postActionName: tr.ok,
          );
          log("Login error: ${state.errorMessage}");
        } else if (state.requestState == RequestState.loaded) {
          Navigator.pushReplacementNamed(context, PagesRoute.layout);
        }
      },
      child: WillPopScope(
        onWillPop: () async {
          SystemNavigator.pop();
          return false;
        },
        child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: TextButton.icon(
                          onPressed: () {
                            if (localeProvider.locale.languageCode == 'ar') {
                              localeProvider.changeLocale(const Locale('en'));
                            } else {
                              localeProvider.changeLocale(const Locale('ar'));
                            }
                          },
                          icon: const Icon(Icons.language, color: AppColors.primaryColor),
                          label: Text(
                            localeProvider.locale.languageCode == 'ar' ? 'English' : 'عربي',
                            style: const TextStyle(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                        const _LoginHeader(),
                      const SizedBox(height: 64),
                      _PhoneInputField(controller: phoneController),
                      const SizedBox(height: 16),
                      _PasswordInputField(controller: passwordController),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                PagesRoute.forgotPassword,
                              );
                            },
                            child: Text(
                              tr.forgetPassword,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.greyColor,
                                fontFamily: AppConstants.textFamily,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushReplacementNamed(
                                context,
                                PagesRoute.layout,
                              );
                            },
                            child: Text(
                              tr.guestLogin,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.greyColor,
                                fontFamily: AppConstants.textFamily,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Expanded(
                            child: _RegisterButton(
                              onPressed: _onRegisterPressed,
                            ),
                          ),
                          const SizedBox(width: 16),

                          Expanded(
                            child: _LoginButton(onPressed: _onLoginPressed),
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          _SocialIconButton(icon: Icons.facebook),
                          SizedBox(width: 24),
                          _SocialIconText(text: 'G'),
                          SizedBox(width: 24),
                          _SocialIconButton(icon: Icons.apple),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialIconButton extends StatelessWidget {
  final IconData icon;

  const _SocialIconButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        color: AppColors.blueColor, // matching the cyan from design
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(icon, color: Colors.white, size: 28),
    );
  }
}

class _SocialIconText extends StatelessWidget {
  final String text;

  const _SocialIconText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        color: AppColors.blueColor,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _PhoneInputField extends StatelessWidget {
  final TextEditingController controller;

  const _PhoneInputField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          AppLocalizations.of(context)!.phoneNumber,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontFamily: AppConstants.textFamily,
            color: AppColors.scanderyColor,
          ),
        ),
        const SizedBox(height: 4),
        AppTextFormField(
          keyboardType: TextInputType.phone,
          prefix: Text(
            "968",
            style: theme().textTheme.bodyMedium!.copyWith(
              color: AppColors.blackColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          controller: controller,
          validator: (value) => PhoneUtils.validatePhone(value, context),
        ),
      ],
    );
  }
}

class _PasswordInputField extends StatelessWidget {
  final TextEditingController controller;

  const _PasswordInputField({required this.controller});

  @override
  Widget build(BuildContext context) {
    var tr = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          tr.password,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontFamily: AppConstants.textFamily,
            color: AppColors.scanderyColor,
          ),
        ),
        const SizedBox(height: 4),
        AppTextFormField(
          isPassword: true,
          controller: controller,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return tr.pleaseEnterYourPassword;
            }
            if (value.length < 6) {
              return tr.passwordMustBeAtLeast8Characters;
            }
            return null;
          },
        ),
      ],
    );
  }
}

class _LoginButton extends StatelessWidget {
  final void Function(BuildContext context) onPressed;

  const _LoginButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginViewModel, LoginState>(
      buildWhen: (previous, current) =>
          previous.requestState != current.requestState,
      builder: (context, state) {
        final isLoading = state.requestState == RequestState.loading;
        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor, // light blue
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
class _LoginHeader extends StatelessWidget {
  const _LoginHeader();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: [
          Center(
            child: Image.asset(
              ImageAssets.washLogo,
              width: 90,
              height: 40,
            ),
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Wash",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.blueColor,
                  fontFamily: AppConstants.textFamily,
                ),
              ),
              Text(
                "Go",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.scanderyColor,
                  fontFamily: AppConstants.textFamily,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RegisterButton extends StatelessWidget {
  final void Function(BuildContext context) onPressed;

  const _RegisterButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.scanderyColor, // dark blue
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
