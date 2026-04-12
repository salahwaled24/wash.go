import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/features/layout/presentation/view/widgets/vehicle/custom_add_car_button.dart';
import '../../../../../../core/routes/pages_route.dart';

import '../../../../../../core/utils/app_assets.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_radius.dart';
import '../../../../../../core/utils/app_spacing.dart';
import '../../../../../../core/utils/app_text_style.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../manager/vehicles_cubit/vehicles_cubit.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: size.height * .28),
          Image.asset(IconAssets.crossIcon, scale: 1.4),
          const SizedBox(height: AppSpacing.s24),
          Text(
            AppLocalizations.of(context)!.noCars,
            style: AppTextStyles.inter400_16.copyWith(
              color: AppColors.greyColor,
              fontSize: 20,
            ),
          ),
          Expanded(child: const SizedBox(height: AppSpacing.s32)),
          CustomAddCarButton(onPressed: () {
            context.read<VehiclesCubit>().showAddVehicleForm();
            Navigator.pushNamed(context, PagesRoute.addVehicle);
          }),
          SizedBox(height: size.height * .02),
        ],
      ),
    );
  }
}
