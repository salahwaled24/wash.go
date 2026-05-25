import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/common/request_state.dart';
import '../../../../../core/common/result.dart';
import '../../../data/model/add_vehicle_request.dart';
import '../../../data/model/update_vehicle_request.dart';
import '../../../data/model/vehicle_model.dart';
import '../../../data/repository/vehicles_repo.dart';
import 'vehicles_state.dart';

@lazySingleton
class VehiclesCubit extends Cubit<VehiclesState> {
  final VehiclesRepository _repository;

  VehiclesCubit(this._repository) : super(const VehiclesState());

  static const int pageSize = 10;

  Future<void> fetchInitialVehicles() async {
    if (state.status == RequestState.loaded ||
        state.status == RequestState.loading) {
      return;
    }

    emit(state.copyWith(status: RequestState.loading));

    final result = await _repository.getVehicles(1, pageSize);

    if (isClosed) return;

    switch (result) {
      case Success<List<VehicleModel>>(:final data):
        emit(
          state.copyWith(
            status: RequestState.loaded,
            vehicles: data,
            currentPage: 1,
            hasMore: data.length >= pageSize,
          ),
        );
      case Error<List<VehicleModel>>(:final failure):
        emit(
          state.copyWith(
            status: RequestState.error,
            errorMessage: failure.errorKey,
          ),
        );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;

    emit(state.copyWith(isLoadingMore: true));

    final nextPage = state.currentPage + 1;
    final result = await _repository.getVehicles(nextPage, pageSize);

    if (isClosed) return;

    switch (result) {
      case Success<List<VehicleModel>>(:final data):
        emit(
          state.copyWith(
            isLoadingMore: false,
            vehicles: [...state.vehicles, ...data],
            currentPage: nextPage,
            hasMore: data.length >= pageSize,
          ),
        );
      case Error<List<VehicleModel>>():
        emit(state.copyWith(isLoadingMore: false));
    }
  }

  Future<void> addVehicle(AddVehicleRequest request) async {
    emit(
      state.copyWith(
        status: RequestState.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );
    final result = await _repository.addVehicle(request);

    if (isClosed) return;

    switch (result) {
      case Success<void>():
        final newVehicle = VehicleModel(
          id: request.id,
          wordAR: request.wordAR,
          wordEN: request.wordEN,
          numberAR: request.numberAR,
          numberEN: request.numberEN,
          carSizeId: request.carSizeId,
        );

        final updatedList = [newVehicle, ...state.vehicles];
        emit(
          state.copyWith(
            status: RequestState.loaded, // Fix the stuck loading state
            vehicles: updatedList,
            isAddingCar: false,
            vehicleToEdit: null,
            successMessage: 'addedSuccessfully',
          ),
        );
      case Error<void>(:final failure):
        emit(
          state.copyWith(
            status: RequestState.error, // Fix the stuck loading state
            errorMessage: result.failure.errorKey,
          ),
        );
    }
  }

  Future<void> updateVehicle(UpdateVehicleRequest request) async {
    emit(
      state.copyWith(
        status: RequestState.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository.updateVehicle(request);

    if (isClosed) return;

    switch (result) {
      case Success<VehicleModel>(:final data):
        final updatedList =
            state.vehicles.map((v) => v.id == data.id ? data : v).toList();
        emit(
          state.copyWith(
            status: RequestState.loaded,
            vehicles: updatedList,
            isAddingCar: false,
            vehicleToEdit: null,
            successMessage: 'updatedSuccessfully',
          ),
        );
      case Error<VehicleModel>(:final failure):
        emit(
          state.copyWith(
            status: RequestState.error,
            errorMessage: failure.errorKey,
          ),
        );
    }
  }

  Future<void> deleteVehicle(int id) async {
    emit(
      state.copyWith(
        deletingVehicleId: id,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository.deleteVehicle(id);

    if (isClosed) return;

    switch (result) {
      case Success<void>():
        final updatedList = state.vehicles.where((v) => v.id != id).toList();
        emit(
          state.copyWith(
            vehicles: updatedList,
            deletingVehicleId: -1, // reset to null
            successMessage: 'deletedSuccessfully',
          ),
        );
      case Error<void>(:final failure):
        emit(
          state.copyWith(
            deletingVehicleId: -1, // reset to null
            errorMessage: failure.errorKey,
          ),
        );
    }
  }

  void showAddVehicleForm() {
    emit(
      state.copyWith(
        isAddingCar: true,
        vehicleToEdit: null,
        status: RequestState.loaded,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void showUpdateForm(VehicleModel vehicle) {
    emit(
      state.copyWith(
        isAddingCar: true,
        vehicleToEdit: vehicle,
        status: RequestState.loaded,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void hideAddVehicleForm() {
    emit(
      state.copyWith(
        isAddingCar: false,
        vehicleToEdit: null,
        status: RequestState.loaded,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void selectVehicle(int id) {
    if (state.selectedVehicleId == id) return;
    emit(state.copyWith(selectedVehicleId: id));
  }

  void clearMessages() {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }

  void refresh() {
    emit(const VehiclesState());
    fetchInitialVehicles();
  }

  Future<void> loadCarSizes() async {
    print("errrrrorrrrrr");
    final result = await _repository.getCarSizes();

    if (isClosed) return;

    switch (result) {
      case Success(:final data):
        print("listcarsize$data");
        emit(state.copyWith(carsize: data));
      case Error(:final failure):
        print("errorrrrrr");
        emit(state.copyWith(errorMessage: failure.errorKey));
    }
  }
}
