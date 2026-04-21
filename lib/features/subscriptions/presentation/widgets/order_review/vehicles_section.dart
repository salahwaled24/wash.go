import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/common/request_state.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_spacing.dart';
import '../../../../../core/utils/app_text_style.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../layout/presentation/manager/vehicles_cubit/vehicles_cubit.dart';
import '../../../../layout/presentation/manager/vehicles_cubit/vehicles_state.dart';
import 'vehicle_plate_chip.dart';

class VehiclesSection extends StatelessWidget {
  final VoidCallback onEditTap;

  const VehiclesSection({super.key, required this.onEditTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VehiclesCubit, VehiclesState>(
      buildWhen: (prev, curr) =>
          prev.vehicles != curr.vehicles ||
          prev.selectedVehicleId != curr.selectedVehicleId ||
          prev.status != curr.status,
      builder: (context, state) {
        if (state.status == RequestState.loading && state.vehicles.isEmpty) {
          return Center(
            child: SizedBox(
              width: 20.w, // 👈 بدل 20
              height: 20.h, // 👈 بدل 20
              child: CircularProgressIndicator(strokeWidth: 2.w),
            ),
          );
        }

        if (state.vehicles.isEmpty) {
          return Text(
            AppLocalizations.of(context)!.noVehiclesFound,
            style: AppTextStyles.inter400_14.copyWith(
              // optional:
              // fontSize: 14.sp,
              color: AppColors.greyColor,
            ),
          );
        }

        final selectedExists =
            state.selectedVehicleId != null &&
            state.vehicles.any((v) => v.id == state.selectedVehicleId);
        final effectiveSelectedId = selectedExists
            ? state.selectedVehicleId
            : state.vehicles.first.id;

        return Row(
          children: [
            InkWell(
              onTap: onEditTap,
              child: Icon(
                Icons.edit,
                color: AppColors.scanderyColor,
                size: 20.sp,
              ),
            ),

            SizedBox(width: AppSpacing.s16.w),

            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: state.vehicles.map((vehicle) {
                    final isSelected = vehicle.id == effectiveSelectedId;

                    return Padding(
                      padding: EdgeInsets.only(left: AppSpacing.s8.w),
                      child: VehiclePlateChip(
                        plate: "${vehicle.wordAR} - ${vehicle.numberAR}",
                        color: isSelected
                            ? AppColors.primaryColor
                            : AppColors.whiteColor,
                        onTap: () {
                          if (vehicle.id != null) {
                            context.read<VehiclesCubit>().selectVehicle(
                              vehicle.id!,
                            );
                          }
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
