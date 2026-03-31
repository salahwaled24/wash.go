import 'package:flutter/material.dart';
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s4,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.scanderyColor,
                      size: 24,
                    ),
                  ),
                  Text(
                    context.l10n.notifications,
                    style: AppTextStyles.inter400_16.copyWith(
                      color: AppColors.scanderyColor,
                      fontSize: 18,
                    ),
                  ),
                ],
              ), // Spacing below header

              const SizedBox(height: AppSpacing.s24),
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
