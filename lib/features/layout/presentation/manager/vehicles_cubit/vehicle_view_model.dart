import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/features/layout/presentation/manager/vehicles_cubit/vehicel_state.dart';
import '../../../data/model/car_model.dart';


class CarsCubit extends Cubit<CarsState> {
  CarsCubit() : super(const CarsEmptyState());

  List<CarModel> _cars = [];

  void fetchCars() {
    emit(CarsLoadingState());
    if (_cars.isEmpty) {
      emit(const CarsEmptyState());
    } else {
      emit(CarsListLoadedState(_cars));
    }
  }

  void showAddCarForm({CarModel? carToEdit}) {
    emit(CarsAddState(currentCars: _cars, editCar: carToEdit));
  }

  void cancelAddCar() {
    if (_cars.isEmpty) {
      emit(const CarsEmptyState());
    } else {
      emit(CarsListLoadedState(_cars));
    }
  }

  void saveCar(CarModel car) {
    if (_cars.any((c) => c.id == car.id)) {
      _cars = _cars.map((c) => c.id == car.id ? car : c).toList();
    } else {
      _cars = List.from(_cars)..add(car);
    }

    emit(CarActionSuccessState('savedSuccessfully', _cars));
    emit(CarsListLoadedState(_cars));
  }

  void deleteCar(String id) {
    _cars = _cars.where((c) => c.id != id).toList();
    emit(CarActionSuccessState('deletedSuccessfully', _cars));
    if (_cars.isEmpty) {
      emit(const CarsEmptyState());
    } else {
      emit(CarsListLoadedState(_cars));
    }
  }
}
