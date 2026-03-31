import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/utils/app_spacing.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_style.dart';

import '../../manager/vehicles_cubit/vehicel_state.dart';
import '../../manager/vehicles_cubit/vehicle_view_model.dart';
import '../widgets/vehicle/add_car_form.dart';
import '../widgets/vehicle/car_list.dart';
import '../widgets/vehicle/empty_state.dart';

class VehiclesTab extends StatelessWidget {
  const VehiclesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CarsCubit()..fetchCars(),
      child: BlocBuilder<CarsCubit, CarsState>(
        builder: (context, state) {
          if (state is CarsEmptyState) {
            return const EmptyStateWidget();
          } else if (state is CarsAddState) {
            return AddCarForm(carToEdit: state.editCar);
          } else if (state is CarsListLoadedState ||
              state is CarActionSuccessState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.s20,
                    vertical: AppSpacing.s12,
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.vehicles,
                    style: AppTextStyles.inter400_16.copyWith(
                      color: AppColors.scanderyColor,
                    ),
                  ),
                ),
                Expanded(child: CarListWidget(cars: state.currentCars)),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      context.read<CarsCubit>().showAddCarForm();
                    },
                    icon: const Icon(
                      Icons.directions_car,
                      color: AppColors.scanderyColor,
                    ),
                    label: Text(
                      AppLocalizations.of(context)!.addCar,
                      style: AppTextStyles.inter500_16.copyWith(
                        color: AppColors.scanderyColor,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blueColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
