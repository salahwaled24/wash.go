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
import '../../../../../../l10n/app_localizations.dart';
import '../../../../data/model/add_vehicle_request.dart';
import '../../../../data/model/update_vehicle_request.dart';
import '../../../../data/model/car_size_model.dart';
import '../../../manager/vehicles_cubit/vehicles_cubit.dart';
import '../../../manager/vehicles_cubit/vehicles_state.dart';

class AddCarForm extends StatefulWidget {
  const AddCarForm({super.key});

  @override
  State<AddCarForm> createState() => _AddCarFormState();
}

class _AddCarFormState extends State<AddCarForm> {
  late String selectedType;
  CarSizeModel? selectedSize;

  late TextEditingController firstCtrl;
  late TextEditingController secondCtrl;

  @override
  void initState() {
    super.initState();

    final cubit = context.read<VehiclesCubit>();
    final vehicle = cubit.state.vehicleToEdit;

    firstCtrl = TextEditingController(text: vehicle?.wordAR ?? "");
    secondCtrl = TextEditingController(text: vehicle?.numberAR ?? "");

    selectedType = "عام";

    loadcarsizes(cubit);
  }

  Future loadcarsizes(VehiclesCubit cubit) async {
    await cubit.loadCarSizes();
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
    final carsize = context.watch<VehiclesCubit>().state.carsize;

    final state = context.watch<VehiclesCubit>().state;

    final vehicleToEdit = state.vehicleToEdit;

    // ضبط selectedSize في حالة edit
    if (vehicleToEdit != null && carsize.isNotEmpty && selectedSize == null) {
      selectedSize = carsize.firstWhere(
        (e) => e.id == vehicleToEdit.carSizeId,
        orElse: () => carsize.first,
      );
    }

    return Scaffold(
      backgroundColor: AppColors.semiWhiteColor,
      appBar: AppBar(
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
      body: carsize.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.s20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: AppSpacing.s20),

                  /// Car Type
                  Text(
                    l10n.carType,
                    style: AppTextStyles.inter400_16.copyWith(
                      color: AppColors.scanderyColor,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s8),
                  _buildDropdown(
                    [l10n.publicCar, l10n.privateCar],
                    selectedType,
                    (v) {
                      setState(() {
                        selectedType = v!;
                      });
                    },
                  ),

                  const SizedBox(height: AppSpacing.s24),

                  /// Plate
                  PlateWidget(
                    carType: selectedType,
                    firstController: firstCtrl,
                    secondController: secondCtrl,
                  ),

                  const SizedBox(height: AppSpacing.s24),

                  /// Car Size
                  Text(
                    l10n.carSize,
                    style: AppTextStyles.inter400_16.copyWith(
                      color: AppColors.scanderyColor,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s8),

                  _carsizeDropdown(
                    carsize,
                    selectedSize,
                    (v) {
                      setState(() {
                        selectedSize = v;
                      });
                    },
                  ),

                  const SizedBox(height: AppSpacing.s32),

                  /// Button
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
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(
                                  Icons.directions_car,
                                  color: AppColors.scanderyColor,
                                ),
                          label: Text(
                            vehicleToEdit != null ? l10n.editCar : l10n.addCar,
                            style: AppTextStyles.inter500_16.copyWith(
                              color: AppColors.scanderyColor,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.blueColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                AppRadius.r32,
                              ),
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
          textDirection: localeProvider.locale == const Locale("ar")
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            dropdownColor: AppColors.whiteColor,
            icon: const Icon(Icons.keyboard_arrow_down),
            items: items.map((item) {
              return DropdownMenuItem(value: item, child: Text(item));
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  Widget _carsizeDropdown(
    List<CarSizeModel> items,
    CarSizeModel? value,
    void Function(CarSizeModel?) onChanged,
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
          textDirection: localeProvider.locale == const Locale("ar")
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: DropdownButton<CarSizeModel>(
            value: value,
            isExpanded: true,
            dropdownColor: AppColors.whiteColor,
            icon: const Icon(Icons.keyboard_arrow_down),
            items: items.map((item) {
              return DropdownMenuItem(
                  value: item, child: Text(item.name ?? ""));
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  Future<void> _saveCar() async {
    final cubit = context.read<VehiclesCubit>();
    final vehicleToEdit = cubit.state.vehicleToEdit;

    if (firstCtrl.text.isEmpty || secondCtrl.text.isEmpty) return;

    final sizeId = selectedSize?.id ?? 1;

    final arToEnglishMap = {
      'ا': 'A',
      'ب': 'B',
      'ت': 'T',
      'ث': 'TH',
      'ج': 'J',
      'ح': 'H',
      'خ': 'KH',
      'د': 'D',
      'ر': 'R',
      'س': 'S',
      'ش': 'SH',
      'ف': 'F',
      'ق': 'K',
      'ك': 'K',
      'ل': 'L',
      'م': 'M',
      'ن': 'N',
      'ه': 'H',
      'و': 'W',
      'ي': 'Y',
    };

    String englishWord = '';
    for (var char in firstCtrl.text.split('')) {
      englishWord += arToEnglishMap[char] ?? char;
    }

    if (vehicleToEdit != null) {
      await cubit.updateVehicle(
        UpdateVehicleRequest(
          id: vehicleToEdit.id!,
          carSizeId: sizeId,
          numberAR: secondCtrl.text,
          numberEN: secondCtrl.text,
          wordAR: firstCtrl.text,
          wordEN: englishWord,
        ),
      );
    } else {
      await cubit.addVehicle(
        AddVehicleRequest(
          carSizeId: sizeId,
          numberAR: secondCtrl.text,
          numberEN: secondCtrl.text,
          wordAR: firstCtrl.text,
          wordEN: englishWord,
        ),
      );
    }

    if (!mounted) return;
    if (cubit.state.errorMessage == null) {
      Navigator.pop(context);
    }
  }
}
