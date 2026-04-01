import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

import '../../features/auth/data/model/login_response_model.dart';
import '../utils/endpoints.dart';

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

}
