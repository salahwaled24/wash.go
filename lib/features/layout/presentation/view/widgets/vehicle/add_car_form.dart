import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/core/service/localization_heleper.dart';
import 'package:user_wash_go/features/layout/presentation/view/widgets/vehicle/plate_widget.dart';

import '../../../../../../core/common/request_state.dart';
import '../../../../../../core/service/localization_service.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_radius.dart';
import '../../../../../../core/utils/app_spacing.dart';
import '../../../../../../core/utils/app_text_style.dart';
import '../../../../../../core/widget/app_success_dialog.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../data/model/add_vehicle_request.dart';
import '../../../../data/model/update_vehicle_request.dart';
import '../../../manager/vehicles_cubit/vehicles_cubit.dart';
import '../../../manager/vehicles_cubit/vehicles_state.dart';

class AddCarForm extends StatefulWidget {
  const AddCarForm({super.key});

  @override
  State<AddCarForm> createState() => _AddCarFormState();
}

class _AddCarFormState extends State<AddCarForm> {
  late String selectedType;
  late String selectedSize;
  late TextEditingController firstCtrl;
  late TextEditingController secondCtrl;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<VehiclesCubit>();
    final vehicle = cubit.state.vehicleToEdit;

    firstCtrl = TextEditingController(text: vehicle?.wordAR ?? "");
    secondCtrl = TextEditingController(text: vehicle?.numberAR ?? "");
    selectedSize = "سيدان";
    if (vehicle?.carSizeId == 2) selectedSize = "SUV";
    if (vehicle?.carSizeId == 3) selectedSize = "تكسي";

    selectedType = "عامة";
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<VehiclesCubit>();
    final vehicle = cubit.state.vehicleToEdit;

    if (vehicle == null) {
      selectedType = l10n.publicCar;
      selectedSize = l10n.sedan;
    } else {
      selectedType = l10n.publicCar;

      if (vehicle.carSizeId == 2) {
        selectedSize = "SUV";
      } else if (vehicle.carSizeId == 3) {
        selectedSize = "تكسي";
      } else {
        selectedSize = l10n.sedan;
      }
    }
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
    final vehicleToEdit = context.select(
      (VehiclesCubit cubit) => cubit.state.vehicleToEdit,
    );
    final isEdit = vehicleToEdit != null;

    return Scaffold(
      backgroundColor: AppColors.semiWhiteColor,
      appBar:AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        actions: const [SizedBox()],
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.scanderyColor,
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              context.l10n.vehicles,
              style: AppTextStyles.inter400_16.copyWith(
                color: AppColors.scanderyColor,
                fontSize: 21,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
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
            _buildDropdown([l10n.publicCar, l10n.privateCar], selectedType, (
              v,
            ) {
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
                fontSize: 18,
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
              child: BlocBuilder<VehiclesCubit, VehiclesState>(
                builder: (context, state) {
                  final isLoading = state.status == RequestState.loading;
                  return ElevatedButton.icon(
                    onPressed: isLoading ? null : _saveCar,
                    icon: isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(
                            Icons.directions_car,
                            color: AppColors.scanderyColor,
                          ),
                    label: Text(
                      isEdit ? l10n.editCar : l10n.addCar,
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
                  );
                },
              ),
            ),
          ],
        ),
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

  Future<void> _saveCar() async {
    FocusScope.of(context).unfocus();
    final cubit = context.read<VehiclesCubit>();
    final vehicleToEdit = cubit.state.vehicleToEdit;

    if (firstCtrl.text.isEmpty || secondCtrl.text.isEmpty) {
      return;
    }

    int sizeId = 1;
    if (selectedSize == "SUV") sizeId = 2;
    if (selectedSize == "تكسي") sizeId = 3;

    final arToEnglishMap = {
      'ا': 'A',
      'أ': 'A',
      'إ': 'A',
      'آ': 'A',
      'ب': 'B',
      'ت': 'T',
      'ث': 'TH',
      'ج': 'J',
      'ح': 'H',
      'خ': 'KH',
      'د': 'D',
      'ذ': 'Z',
      'ر': 'R',
      'ز': 'Z',
      'س': 'S',
      'ش': 'SH',
      'ص': 'S',
      'ض': 'D',
      'ط': 'T',
      'ظ': 'Z',
      'ع': 'E',
      'غ': 'GH',
      'ف': 'F',
      'ق': 'K',
      'ك': 'K',
      'ل': 'L',
      'م': 'M',
      'ن': 'N',
      'ه': 'H',
      'و': 'W',
      'ي': 'Y',
      'ى': 'Y',
    };

    String englishWord = '';
    for (int i = 0; i < firstCtrl.text.length; i++) {
      String char = firstCtrl.text[i];
      englishWord += arToEnglishMap[char] ?? char;
    }

    if (vehicleToEdit != null) {
      final request = UpdateVehicleRequest(
        id: vehicleToEdit.id!,
        carSizeId: sizeId,
        numberAR: secondCtrl.text,
        numberEN: secondCtrl.text,
        wordAR: firstCtrl.text,
        wordEN: englishWord,
      );
      await cubit.updateVehicle(request);
    } else {
      final request = AddVehicleRequest(
        carSizeId: sizeId,
        numberAR: secondCtrl.text,
        numberEN: secondCtrl.text,
        wordAR: firstCtrl.text,
        wordEN: englishWord,
      );
      await cubit.addVehicle(request);
    }

    if (!mounted) return;
    if (cubit.state.errorMessage == null) {
      Navigator.of(context).pop();
    }
  }
}
