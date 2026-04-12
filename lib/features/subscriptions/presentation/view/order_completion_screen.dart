import 'package:flutter/material.dart';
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
        appBar:   AppBar(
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
                    fontSize: 21,
                  ),
                ),
              ],
            ),
          ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.s16),
          child: Column(
            children: [
              Row(
                children: [
                  const Expanded(
                    child: InfoChipWidget(
                      label: "Riyadh, Okaz.3092",
                      icon: Icons.location_on,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  const Expanded(
                    child: InfoChipWidget(
                      label: "1 sep - 12pm",
                      icon: Icons.calendar_month_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s24),
              Directionality(
                textDirection: TextDirection.rtl,
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.s16),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(AppRadius.r8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              localizations.services,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: AppColors.scanderyColor,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              localizations.vehicles,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: AppColors.scanderyColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              localizations.price,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: AppColors.scanderyColor,
                              ),
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.s16),
                      _buildInvoiceItem(
                        subscription.displayTitle,
                        "ك ن ر - 333", // Simplified for now
                        subscription.displayPrice.toString(),
                      ),
                      const SizedBox(height: AppSpacing.s16),
                      Divider(
                        color: AppColors.primaryColor,
                        thickness: 2,

                        height: 2,
                      ),
                      const SizedBox(height: AppSpacing.s16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                localizations.total,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.scanderyColor,
                                ),
                              ),
                              Text(
                                localizations.vat,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.scanderyColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 32),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "15",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.scanderyColor,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "15",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.scanderyColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.s24),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(AppRadius.r8),
                ),
                child: AppTextFormField(
                  hintText: localizations.writeYourNotesHere,
                  minLines: 4,
                ),
              ),
              const SizedBox(height: AppSpacing.s40),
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
                      borderRadius: BorderRadius.circular(AppRadius.r24),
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInvoiceItem(String service, String vehicle, String price) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              service,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.primaryColor,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              vehicle,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.primaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              price,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.primaryColor,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
