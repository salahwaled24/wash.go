import 'package:injectable/injectable.dart';

import '../../../../core/network/api_client.dart';
import '../model/login_response_model.dart';

abstract class AuthResponseRemoteDataSource {
  Future<LoginResponseModel> login(String phone, String password);

  Future<int> sendCode(String phone);
  Future<LoginResponseModel> verifyCode(String phone, String code);
  Future<String> resetPassword(String phone, String code,String password);
}

@Injectable(as: AuthResponseRemoteDataSource)
class AuthResponseRemoteDataSourceImpl implements AuthResponseRemoteDataSource {
  final ApiClient _apiClient;

  AuthResponseRemoteDataSourceImpl(this._apiClient);

  @override
  Future<LoginResponseModel> login(String phone, String password) {
    return _apiClient.login({"phoneNumber": phone, "password": password});
  }

  @override
  Future<int> sendCode(String phone) async {
    final res = await _apiClient.sendCode({"phoneNumber": phone});
    return int.parse(res);
  }
  @override
  Future<LoginResponseModel> verifyCode(String phone, String code) async {
    return _apiClient.verifyCode(phone,  code);
  }

  @override
  Future<String> resetPassword(String phone, String code,String password) async {
    return _apiClient.resetPassword(
        {"phoneNumber": phone,"code":code, "newPassword": password});
  }
}
