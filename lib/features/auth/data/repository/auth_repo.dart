import 'package:injectable/injectable.dart';

import '../../../../core/common/result.dart';
import '../../../../core/network/api_execute.dart';
import '../data_source/auth_response_remote_data_source.dart';
import '../model/login_response_model.dart';

abstract class AuthRepository {
  Future<Result<LoginResponseModel>> login(String phone, String password);
  Future<Result<int>> sendCode(String phone);
  Future<Result<void>> verifyCode(String phone, String code);
  Future<Result<String>> resetPassword(
    String phone,
    String code,
    String password,
  );
  Future<Result<String>> register(
    String phone,
    String fullName,
    String email,
    String password,
  );
}

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthResponseRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result<LoginResponseModel>> login(
    String phone,
    String password,
  ) async {
    return executeApi(() async {
      var result = await _remoteDataSource.login(phone, password);
      return result;
    });
  }

  @override
  Future<Result<int>> sendCode(String phone) {
    return executeApi(() async {
      var result = await _remoteDataSource.sendCode(phone);
      return result;
    });
  }

  @override
  Future<Result<void>> verifyCode(String phone, String code) {
    return executeApi(() async {
      await _remoteDataSource.verifyCode(phone, code);
      return;
    });
  }

  @override
  Future<Result<String>> resetPassword(
    String phone,
    String code,
    String password,
  ) {
    return executeApi(() async {
      var result = await _remoteDataSource.resetPassword(phone, code, password);
      return result;
    });
  }

  @override
  Future<Result<String>> register(
    String phone,
    String fullName,
    String email,
    String password,
  ) {
    return executeApi(() async {
      var result = await _remoteDataSource.register(
        phone,
        fullName,
        email,
        password,
      );
      return result;
    });
  }
}
