import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:user_wash_go/features/contact_us/presentation/view/support_response_model.dart';

import '../../features/auth/data/model/login_response_model.dart';
import '../../features/layout/data/model/subscription_model.dart';
import '../../features/layout/data/model/vehicle_model.dart';
import '../../features/profile/data/model/profile_model.dart';
import '../utils/endpoints.dart';
import '../../features/layout/data/model/add_vehicle_request.dart';
import '../../features/layout/data/model/update_vehicle_request.dart';
import '../../features/layout/data/model/car_size_model.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: Endpoints.baseUrl)
@singleton
@injectable
abstract class ApiClient {
  @factoryMethod
  factory ApiClient(Dio dio) = _ApiClient;
  @POST(Endpoints.login)
  Future<LoginResponseModel> login(@Body() Map<String, dynamic> body);

  @POST(Endpoints.register)
  Future<String> register(@Body() Map<String, dynamic> body);

  @POST(Endpoints.sendCode)
  Future<String> sendCode(@Body() Map<String, dynamic> body);

  @GET("${Endpoints.verifyCode}/{phoneNumber}/{code}")
  Future<dynamic> verifyCode(
    @Path("phoneNumber") String phoneNumber,
    @Path("code") String code,
  );

  @POST(Endpoints.resetPassword)
  Future<String> resetPassword(@Body() Map<String, dynamic> body);

  @GET(Endpoints.getProfile)
  Future<ProfileModel> getProfile();

  @PUT(Endpoints.updateProfile)
  Future<dynamic> updateProfile(@Body() Map<String, dynamic> body);

  @GET(Endpoints.getVehicles)
  Future<List<VehicleModel>> getVehicles(
    @Query("PageNumber") int pageNumber,
    @Query("PageSize") int pageSize,
  );

  @POST(Endpoints.addVehicle)
  Future<void> addVehicle(@Body() AddVehicleRequest request);

  @PUT(Endpoints.updateVehicle)
  Future<VehicleModel> updateVehicle(@Body() UpdateVehicleRequest request);

  @DELETE("${Endpoints.deleteVehicle}/{id}")
  Future<void> deleteVehicle(@Path("id") int id);

  @GET(Endpoints.getSubscriptions)
  Future<List<SubscriptionModel>> getSubscriptions(
    @Query("PageNumber") int pageNumber,
    @Query("PageSize") int pageSize,
  );

  @GET(Endpoints.getCurrentSubscriptions)
  Future<List<SubscriptionModel>> getCurrentSubscriptions();

  @GET(Endpoints.getCarSizes)
  Future<List<CarSizeModel>> getcarsize();

  @POST(Endpoints.support)
  Future<SupportResponseModel> supportUs(@Body() Map<String, dynamic> body);
}
