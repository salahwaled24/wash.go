import 'package:flutter/material.dart';
import 'package:user_wash_go/core/utils/app_text_style.dart';
import 'package:user_wash_go/core/widget/app_text_form_field.dart';
import 'package:user_wash_go/features/layout/presentation/view/widgets/vehicle/plate_widget.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_radius.dart';
import '../../../../../../core/utils/app_spacing.dart';
import '../../../../../../core/widget/custom_dialog.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../data/model/car_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../manager/vehicles_cubit/vehicle_view_model.dart';

class CarItemWidget extends StatelessWidget {
  final CarModel car;

  const CarItemWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final firstCtrl = TextEditingController(text: car.plateCode);
    final secondCtrl = TextEditingController(text: car.plateNumber);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.s12,
      ),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(AppRadius.r12),
        boxShadow: [
          BoxShadow(
            color: AppColors.greyColor.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              context.read<CarsCubit>().showAddCarForm(carToEdit: car);
            },
            child: const Icon(Icons.edit, color: AppColors.scanderyColor),
          ),
          SizedBox(width: AppSpacing.s8),
          GestureDetector(
            onTap: () => showAppConfirmDialog(
              context,
              message: AppLocalizations.of(context)!.deleteCar,
              onConfirm: () {
                context.read<CarsCubit>().deleteCar(car.id);
              },
            ),
            child: const Icon(Icons.delete, color: AppColors.scanderyColor),
          ),
          Expanded(child: const SizedBox(width: AppSpacing.s16)),
          Text(
            firstCtrl.text,
            style: AppTextStyles.inter400_16.copyWith(
              color: AppColors.greyColor,
              fontSize: 20,
            ),
          ),
          const SizedBox(width: AppSpacing.s8),
          Text(
            secondCtrl.text,
            style: AppTextStyles.inter400_16.copyWith(
              color: AppColors.greyColor,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
