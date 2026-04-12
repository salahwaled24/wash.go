import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/utils/app_spacing.dart';
import 'package:user_wash_go/core/widget/app_success_dialog.dart';
import 'package:user_wash_go/l10n/app_localizations.dart';
import '../../../../../core/common/request_state.dart';
import '../../../../../core/routes/pages_route.dart';
import '../../../../../core/di/injectable_initializer.dart';
import '../../../../../core/session/session_manager.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_style.dart';

import '../../manager/vehicles_cubit/vehicles_cubit.dart';
import '../../manager/vehicles_cubit/vehicles_state.dart';
import '../widgets/vehicle/car_list.dart';
import '../widgets/vehicle/empty_state.dart';
import '../widgets/vehicle/add_car_form.dart';

class VehiclesTab extends StatelessWidget {
  const VehiclesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final isGuest = getIt.get<SessionManager>().isGuest;
    if (isGuest) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppLocalizations.of(context)!.login,
              style: AppTextStyles.inter600_18.copyWith(
                color: AppColors.blackColor,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, PagesRoute.signIn);
              },
              child: Text(AppLocalizations.of(context)!.login),
            ),
          ],
        ),
      );
    }
    
    // Removed BlocProvider. Global instance provided at Layout level.
    // fetchInitialVehicles is called in LayoutScreen initState.
    return BlocListener<VehiclesCubit, VehiclesState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.successMessage != current.successMessage,
      listener: (context, state) {
        if (state.errorMessage != null) {
           ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(content: Text(state.errorMessage!), backgroundColor: Colors.red),
           );
           context.read<VehiclesCubit>().clearMessages();
        }
        if (state.successMessage != null) {
          final l10n = AppLocalizations.of(context)!;
           String msg = state.successMessage!;
           if (msg == 'addedSuccessfully') msg = l10n.savedSuccessfully;
           if (msg == 'updatedSuccessfully') msg = l10n.savedSuccessfully;
           if (msg == 'deletedSuccessfully') msg = l10n.savedSuccessfully; 
           
           showAppSuccessDialog(context, message: msg);
           context.read<VehiclesCubit>().clearMessages();
        }
      },
      child: BlocBuilder<VehiclesCubit, VehiclesState>(
        buildWhen: (previous, current) =>
            previous.status != current.status ||
            previous.vehicles != current.vehicles ||
            previous.isAddingCar != current.isAddingCar,
        builder: (context, state) {
          if (state.status == RequestState.loading && state.vehicles.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == RequestState.error && state.vehicles.isEmpty) {
            return Center(child: Text(state.errorMessage ?? "Error occurred"));
          }



          if (state.vehicles.isEmpty) {
            return const EmptyStateWidget();
          }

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
              Expanded(child: CarListWidget(cars: state.vehicles)),
              Padding(
                padding: const EdgeInsets.all(20),
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.read<VehiclesCubit>().showAddVehicleForm();
                    Navigator.pushNamed(context, PagesRoute.addVehicle);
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
        },
      ),
    );
  }
}
