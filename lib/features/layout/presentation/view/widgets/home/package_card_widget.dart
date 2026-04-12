import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/routes/pages_route.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../../../core/service/localization_service.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_text_style.dart';
import '../../../../data/model/subscription_model.dart';


class PackageCardWidget extends StatelessWidget {
  final SubscriptionModel subscription;

  const PackageCardWidget({super.key, required this.subscription});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    var  size=MediaQuery.of(context).size;
    final localeProvider = context.watch<LocaleProvider>();

    final imageUrl = subscription.imageUrl;
    final rating = (subscription.rating ?? 0).round().clamp(0, 5);
    final price = subscription.price ?? 0;

    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          PagesRoute.packageDetails,
          arguments: subscription,
        );
      },
      child: Container(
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
                decoration: BoxDecoration
                  (
                 borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  border: Border(
                    top: BorderSide(
                      color: AppColors.primaryColor,
                      width: 2,
                    ),
                    left: BorderSide(
                      color: AppColors.primaryColor,
                      width: 2,
                    ),
                    right: BorderSide(
                      color: AppColors.primaryColor,
                      width: 2,
                    )
                  )
                ),
                child: CachedNetworkImage(
                        imageUrl: imageUrl ?? '',
                        height: size.height * .12,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          height: size.height * .12,
                          color: AppColors.greyColor.withOpacity(0.1),
                          child: const Center(
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          height: size.height * .12,
                          width: double.infinity,
                          color: AppColors.greyColor.withOpacity(0.2),
                          child: const Icon(Icons.image_not_supported_outlined,
                              color: AppColors.greyColor),
                        ),
                      ),
              ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subscription.name ?? localizations.awesomeWashPackage,
                    style: AppTextStyles.inter400_16.copyWith(
                      color: AppColors.scanderyColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subscription.description ?? localizations.packageDescriptionPlaceholder,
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
                        '${localizations.price} ${price.toStringAsFixed(price.truncateToDouble() == price ? 0 : 2)}',
                        style: AppTextStyles.inter400_16.copyWith(
                          color: AppColors.blueColor
                        )
                      ),

                      Row(
                        textDirection: localeProvider.locale == Locale("ar")
                            ? TextDirection.ltr
                            : TextDirection.rtl,
                        children: List.generate(5, (index) {
                          return Icon(
                            index < rating ? Icons.star : Icons.star_border,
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
      ),
    );
  }
}
