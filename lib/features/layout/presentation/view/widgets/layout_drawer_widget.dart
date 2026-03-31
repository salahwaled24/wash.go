import 'package:flutter/material.dart';
import 'package:user_wash_go/core/utils/app_assets.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_style.dart';
import '../../../../../core/routes/pages_route.dart';

class LayoutDrawerWidget extends StatelessWidget {
  const LayoutDrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Drawer(
      backgroundColor: AppColors.whiteColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              Center(
                child: Column(
                  children: [
                    Image.asset(
                      IconAssets.userIcon,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'محمد العبدالله',
                      style: AppTextStyles.inter600_18.copyWith(
                        color: AppColors.scanderyColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 48),
              _buildDrawerItem(
                title: localizations.profile,
                icon: ImageIcon(AssetImage(IconAssets.userIcon),
                color: AppColors.blueColor,),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, PagesRoute.profile);
                },
              ),
              const SizedBox(height: 20),
              _buildDrawerItem(
                title: localizations.contactUs,
                icon: const Icon(Icons.headset_mic_outlined,
                color: AppColors.blueColor,),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, PagesRoute.contactUs);
                },
              ),
              const SizedBox(height: 20),
              _buildDrawerItem(
                title: localizations.termsAndConditions,
                icon: const Icon(Icons.description_outlined,
                color: AppColors.blueColor,),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, PagesRoute.termsAndConditions);
                },
              ),

              const Spacer(),

              InkWell(
                onTap: () => Navigator.pop(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      localizations.logout,
                      style: AppTextStyles.inter500_18.copyWith(
                        color: AppColors.scanderyColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.logout,
                      color: AppColors.blueColor,
                      size: 28,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required String title,
    required Widget icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            title,
            style: AppTextStyles.inter500_18.copyWith(
              color: AppColors.scanderyColor,
            ),
          ),
          const SizedBox(width: 16),
          icon
        ],
      ),
    );
  }
}
