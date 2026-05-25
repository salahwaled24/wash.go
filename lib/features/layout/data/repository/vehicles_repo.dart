import 'package:injectable/injectable.dart';
import 'package:user_wash_go/features/layout/data/model/car_size_model.dart';

import '../../../../core/common/result.dart';
import '../../../../core/network/api_execute.dart';
import '../data_source/vehicles_remote_data_source.dart';
import '../model/add_vehicle_request.dart';
import '../model/update_vehicle_request.dart';
import '../model/vehicle_model.dart';

abstract class VehiclesRepository {
  Future<Result<List<VehicleModel>>> getVehicles(int page, int pageSize);
  Future<Result<void>> addVehicle(AddVehicleRequest request);
  Future<Result<VehicleModel>> updateVehicle(UpdateVehicleRequest request);
  Future<Result<void>> deleteVehicle(int id);
  Future<Result<List<CarSizeModel>>> getCarSizes();
}

@Injectable(as: VehiclesRepository)
class VehiclesRepositoryImpl implements VehiclesRepository {
  final VehiclesRemoteDataSource remoteDataSource;

  VehiclesRepositoryImpl(this.remoteDataSource);

  @override
  Future<Result<List<VehicleModel>>> getVehicles(int page, int pageSize) {
    return executeApi(() async {
      return await remoteDataSource.getVehicles(page, pageSize);
    });
  }

  @override
  Future<Result<void>> addVehicle(AddVehicleRequest request) {
    return executeApi(() async {
      await remoteDataSource.addVehicle(request);
      return;
    });
  }

  @override
  Future<Result<VehicleModel>> updateVehicle(UpdateVehicleRequest request) {
    return executeApi(() async {
      return await remoteDataSource.updateVehicle(request);
    });
  }

  @override
  Future<Result<void>> deleteVehicle(int id) {
    return executeApi(() async {
      await remoteDataSource.deleteVehicle(id);
      return;
    });
  }

  @override
  Future<Result<List<CarSizeModel>>> getCarSizes() {
    return executeApi(() async {
      return await remoteDataSource.getCarSizes();
    });
  }
}
