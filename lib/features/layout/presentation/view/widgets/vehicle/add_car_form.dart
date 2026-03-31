import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/features/layout/presentation/view/widgets/vehicle/plate_widget.dart';

import '../../../../../../core/service/localization_service.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_radius.dart';
import '../../../../../../core/utils/app_spacing.dart';
import '../../../../../../core/utils/app_text_style.dart';
import '../../../../../../core/widget/app_success_dialog.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../data/model/car_model.dart';
import '../../../manager/vehicles_cubit/vehicle_view_model.dart';

class AddCarForm extends StatefulWidget {
  final CarModel? carToEdit;

  const AddCarForm({super.key, this.carToEdit});

  @override
  State<AddCarForm> createState() => _AddCarFormState();
}

class _AddCarFormState extends State<AddCarForm> {
  late String selectedType;
  late String selectedSize;
  late TextEditingController firstCtrl;
  late TextEditingController secondCtrl;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final l10n = AppLocalizations.of(context)!;
    selectedType = widget.carToEdit?.carType ?? l10n.publicCar;
    selectedSize = widget.carToEdit?.carSize ?? l10n.sedan;
    firstCtrl = TextEditingController(text: widget.carToEdit?.plateCode ?? "");
    secondCtrl = TextEditingController(
      text: widget.carToEdit?.plateNumber ?? "",
    );
  }

  @override
  void dispose() {
    firstCtrl.dispose();
    secondCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const SizedBox(height: AppSpacing.s20),
          Text(
            l10n.carType,
            style: AppTextStyles.inter400_16.copyWith(
              color: AppColors.scanderyColor,
            ),
          ),
          const SizedBox(height: AppSpacing.s8),
          _buildDropdown([l10n.publicCar, l10n.privateCar], selectedType, (v) {
            setState(() {
              selectedType = v!;
            });
          }),
          const SizedBox(height: AppSpacing.s24),
          PlateWidget(
            carType: selectedType,
            firstController: firstCtrl,
            secondController: secondCtrl,
          ),
          const SizedBox(height: AppSpacing.s24),
          Text(
            l10n.carSize,
            style: AppTextStyles.inter400_16.copyWith(
              color: AppColors.scanderyColor,
              fontSize: 18
            ),
          ),
          const SizedBox(height: AppSpacing.s8),
          _buildDropdown([l10n.sedan, "SUV", "تكسي"], selectedSize, (v) {
            setState(() {
              selectedSize = v!;
            });
          }),
          const SizedBox(height: AppSpacing.s32),
          Center(
            child: ElevatedButton.icon(
              onPressed: _saveCar,
              icon: const Icon(
                Icons.directions_car,
                color: AppColors.scanderyColor,
              ),
              label: Text(
                l10n.addCar,
                style: AppTextStyles.inter500_16.copyWith(
                  color: AppColors.scanderyColor,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blueColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.r32),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s32,
                  vertical: AppSpacing.s12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(
    List<String> items,
    String value,
    void Function(String?) onChanged,
  ) {
    var localeProvider = context.watch<LocaleProvider>();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(AppRadius.r8),
        border: Border.all(color: AppColors.greyColor.withOpacity(0.3)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
      child: DropdownButtonHideUnderline(
        child: Directionality(
          textDirection: localeProvider.locale == Locale("ar")
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            dropdownColor: AppColors.whiteColor,
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.primaryColor,
            ),
            items: items.map((item) {
              return DropdownMenuItem(
                alignment: localeProvider.locale == Locale("ar")
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                value: item,
                child: Text(
                  item,
                  style: AppTextStyles.inter500_14.copyWith(
                    color: AppColors.blackColor,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  void _saveCar() {
    final l10n = AppLocalizations.of(context)!;
    if (firstCtrl.text.isEmpty || secondCtrl.text.isEmpty) {
      // Basic validation
      return;
    }

    final newCar = CarModel(
      id:
          widget.carToEdit?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      plateCode: firstCtrl.text,
      plateNumber: secondCtrl.text,
      carType: selectedType,
      carSize: selectedSize,
    );

    context.read<CarsCubit>().saveCar(newCar);
    showAppSuccessDialog(context, message: l10n.savedSuccessfully);
  }
}
