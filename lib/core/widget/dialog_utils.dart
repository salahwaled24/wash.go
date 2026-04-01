import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../service/localization_service.dart';
import '../utils/app_colors.dart';

class DialogUtils {
  static showLoading({required BuildContext context, required String message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 50,
          ),
          content: Row(
            children: [
              CircularProgressIndicator(color: AppColors.primaryColor),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  message,
                  style: const TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static hideLoading(BuildContext context) {
    Navigator.pop(context);
  }

  static showMessage({
    required BuildContext context,
    required String message,
    required Locale locale,
    String title = "",
    String? postActionName,
    void Function()? postAction,
    String? negativeActionName,
    void Function()? negativeAction,
  }) {

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        List<Widget> actions = [];

        if (postActionName != null) {
          actions.add(
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                postAction?.call();
              },
              child: Text(
                postActionName,
                style: TextStyle(color: AppColors.primaryColor),
              ),
            ),
          );
        }

        if (negativeActionName != null) {
          actions.add(
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                negativeAction?.call();
              },
              child: Text(
                negativeActionName,
                style: TextStyle(color: AppColors.primaryColor),
              ),
            ),
          );
        }

        return Directionality(
          textDirection: locale == const Locale("ar")
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: AlertDialog(
            backgroundColor: AppColors.whiteColor,

            content: Text(message, style: TextStyle(
              color: AppColors.blackColor,
            ),),
            title: Text(title),
            actions: actions,
          ),
        );
      },
    );
  }

}
