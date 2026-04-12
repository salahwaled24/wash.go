import 'package:injectable/injectable.dart';

import '../../../../core/network/api_client.dart';
import '../model/add_vehicle_request.dart';
import '../model/update_vehicle_request.dart';
import '../model/vehicle_model.dart';

abstract class VehiclesRemoteDataSource {
  Future<List<VehicleModel>> getVehicles(int page, int pageSize);
  Future<void> addVehicle(AddVehicleRequest request);
  Future<VehicleModel> updateVehicle(UpdateVehicleRequest request);
  Future<void> deleteVehicle(int id);
}

@Injectable(as: VehiclesRemoteDataSource)
class VehiclesRemoteDataSourceImpl implements VehiclesRemoteDataSource {
  final ApiClient apiClient;

  VehiclesRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<VehicleModel>> getVehicles(int page, int pageSize) {
    return apiClient.getVehicles(page, pageSize);
  }

  @override
  Future<void> addVehicle(AddVehicleRequest request) {
    return apiClient.addVehicle(request);
  }

  @override
  Future<VehicleModel> updateVehicle(UpdateVehicleRequest request) {
    return apiClient.updateVehicle(request);
  }

  @override
  Future<void> deleteVehicle(int id) {
    return apiClient.deleteVehicle(id);
  }
}
