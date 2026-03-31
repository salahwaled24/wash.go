import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract class AppShadows {
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: AppColors.greyColor.withOpacity(0.08),
      blurRadius: 15,
      offset: const Offset(0, 6),
    ),
  ];
}
