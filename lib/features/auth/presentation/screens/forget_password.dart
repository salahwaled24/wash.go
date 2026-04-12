import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/common/request_state.dart';
import '../../../../core/function/formate_phone_number.dart';
import '../../../../core/routes/pages_route.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/constant_manager.dart';
import '../../../../core/widget/app_text_form_field.dart';
import '../../../../core/widget/custom_dialog.dart';
import '../../../../core/widget/dialog_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/service/localization_heleper.dart';
import '../manager/send_code_cubit/send_code_state.dart';
import '../manager/send_code_cubit/send_code_view_model.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final _formKey = GlobalKey<FormState>();
  final FocusNode _focusNode = FocusNode();
  final phoneController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var tr=AppLocalizations.of(context)!;

    return BlocListener<SendCodeViewModel, SendCodeState>(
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
            PagesRoute.otp,
            arguments: PhoneUtils.formatPhoneForRequest(phoneController.text),
          );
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
                children: [
                  Text(
                    tr.restartPassword,
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w400,
                      fontFamily: AppConstants.textFamily,
                      color: AppColors.scanderyColor,
                    ),
                  ),
                  const SizedBox(height: 80),
                  Text(
                    tr.enterYourPhone,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: AppConstants.textFamily,
                      color: AppColors.scanderyColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  AppTextFormField(
                    keyboardType: TextInputType.phone,
                    prefix: Text(
                      "968",
                      style: TextStyle(
                        color: AppColors.blackColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: AppConstants.textFamily,
                      ),
                    ),
                    controller: phoneController,
                    focusNode: _focusNode,
                    validator: (value) => PhoneUtils.validatePhone(value, context),
                  ),
                  const SizedBox(height: 16),
                  BlocBuilder<SendCodeViewModel, SendCodeState>(
                    buildWhen: (previous, current) =>
                        previous.requestState != current.requestState,
                    builder: (context, state) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              FocusScope.of(context).unfocus();
                              if (_formKey.currentState!.validate()) {
                                context.read<SendCodeViewModel>().sendCode(
                                  PhoneUtils.formatPhoneForRequest(
                                    phoneController.text,
                                  ),
                                );
                              }
                            },
                            child: state.requestState == RequestState.loading
                                ? CircularProgressIndicator(
                                    color: AppColors.whiteColor,
                                  )
                                : Text(
                                    tr.next,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: AppConstants.textFamily,
                                    ),
                                  ),
                          ),
                        ],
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
