import 'package:equatable/equatable.dart';
import '../../../../../core/common/request_state.dart';
import '../../../data/model/vehicle_model.dart';
import '../../../data/model/car_size_model.dart';

class VehiclesState extends Equatable {
  final RequestState status;
  final List<VehicleModel> vehicles;
  final List<CarSizeModel> carsize; // 👈 الجديد
  final bool isLoadingMore;
  final int currentPage;
  final bool hasMore;
  final String? errorMessage;
  final String? successMessage;
  final bool isAddingCar;
  final VehicleModel? vehicleToEdit;
  final int? deletingVehicleId;
  final int? selectedVehicleId;

  const VehiclesState({
    this.status = RequestState.initial,
    this.vehicles = const [],
    this.carsize = const [], // 👈 الجديد
    this.isLoadingMore = false,
    this.currentPage = 1,
    this.hasMore = true,
    this.errorMessage,
    this.successMessage,
    this.isAddingCar = false,
    this.vehicleToEdit,
    this.deletingVehicleId,
    this.selectedVehicleId,
  });

  VehiclesState copyWith({
    RequestState? status,
    List<VehicleModel>? vehicles,
    List<CarSizeModel>? carsize, // 👈 الجديد
    bool? isLoadingMore,
    int? currentPage,
    bool? hasMore,
    String? errorMessage,
    String? successMessage,
    bool? isAddingCar,
    VehicleModel? vehicleToEdit,
    int? deletingVehicleId,
    int? selectedVehicleId,
  }) {
    return VehiclesState(
      status: status ?? this.status,
      vehicles: vehicles ?? this.vehicles,
      carsize: carsize ?? this.carsize, // 👈 الجديد
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
      isAddingCar: isAddingCar ?? this.isAddingCar,
      vehicleToEdit: vehicleToEdit ?? this.vehicleToEdit,
      deletingVehicleId: deletingVehicleId == -1
          ? null
          : deletingVehicleId ?? this.deletingVehicleId,
      selectedVehicleId: selectedVehicleId == -1
          ? null
          : selectedVehicleId ?? this.selectedVehicleId,
    );
  }

  @override
  List<Object?> get props => [
    status,
    vehicles,
    carsize, // 👈 مهم
    isLoadingMore,
    currentPage,
    hasMore,
    errorMessage,
    successMessage,
    isAddingCar,
    vehicleToEdit,
    deletingVehicleId,
    selectedVehicleId,
  ];
}
