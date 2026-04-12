import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:user_wash_go/core/utils/app_assets.dart';
import 'package:user_wash_go/core/utils/app_colors.dart';
import 'package:user_wash_go/core/utils/app_radius.dart';
import 'package:user_wash_go/core/utils/app_spacing.dart';
import 'package:user_wash_go/core/utils/app_text_style.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';
import '../../../../core/routes/pages_route.dart';
import '../../../../core/di/injectable_initializer.dart';
import '../../../../core/session/session_manager.dart';
import '../../../layout/data/model/subscription_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/manager/cart_cubit/cart_cubit.dart';

class PackageDetailsScreen extends StatelessWidget {
  final SubscriptionModel subscription;

  const PackageDetailsScreen({super.key, required this.subscription});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    var size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.semiWhiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.scanderyColor,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset(ImageAssets.washLogo, height: 25),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.s16),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(AppRadius.r16),
            boxShadow: [
              BoxShadow(
                color: AppColors.greyColor.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.r16),
                    topRight: Radius.circular(AppRadius.r16),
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
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.r16),
                    topRight: Radius.circular(AppRadius.r16),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: subscription.displayImage,
                    height: size.height * 0.23,
                    width: double.infinity,
                    fit: BoxFit.cover,

                    errorWidget: (context, url, error) => Container(
                      height: size.height * 0.25,
                      color: AppColors.greyColor.withOpacity(0.2),
                      child: const Icon(Icons.error),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.s16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      subscription.displayTitle,
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.scanderyColor,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    Text(
                      subscription.displayDescription,
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.greyColor,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${localizations.price} ${subscription.displayPrice}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.scanderyColor,
                          ),
                        ),
                        Row(
                          children: List.generate(5, (index) {
                            return Icon(
                              index < subscription.displayRating
                                  ? Icons.star
                                  : Icons.star_border,
                              color: AppColors.primaryColor,
                              size: 20,
                            );
                          }),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s24),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: AppColors.primaryColor,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  localizations.monthlyPackage,
                                  style: AppTextStyles.inter400_12.copyWith(
                                    color: AppColors.scanderyColor,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(
                                  Icons.calendar_month_outlined,
                                  size: 16,
                                  color: AppColors.primaryColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 2),
                        Expanded(
                          flex: 6,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: AppColors.primaryColor,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '${subscription.remainingWashes}  ${localizations.wash}',
                                  textDirection: TextDirection.rtl,
                                  style: AppTextStyles.inter400_12.copyWith(
                                    color: AppColors.blueColor,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  localizations.numberOfWashesInThePackage,
                                  style: AppTextStyles.inter400_12.copyWith(
                                    color: AppColors.scanderyColor,
                                  ),
                                ),

                                const SizedBox(width: 4),
                                Image.asset(IconAssets.seatIcon),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s20),
                    Align(
                      alignment: Alignment.center,
                      child: ElevatedButton(
                        onPressed: () {
                          if (getIt.get<SessionManager>().isGuest) {
                            Navigator.pushNamed(context, PagesRoute.signIn);
                            return;
                          }
                          context.read<CartCubit>().addToCart(subscription, context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.scanderyColor,
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.s4,
                            horizontal: AppSpacing.s40,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppRadius.r24),
                          ),
                        ),
                        child: Text(
                          localizations.subscribeNow,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.whiteColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
