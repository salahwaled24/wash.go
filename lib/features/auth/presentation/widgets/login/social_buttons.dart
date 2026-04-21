import 'package:flutter/material.dart';
import '../../../../../core/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SocialIconButton extends StatelessWidget {
  final IconData icon;

  const SocialIconButton({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.w,
      height: 44.h,
      decoration: const BoxDecoration(
        color: AppColors.blueColor,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(icon, color: Colors.white, size: 28.sp),
    );
  }
}

class SocialIconText extends StatelessWidget {
  final String text;

  const SocialIconText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.w,
      height: 44.h,
      decoration: const BoxDecoration(
        color: AppColors.blueColor,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 26.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
