import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/common/request_state.dart';
import '../../../../core/function/formate_phone_number.dart';
import '../../../../core/routes/pages_route.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/constant_manager.dart';
import '../../../../core/widget/dialog_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/service/localization_heleper.dart';
import '../manager/login_cubit/login_state.dart';
import '../manager/login_cubit/login_view_model.dart';
import '../../../../core/di/injectable_initializer.dart';
import '../../../../core/session/session_manager.dart';
import '../widgets/login/login_header.dart';
import '../widgets/login/social_buttons.dart';
import '../widgets/login/login_form_fields.dart';
import '../widgets/login/auth_buttons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed(BuildContext context) {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate()) {
      context.read<LoginViewModel>().login(
            phone: PhoneUtils.formatPhoneForRequest(phoneController.text),
            password: passwordController.text,
          );
    }
  }

  void _onRegisterPressed(BuildContext context) {
    Navigator.pushNamed(context, PagesRoute.register);
  }

  @override
  Widget build(BuildContext context) {
    var tr = AppLocalizations.of(context)!;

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
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const LoginHeader(),
                      const SizedBox(height: 64),
                      PhoneInputField(controller: phoneController),
                      const SizedBox(height: 16),
                      PasswordInputField(controller: passwordController),
                      const SizedBox(height: 8),
                      _ForgetPasswordAndGuestRow(tr: tr),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Expanded(
                            child: RegisterButton(
                              onPressed: _onRegisterPressed,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: LoginButton(onPressed: _onLoginPressed),
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                      const _SocialButtonsRow(),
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

class _ForgetPasswordAndGuestRow extends StatelessWidget {
  final AppLocalizations tr;
  const _ForgetPasswordAndGuestRow({required this.tr});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, PagesRoute.forgotPassword);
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
          onTap: () async {
            await getIt.get<SessionManager>().guestLogin();
            if (context.mounted) {
              Navigator.pushReplacementNamed(context, PagesRoute.layout);
            }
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
    );
  }
}

class _SocialButtonsRow extends StatelessWidget {
  const _SocialButtonsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        SocialIconButton(icon: Icons.facebook),
        SizedBox(width: 24),
        SocialIconText(text: 'G'),
        SizedBox(width: 24),
        SocialIconButton(icon: Icons.apple),
      ],
    );
  }
}
