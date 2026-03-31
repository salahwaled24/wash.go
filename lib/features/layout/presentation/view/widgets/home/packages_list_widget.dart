import 'package:flutter/material.dart';
import 'package:user_wash_go/core/utils/app_assets.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_text_style.dart';
import 'filter_bottom_sheet.dart';
import 'package_card_widget.dart';

class PackagesListWidget extends StatelessWidget {
  const PackagesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                localizations.packages,
                style: AppTextStyles.inter600_18.copyWith(
                  color: AppColors.scanderyColor,
                ),
              ),
              InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.transparent,
                    builder: (context) => const FilterBottomSheet(),
                  );
                },
                child: ImageIcon(
                  AssetImage(IconAssets.filterIcon),
                  color: AppColors.scanderyColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4, // dummy data
            itemBuilder: (context, index) {
              return const PackageCardWidget();
            },
          ),
        ],
      ),
    );
  }
}
