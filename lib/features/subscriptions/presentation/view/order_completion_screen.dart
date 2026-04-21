import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:user_wash_go/core/utils/app_colors.dart';
import 'package:user_wash_go/core/utils/app_radius.dart';
import 'package:user_wash_go/core/utils/app_spacing.dart';
import 'package:user_wash_go/core/utils/app_text_style.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';
import 'package:user_wash_go/features/layout/data/model/subscription_model.dart';

import '../../../../core/routes/pages_route.dart';
import '../../../../core/widget/app_text_form_field.dart';
import '../../../../core/widget/info_chip_widget.dart';

class OrderCompletionScreen extends StatelessWidget {
  final SubscriptionModel subscription;

  const OrderCompletionScreen({super.key, required this.subscription});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.semiWhiteColor,

        appBar: AppBar(
          backgroundColor: AppColors.whiteColor,
          elevation: 0,
          leading: InkWell(
            onTap: () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back_ios,
              color: AppColors.scanderyColor,
            ),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                localizations.orderCompletion,
                style: AppTextStyles.inter400_16.copyWith(
                  color: AppColors.scanderyColor,
                  fontSize: 21.sp,
                ),
              ),
            ],
          ),
        ),

        body: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.s16.w),
          child: Column(
            children: [
              /// TOP INFO
              Row(
                children: [
                  const Expanded(
                    child: InfoChipWidget(
                      label: "Riyadh, Okaz.3092",
                      icon: Icons.location_on,
                    ),
                  ),

                  SizedBox(width: AppSpacing.s12.w),

                  const Expanded(
                    child: InfoChipWidget(
                      label: "1 sep - 12pm",
                      icon: Icons.calendar_month_outlined,
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppSpacing.s24.h),

              /// INVOICE CARD
              Directionality(
                textDirection: TextDirection.rtl,
                child: Container(
                  padding: EdgeInsets.all(AppSpacing.s16.w),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(AppRadius.r8.r),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      /// HEADER
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              localizations.services,
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: AppColors.scanderyColor,
                              ),
                            ),
                          ),

                          Expanded(
                            flex: 2,
                            child: Text(
                              localizations.vehicles,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: AppColors.scanderyColor,
                              ),
                            ),
                          ),

                          Expanded(
                            flex: 1,
                            child: Text(
                              localizations.price,
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: AppColors.scanderyColor,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: AppSpacing.s16.h),

                      _buildInvoiceItem(
                        subscription.displayTitle,
                        "ك ن ر - 333",
                        subscription.displayPrice.toString(),
                      ),

                      SizedBox(height: AppSpacing.s16.h),

                      Divider(
                        color: AppColors.primaryColor,
                        thickness: 2.w,
                        height: 2.h,
                      ),

                      SizedBox(height: AppSpacing.s16.h),

                      /// TOTAL
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                localizations.total,
                                style: TextStyle(fontSize: 14.sp),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                localizations.vat,
                                style: TextStyle(fontSize: 14.sp),
                              ),
                            ],
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text("15", style: TextStyle(fontSize: 14.sp)),
                              SizedBox(height: 8.h),
                              Text("15", style: TextStyle(fontSize: 14.sp)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: AppSpacing.s24.h),

              /// NOTES
              Container(
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(AppRadius.r8.r),
                ),
                child: AppTextFormField(
                  hintText: localizations.writeYourNotesHere,
                  minLines: 4,
                ),
              ),

              SizedBox(height: AppSpacing.s40.h),

              /// BUTTON
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      PagesRoute.layout,
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.scanderyColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.r24.r),
                    ),
                  ),
                  child: Text(
                    localizations.continueButton,
                    style: AppTextStyles.inter400_16.copyWith(
                      color: AppColors.whiteColor,
                    ),
                  ),
                ),
              ),

              SizedBox(height: AppSpacing.s24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInvoiceItem(String service, String vehicle, String price) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              service,
              style: TextStyle(fontSize: 16.sp, color: AppColors.primaryColor),
            ),
          ),

          Expanded(
            flex: 2,
            child: Text(
              vehicle,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16.sp, color: AppColors.primaryColor),
            ),
          ),

          Expanded(
            flex: 1,
            child: Text(
              price,
              textAlign: TextAlign.end,
              style: TextStyle(fontSize: 16.sp, color: AppColors.primaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
