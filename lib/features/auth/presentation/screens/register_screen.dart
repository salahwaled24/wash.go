import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/utils/app_theme.dart';
import '../../../../core/common/request_state.dart';
import '../../../../core/routes/pages_route.dart';
import '../../../../core/service/localization_service.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/constant_manager.dart';
import '../../../../core/widget/dialog_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/service/localization_heleper.dart';
import '../manager/register_cubit/register_state.dart';
import '../manager/register_cubit/register_view_model.dart';
import '../../../../core/function/formate_phone_number.dart';
import '../widgets/register/register_form_fields.dart';
import '../widgets/register/register_terms_checkbox.dart';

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
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Directionality(
                textDirection: localeProvider.locale.languageCode == "ar"
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Center(
                        child: Text(
                          tr.newRegister,
                          style: theme().textTheme.bodyLarge,
                        ),
                      ),
                      const SizedBox(height: 48),
                      LabelAndInput(
                        label: tr.fullName,
                        controller: fullNameController,
                        validator: (v) =>
                            (v == null || v.isEmpty) ? tr.pleaseEnterYourFullName : null,
                      ),
                      const SizedBox(height: 16),
                      LabelAndInput(
                        label: tr.email,
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) =>
                            (v == null || !v.contains('@')) ? tr.pleasEnterYourEmail : null,
                      ),
                      const SizedBox(height: 16),
                      LabelAndInput(
                        label: tr.phoneNumber,
                        controller: phoneController,
                        prefix: "968",
                        keyboardType: TextInputType.phone,
                        validator: (value) => PhoneUtils.validatePhone(value, context),
                      ),
                      const SizedBox(height: 16),
                      RegisterPasswordInput(controller: passwordController),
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
                          return RegisterTermsCheckbox(
                            agreeToTerms: agreeToTerms,
                            errorText: field.errorText,
                            onChanged: (val) {
                              setState(() {
                                agreeToTerms = val ?? false;
                              });
                              field.didChange(val);
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: _SubmitButton(onPressed: _onRegisterPressed),
                      ),
                      const SizedBox(height: 120),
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

class _SubmitButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _SubmitButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    var tr = AppLocalizations.of(context)!;
    return BlocBuilder<RegisterViewModel, RegisterState>(
      buildWhen: (previous, current) =>
          previous.requestState != current.requestState,
      builder: (context, state) {
        final isLoading = state.requestState == RequestState.loading;
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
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
    );
  }
}
