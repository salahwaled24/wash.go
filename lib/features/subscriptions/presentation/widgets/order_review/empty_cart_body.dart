import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_style.dart';
import '../../../../../l10n/app_localizations.dart';

class EmptyCartBody extends StatelessWidget {
  const EmptyCartBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80.sp, // 👈 بدل 80
            color: AppColors.greyColor.withOpacity(0.5),
          ),
          SizedBox(height: 16.h), // 👈 بدل const SizedBox
          Text(
            AppLocalizations.of(context)!.emptyCart,
            style: AppTextStyles.inter500_18.copyWith(
              // لو عايز تزود كمان:
              // fontSize: 18.sp,
              color: AppColors.greyColor,
            ),
          ),
        ],
      ),
    );
  }
}
