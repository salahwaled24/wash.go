import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
import '../manager/reset_password_cubit/reset_password_state.dart';
import '../manager/reset_password_cubit/reset_password_view_model.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final _formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;

    final code = args["code"];
    final phone = args["phone"];
    var tr=AppLocalizations.of(context)!;

    return BlocListener<ResetPasswordViewModel, ResetPasswordState>(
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
          ScaffoldMessenger.of(context)
              .showSnackBar(
             SnackBar(
              content: Text(tr.passwordIsChangedSuccessfully),
              duration: Duration(seconds: 1),
            ),
          )
              .closed
              .then((_) {
            Navigator.pushReplacementNamed(context, PagesRoute.signIn);
          });
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Center(
                    child: Text(
                      tr.restartPassword,
                      style: TextStyle(
                        fontSize: 21,
                        fontFamily: AppConstants.textFamily,
                        color: AppColors.scanderyColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                  Text(
                    tr.enterYourPassword,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.scanderyColor,
                      fontFamily: AppConstants.textFamily,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 8),
                  AppTextFormField(
                    controller: passwordController,
                    isPassword: true,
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
                  const SizedBox(height: 16),
                  Text(
                    tr.reenterYourPassword,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.scanderyColor,
                      fontFamily: AppConstants.textFamily,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 8),
                  AppTextFormField(
                    controller: confirmPasswordController,
                    isPassword: true,
                    validator: (value) {
                      if (value != passwordController.text) {
                        return tr.passwordIsNotMatched;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  BlocBuilder<ResetPasswordViewModel, ResetPasswordState>(
                    builder: (context, state) {
                      return Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton(
                          onPressed: () {
                            FocusScope.of(context).unfocus();
                            if (_formKey.currentState!.validate()) {
                              context
                                  .read<ResetPasswordViewModel>()
                                  .resetPassword(
                                    phone,
                                    code,
                                    passwordController.text,
                                  );
                            }
                          },
                          child: state.requestState == RequestState.loading
                              ? CircularProgressIndicator(color: Colors.white)
                              :  Text(
                                  tr.next,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: AppConstants.textFamily,
                                  ),
                                ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
