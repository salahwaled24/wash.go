import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/app_spacing.dart';
import '../../../../data/model/vehicle_model.dart';
import '../../../manager/vehicles_cubit/vehicles_cubit.dart';
import 'car_item.dart';

class CarListWidget extends StatefulWidget {
  final List<VehicleModel> cars;

  const CarListWidget({super.key, required this.cars});

  @override
  State<CarListWidget> createState() => _CarListWidgetState();
}

class _CarListWidgetState extends State<CarListWidget> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<VehiclesCubit>().loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s20, vertical: AppSpacing.s12),
      child: ListView.builder(
        controller: _scrollController,
        itemCount: widget.cars.length + (context.select((VehiclesCubit cubit) => cubit.state.isLoadingMore) ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < widget.cars.length) {
            return CarItemWidget(car: widget.cars[index]);
          } else {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(),
              ),
            );
          }
        },
      ),
    );
  }
}
