import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/utils/app_theme.dart';

import '../../../../core/common/request_state.dart';
import '../../../../core/routes/pages_route.dart';
import '../../../../core/service/localization_service.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/constant_manager.dart';
import '../../../../core/widget/app_text_form_field.dart';
import '../../../../core/widget/custom_dialog.dart';
import '../../../../core/widget/dialog_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/service/localization_heleper.dart';
import '../manager/register_cubit/register_state.dart';
import '../manager/register_cubit/register_view_model.dart';
import '../../../../core/function/formate_phone_number.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  bool agreeToTerms = false;

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _onRegisterPressed() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate()) {
      context.read<RegisterViewModel>().register(
            fullName: fullNameController.text,
            email: emailController.text,
            phone: PhoneUtils.formatPhoneForRequest(phoneController.text),
            password: passwordController.text,
            agreeToTerms: agreeToTerms,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    var tr = AppLocalizations.of(context)!;
    final localeProvider = context.watch<LocaleProvider>();

    return BlocListener<RegisterViewModel, RegisterState>(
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
        } else if (state.requestState == RequestState.loaded) {
          Navigator.pushNamed(
            context,
            PagesRoute.signIn,
            arguments: PhoneUtils.formatPhoneForRequest(phoneController.text),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Directionality(
                textDirection:localeProvider.locale==Locale("ar")? TextDirection.rtl:TextDirection.ltr,
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const SizedBox(height: 24),
                      Center(
                        child: Text(
                          tr.newRegister,
                          style: theme().textTheme.bodyLarge,
                        ),
                      ),
                      const SizedBox(height: 48),

                      _LabelAndInput(
                        label: tr.fullName,
                        controller: fullNameController,
                        validator: (v) => (v == null || v.isEmpty) ? tr.pleaseEnterYourFullName : null,
                      ),
                      const SizedBox(height: 16),

                      _LabelAndInput(
                        label: tr.email,
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => (v == null || !v.contains('@')) ? tr.pleasEnterYourEmail : null,
                      ),
                      const SizedBox(height: 16),

                      _LabelAndInput(
                        label: AppLocalizations.of(context)!.phoneNumber,
                        controller: phoneController,
                        prefix: "968",
                        keyboardType: TextInputType.phone,
                        validator: (value) => PhoneUtils.validatePhone(value, context),
                      ),
                      const SizedBox(height: 16),

                      _PasswordInputField(controller: passwordController),

                      const SizedBox(height: 16),
                      FormField<bool>(
                        initialValue: agreeToTerms,
                        validator: (value) {
                          if (!agreeToTerms) {
                            return localeProvider.locale.languageCode == 'ar'
                                ? "يجب الموافقة على الشروط والأحكام"
                                : "You must agree to the terms and conditions";
                          }
                          return null;
                        },
                        builder: (FormFieldState<bool> field) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    tr.agreeToTerms,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: field.hasError ? Colors.red : AppColors.greyColor,
                                      fontFamily: AppConstants.textFamily,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: Checkbox(
                                      value: agreeToTerms,
                                      onChanged: (val) {
                                        setState(() {
                                          agreeToTerms = val ?? false;
                                        });
                                        field.didChange(val);
                                      },
                                      activeColor: AppColors.primaryColor,
                                      side: BorderSide(
                                        color: field.hasError ? Colors.red : AppColors.primaryColor,
                                        width: 1.5,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (field.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6, right: 38),
                                  child: Text(
                                    field.errorText!,
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: BlocBuilder<RegisterViewModel, RegisterState>(
                          builder: (context, state) {
                            final isLoading = state.requestState == RequestState.loading;
                            return ElevatedButton(
                              onPressed: isLoading ? null : _onRegisterPressed,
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
                                      tr.newRegister,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: AppColors.whiteColor,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: AppConstants.textFamily,
                                      ),
                                    ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 120), // Bottom padding for background vector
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

class _LabelAndInput extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
final String? prefix;
  const _LabelAndInput({
    required this.label,
    required this.controller,
    this.keyboardType,
    this.prefix,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            fontFamily: AppConstants.textFamily,
            color: AppColors.scanderyColor,
          ),
        ),
        const SizedBox(height: 4),
        AppTextFormField(
          keyboardType: keyboardType,
          prefix: Text(prefix??"",style:  theme().textTheme.bodyMedium!.copyWith(
            color: AppColors.blackColor,
            fontWeight: FontWeight.w700,
          ),),
          controller: controller,
          validator: validator,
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

