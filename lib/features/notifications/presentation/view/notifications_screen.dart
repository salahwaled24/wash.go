import 'package:flutter/material.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../../../core/service/localization_heleper.dart';
import '../widgets/notification_card.dart';
import '../../domain/entities/notification_entity.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<NotificationEntity> notifications = List.generate(
      5,
      (index) => NotificationEntity(
        title: context.l10n.packageTitle,
        description: context.l10n.description,
      ),
    );

    return Scaffold(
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
              AppLocalizations.of(context)!.notifications,
              style: AppTextStyles.inter400_16.copyWith(
                color: AppColors.scanderyColor,
                fontSize: 21,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
          ),
          child: Column(
            children: [
             const SizedBox(
                height: AppSpacing.s16
              ),
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    return NotificationCard(notification: notifications[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
