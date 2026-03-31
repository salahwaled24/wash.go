import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../../../core/service/localization_service.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_text_style.dart';


class PackageCardWidget extends StatelessWidget {
  const PackageCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    var  size=MediaQuery.of(context).size;
    final localeProvider = context.watch<LocaleProvider>();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.greyColor.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: size.height*.12,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              image: DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1552930294-6b595f4c2974?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizations.awesomeWashPackage,
                  style: AppTextStyles.inter400_16.copyWith(
                    color: AppColors.scanderyColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  localizations.packageDescriptionPlaceholder,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.inter400_14.copyWith(
                    color: AppColors.greyColor,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${localizations.price} 100',
                      style: AppTextStyles.inter400_16.copyWith(
                        color: AppColors.primaryColor
                      )
                    ),

                    Row(
                      textDirection: localeProvider.locale == Locale("ar")
                          ? TextDirection.ltr
                          : TextDirection.rtl,
                      children: List.generate(5, (index) {
                        return Icon(
                          index < 4 ? Icons.star : Icons.star_border,
                          color: AppColors.primaryColor,
                          size: 18,
                        );
                      }),
                    ),

                    /// 💰 Price
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
