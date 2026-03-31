import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../../core/utils/app_colors.dart';

class CustomPinCodeField extends StatelessWidget {
  final TextEditingController controller;
  const CustomPinCodeField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: PinCodeTextField(
        appContext: context,
        length: 4,
        keyboardType: TextInputType.number,
        autoFocus: true,
        animationType: AnimationType.fade,
        enableActiveFill: true,
        controller: controller,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        textStyle: const TextStyle(
          fontSize: 16,
          color: AppColors.blackColor,
          fontWeight: FontWeight.w600,
        ),
        pinTheme: PinTheme(
          shape: PinCodeFieldShape.box,
          borderRadius: BorderRadius.circular(12),
          fieldHeight: 55,
          fieldWidth: 55,
          activeFillColor: Colors.white,
          selectedFillColor: Colors.white,
          inactiveFillColor: Colors.white,
          activeColor: const Color(0xFFEAEAEA),
          selectedColor: AppColors.primaryColor.withOpacity(.4),
          inactiveColor: Colors.grey.withOpacity(.1),
        ),
        boxShadows: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
        onChanged: (value) {},
      ),
    );

  }
}
