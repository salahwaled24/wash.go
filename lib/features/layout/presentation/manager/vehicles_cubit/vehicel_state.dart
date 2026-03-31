import 'package:equatable/equatable.dart';
import '../../../data/model/car_model.dart';

abstract class CarsState extends Equatable {
  final List<CarModel> currentCars;
  const CarsState({this.currentCars = const []});

  @override
  List<Object?> get props => [currentCars];
}

class CarsLoadingState extends CarsState {}

class CarsEmptyState extends CarsState {
  const CarsEmptyState() : super(currentCars: const []);
}

class CarsListLoadedState extends CarsState {
  const CarsListLoadedState(List<CarModel> cars) : super(currentCars: cars);
}

class CarsAddState extends CarsState {
  final CarModel? editCar;

  const CarsAddState({required List<CarModel> currentCars, this.editCar})
      : super(currentCars: currentCars);

  @override
  List<Object?> get props => [currentCars, editCar];
}

class CarActionSuccessState extends CarsState {
  final String message;

  const CarActionSuccessState(this.message, List<CarModel> cars) : super(currentCars: cars);

  @override
  List<Object?> get props => [message, currentCars];
}
