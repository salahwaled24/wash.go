import 'package:flutter/material.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';

import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_text_style.dart';


class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  int _selectedValue = 0;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() => _selectedValue = 0);
                },
                child: Text(
                  localizations.reset,
                  style: AppTextStyles.inter500_16.copyWith(
                    color: AppColors.scanderyColor,
                  ),
                ),
              ),
              Text(
                localizations.filter,
                style: AppTextStyles.inter500_16.copyWith(
                  color: AppColors.scanderyColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildOption(
            title: localizations.topRated,
            value: 0,
          ),
          _buildOption(
            title: localizations.highestPrice,
            value: 1,
          ),
          _buildOption(
            title: localizations.lowestPrice,
            value: 2,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildOption({required String title, required int value}) {
    final isSelected = _selectedValue == value;
    return InkWell(
      onTap: () => setState(() => _selectedValue = value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [

            Text(
              title,
              style: AppTextStyles.inter500_16.copyWith(
                color:  AppColors.primaryColor ,
              ),
            ),
            SizedBox(
              width: 8,
            ),
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primaryColor : AppColors.greyColor,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                child: Container(
                  width: 15,
                  height: 15,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
