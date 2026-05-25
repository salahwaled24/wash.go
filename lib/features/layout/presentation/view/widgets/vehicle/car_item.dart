import 'package:flutter/material.dart';
import 'package:user_wash_go/core/utils/app_text_style.dart';
import '../../../../../../core/routes/pages_route.dart';
import '../../../../../../core/service/localization_service.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_radius.dart';
import '../../../../../../core/utils/app_spacing.dart';
import '../../../../../../core/widget/custom_dialog.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../data/model/vehicle_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../manager/vehicles_cubit/vehicles_cubit.dart';
import '../../../manager/vehicles_cubit/vehicles_state.dart';

class CarItemWidget extends StatelessWidget {
  final VehicleModel car;

  const CarItemWidget({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final numberStr = car.numberAR ?? "";
    final wordAR = car.wordAR ?? "";
    final wordEN = car.wordEN ?? "";
    var localeProvider = context.watch<LocaleProvider>();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.s12,
      ),
      margin: const EdgeInsets.only(bottom: AppSpacing.s12),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(AppRadius.r12),
        boxShadow: [
          BoxShadow(
            color: AppColors.greyColor.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              context.read<VehiclesCubit>().showUpdateForm(car);
              Navigator.pushNamed(context, PagesRoute.addVehicle);
            },
            child: const Icon(Icons.edit, color: AppColors.scanderyColor),
          ),
          const SizedBox(width: AppSpacing.s12),
          BlocSelector<VehiclesCubit, VehiclesState, bool>(
            selector: (state) =>
                state.deletingVehicleId != null &&
                state.deletingVehicleId == car.id,
            builder: (context, isDeleting) {
              return isDeleting
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.scanderyColor,
                      ),
                    )
                  : GestureDetector(
                      onTap: () => showAppConfirmDialog(
                        context,
                        message: AppLocalizations.of(context)!.deleteCar,
                        onConfirm: () {
                          context.read<VehiclesCubit>().deleteVehicle(
                            car.id ?? 0,
                          );
                        },
                      ),
                      child: const Icon(
                        Icons.delete,
                        color: AppColors.scanderyColor,
                      ),
                    );
            },
          ),
          const Spacer(),
          Text(
            "$numberStr  $wordAR  $wordEN",
            textDirection: localeProvider.locale == Locale("ar")
                ? TextDirection.rtl
                : TextDirection.ltr,
            style: AppTextStyles.inter400_16.copyWith(
              color: const Color(0xFF92A3C4),
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
