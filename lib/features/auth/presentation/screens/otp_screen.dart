import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/features/auth/presentation/screens/widget/custom_pin_code_field.dart';

import '../../../../core/common/request_state.dart';
import '../../../../core/routes/pages_route.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/constant_manager.dart';
import '../../../../core/widget/custom_dialog.dart';
import '../../../../core/widget/dialog_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../manager/verify_code_cubit/verify_code_state.dart';
import '../manager/verify_code_cubit/verify_code_view_model.dart';

class OtpScreen extends StatefulWidget {

  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final otpController = TextEditingController();
  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    var arg=ModalRoute.of(context)!.settings.arguments as String;
    var tr=AppLocalizations.of(context)!;

    return BlocListener<VerifyCodeViewModel, VerifyCodeState>(
      listener: (context, state) {
        if (state.requestState == RequestState.error) {
          DialogUtils.showMessage(
            context: context,
            message:state.errorMessage?? tr.error_unexpected,
            title: tr.error,
            postActionName: tr.ok,
          );
        } else if (state.requestState == RequestState.loaded) {
          Navigator.pushNamed(
            context,
            PagesRoute.changePassword,
            arguments: {
              "code": otpController.text,
              "loginResponse": state.loginResponse,
            },
          );
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.1),
              Text(
                tr.verifyYourPhone,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppConstants.textFamily,
                  color: AppColors.scanderyColor,
                ),
              ),
              const SizedBox(height: 80),
              Text(
                tr.enterVerifyCode,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppConstants.textFamily,
                  color: AppColors.scanderyColor,
                ),
              ),
              const SizedBox(height: 16),
              CustomPinCodeField(controller: otpController),
              const SizedBox(height: 16),
              BlocBuilder<VerifyCodeViewModel, VerifyCodeState>(
                builder: (context, state) {
                  return ElevatedButton(
                    onPressed: () {
                      if (otpController.text.length == 4) {
                        // context.read<VerifyCodeViewModel>().verifyCode(
                        //   arg,
                        //   otpController.text,
                        // );
                        Navigator.pushNamed(
                          context,
                          PagesRoute.changePassword,
                          arguments: {
                            "code": otpController.text,
                            "loginResponse": state.loginResponse,
                          },
                        );
                      }
                    },
                    child: state.requestState == RequestState.loading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            tr.verify,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              fontFamily: AppConstants.textFamily,
                            ),
                          ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
