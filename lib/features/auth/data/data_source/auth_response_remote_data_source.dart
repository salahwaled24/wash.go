import 'package:injectable/injectable.dart';

import '../../../../core/network/api_client.dart';
import '../model/login_response_model.dart';

abstract class AuthResponseRemoteDataSource {
  Future<LoginResponseModel> login(String phone, String password);

  Future<int> sendCode(String phone);
  Future<void> verifyCode(String phone, String code);
  Future<String> resetPassword(String phone, String code,String password);
  Future<String> register(String phone, String fullName, String email, String password);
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
  Future<void> verifyCode(String phone, String code) async {
    await _apiClient.verifyCode(phone, code);
  }

  @override
  Future<String> resetPassword(String phone, String code,String password) async {
    return _apiClient.resetPassword(
        {"phoneNumber": phone,"code":code, "newPassword": password});
  }

  @override
  Future<String> register(String phone, String fullName, String email, String password) async {
    return _apiClient.register({
      "phoneNumber": phone,
      "fullName": fullName,
      "email": email,
      "password": password
    });
  }
}
