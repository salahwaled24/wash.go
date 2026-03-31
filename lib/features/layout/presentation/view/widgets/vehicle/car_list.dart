import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_spacing.dart';
import '../../../../data/model/car_model.dart';
import 'car_item.dart';

class CarListWidget extends StatelessWidget {
  final List<CarModel> cars;

  const CarListWidget({super.key, required this.cars});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s20, vertical: AppSpacing.s12),
      child: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          return CarItemWidget(car: cars[index]);
        },
      ),
    );
  }
}
