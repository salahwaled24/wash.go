import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
        title: Image.asset(ImageAssets.washLogo, height: 25.h),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.s16.w),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(AppRadius.r16.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.greyColor.withOpacity(0.1),
                blurRadius: 4.r,
                offset: Offset(0, 4.h),
              ),
            ],
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // IMAGE
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.r16.r),
                    topRight: Radius.circular(AppRadius.r16.r),
                  ),
                  border: Border(
                    top: BorderSide(color: AppColors.primaryColor, width: 2.w),
                    left: BorderSide(color: AppColors.primaryColor, width: 2.w),
                    right: BorderSide(
                      color: AppColors.primaryColor,
                      width: 2.w,
                    ),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.r16.r),
                    topRight: Radius.circular(AppRadius.r16.r),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: subscription.displayImage,
                    height: size.height * 0.23,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) => Container(
                      height: size.height * 0.23,
                      color: AppColors.greyColor.withOpacity(0.2),
                      child: const Icon(Icons.error),
                    ),
                  ),
                ),
              ),

              // CONTENT
              Padding(
                padding: EdgeInsets.all(AppSpacing.s16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      subscription.displayTitle,
                      textAlign: TextAlign.end,
                      style: AppTextStyles.inter400_16.copyWith(
                        color: AppColors.scanderyColor,
                      ),
                    ),

                    SizedBox(height: AppSpacing.s8.h),

                    Text(
                      subscription.displayDescription,
                      textAlign: TextAlign.end,
                      style: AppTextStyles.inter400_14.copyWith(
                        color: AppColors.greyColor,
                      ),
                    ),

                    SizedBox(height: AppSpacing.s24.h),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${localizations.price} ${subscription.displayPrice}',
                          style: AppTextStyles.inter400_16.copyWith(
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
                              size: 20.sp,
                            );
                          }),
                        ),
                      ],
                    ),

                    SizedBox(height: AppSpacing.s24.h),

                    // PACKAGE INFO
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 6.h),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(24.r),
                              border: Border.all(
                                color: AppColors.primaryColor,
                                width: 1.w,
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

                                SizedBox(width: 8.w),

                                Icon(
                                  Icons.calendar_month_outlined,
                                  size: 16.sp,
                                  color: AppColors.primaryColor,
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(width: 2.w),

                        Expanded(
                          flex: 6,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 6.h,
                              horizontal: 2.w,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(24.r),
                              border: Border.all(
                                color: AppColors.primaryColor,
                                width: 1.w,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '${subscription.remainingWashes} ${localizations.wash}',
                                  style: AppTextStyles.inter400_12.copyWith(
                                    color: AppColors.blueColor,
                                  ),
                                ),

                                SizedBox(width: 4.w),

                                Text(
                                  localizations.numberOfWashesInThePackage,
                                  style: AppTextStyles.inter400_12.copyWith(
                                    color: AppColors.scanderyColor,
                                  ),
                                ),

                                SizedBox(width: 4.w),

                                Image.asset(IconAssets.seatIcon),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: AppSpacing.s20.h),

                    // BUTTON
                    Align(
                      alignment: Alignment.center,
                      child: ElevatedButton(
                        onPressed: () {
                          if (getIt.get<SessionManager>().isGuest) {
                            Navigator.pushNamed(context, PagesRoute.signIn);
                            return;
                          }
                          context.read<CartCubit>().addToCart(
                            subscription,
                            context,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.scanderyColor,
                          padding: EdgeInsets.symmetric(
                            vertical: AppSpacing.s4.h,
                            horizontal: AppSpacing.s40.w,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppRadius.r24.r,
                            ),
                          ),
                        ),
                        child: Text(
                          localizations.subscribeNow,
                          style: AppTextStyles.inter400_16.copyWith(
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
