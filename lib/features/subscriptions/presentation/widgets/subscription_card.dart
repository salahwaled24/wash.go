import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_radius.dart';
import '../../../../core/utils/app_shadows.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/routes/pages_route.dart';
import '../../../layout/data/model/subscription_model.dart';
import '../manager/subscriptions_cubit.dart';
import 'build_ratting.dart';
import 'schedule_bottom_sheet.dart';
import 'subscription_info_row.dart';
import 'subscription_footer.dart';
import 'subscription_actions.dart';
import 'subscription_next_appointment.dart';
import '../../../../core/widget/app_success_dialog.dart';
import '../../../../core/service/localization_heleper.dart';

class SubscriptionCard extends StatefulWidget {
  final SubscriptionModel subscription;
  final VoidCallback onRateTap;

  const SubscriptionCard({
    super.key,
    required this.subscription,
    required this.onRateTap,
  });

  @override
  State<SubscriptionCard> createState() => _SubscriptionCardState();
}

class _SubscriptionCardState extends State<SubscriptionCard> {



  void _showScheduleBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ScheduleBottomSheet(
        onContinue: (dateTime) {
          Navigator.pop(context);
          SubscriptionsCubit.get(context).scheduleAppointment(
            widget.subscription.id!,
            dateTime,
          );
          _showSuccessDialog();
        },
      ),
    );
  }

  void _showSuccessDialog() {
    showAppSuccessDialog(
      context,
      message: context.l10n.successMessage,
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final isPrev = widget.subscription.isPrevious;
    var size = MediaQuery.of(context).size;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: const EdgeInsets.only(
            top: AppSpacing.s24, 
            bottom: AppSpacing.s16,
          ),
          padding: const EdgeInsets.all(AppSpacing.s16),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(AppRadius.r24),
            boxShadow: AppShadows.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BuildRatting(subscription: widget.subscription),
              const SizedBox(height: AppSpacing.s16),
              SubscriptionInfoRow(subscription: widget.subscription),
              const SizedBox(height: AppSpacing.s12),
              SubscriptionFooter(isPrevious: isPrev),
              
              if (!isPrev && widget.subscription.nextAppointment != null) ...[
                const SizedBox(height: AppSpacing.s16),
                SubscriptionNextAppointment(datetime: widget.subscription.nextAppointment!),
              ] else ...[
                const SizedBox(height: AppSpacing.s16),
                SubscriptionActions(
                  primaryBtnText: isPrev ? localizations.renewPackage : context.l10n.scheduleAppointment,
                  primaryBtnAction: isPrev ? () {
                    Navigator.pushNamed(
                      context,
                      PagesRoute.packageDetails,
                      arguments: widget.subscription,
                    );
                  } : () => _showScheduleBottomSheet(context),
                  secondaryBtnText: isPrev ? localizations.ratePackage : null,
                  secondaryBtnAction: isPrev ? widget.onRateTap : null,
                ),
              ],
            ],
          ),
        ),
        // Overlapping Image outside the card container
        Positioned(
          top: 0,
          right: AppSpacing.s16,
          child: Container(
            decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.r12,
            ),
                border: Border.all(
                  color: AppColors.primaryColor,
                  width: 2,
                ),),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.r12),
              child: CachedNetworkImage(
                imageUrl: widget.subscription.displayImage,
                width: size.width * 0.32,
                height: size.height * 0.08,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: size.width * 0.32,
                  height: size.height * 0.08,
                  color: AppColors.greyColor.withOpacity(0.2),
                ),
                errorWidget: (context, url, error) => Container(
                  width: size.width * 0.32,
                  height: size.height * 0.08,
                  color: AppColors.greyColor.withOpacity(0.2),
                  child: const Icon(Icons.error),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
