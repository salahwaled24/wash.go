import 'package:flutter/material.dart';
import 'package:user_wash_go/core/utils/app_assets.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_style.dart';

class BottomNavBarWidget extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBarWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;

    final double barHeight = size.height * 0.065;

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.only(bottom: 8, top: 12),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: barHeight,
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.18),
                borderRadius: BorderRadius.circular(barHeight / 2),
              ),
            ),

            SizedBox(
              height: barHeight * 1.2,
              child: Row(
                children: [
                  Expanded(
                    child: _buildNavItem(
                      context: context,
                      icon: ImageIcon(
                        const AssetImage(IconAssets.trolleyIcon),
                        color: currentIndex == 0
                            ? AppColors.scanderyColor
                            : AppColors.primaryColor,
                      ),
                      label: localizations.myVehicles,
                      index: 0,
                    ),
                  ),

                  Expanded(
                    child: _buildNavItem(
                      context: context,
                      icon: ImageIcon(
                        const AssetImage(IconAssets.subscribeIcon),
                        color: currentIndex == 1
                            ? AppColors.scanderyColor
                            : AppColors.primaryColor,
                      ),
                      label: localizations.subscriptionsTab,
                      index: 1,
                    ),
                  ),
                  Expanded(
                    child: _buildNavItem(
                      context: context,
                      icon: ImageIcon(
                        const AssetImage(IconAssets.homeIcon),
                        color: currentIndex == 2
                            ? AppColors.scanderyColor
                            : AppColors.primaryColor,
                      ),
                      label: localizations.home,
                      index: 2,
                    ),
                  ),
                  Expanded(
                    child: _buildNavItem(
                      context: context,
                      icon: ImageIcon(
                        const AssetImage(IconAssets.carWheel),
                        color: currentIndex == 3
                            ? AppColors.scanderyColor
                            : AppColors.primaryColor,
                      ),
                      label: localizations.myVehicles,
                      index: 3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required Widget icon,
    required String label,
    required int index,
  }) {
    final bool isSelected = currentIndex == index;
    final width = MediaQuery.of(context).size.width / 3;

    final iconSize = width * 0.16;
    final circleSize = width * 0.35;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (isSelected) ...[
            Container(
              width: circleSize,
              height: circleSize,
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.6),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.whiteColor,
                  width: circleSize * 0.08,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryColor.withOpacity(0.3),
                    blurRadius: circleSize * 0.25,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Center(
                child: SizedBox(
                  width: iconSize,
                  height: iconSize,
                  child: icon,
                ),
              ),
            ),
            SizedBox(height: width * 0.02),
            Text(
              label,
              style: AppTextStyles.inter500_13.copyWith(
                color: AppColors.primaryColor,
                height: 1.2,
              ),
            ),
            SizedBox(height: width * 0.04),
          ] else ...[
            SizedBox(
              width: iconSize,
              height: iconSize,
              child: icon,
            ),
            SizedBox(height: width * 0.16),
          ],
        ],
      ),
    );
  }
}