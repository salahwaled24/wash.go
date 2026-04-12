import 'package:flutter/material.dart';
import '../../../../../core/utils/app_assets.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/constant_manager.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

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
