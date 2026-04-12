import 'package:injectable/injectable.dart';

import '../../../../core/common/result.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_execute.dart';
import '../model/profile_model.dart';

@injectable
class ProfileRepository {
  final ApiClient _apiClient;

  ProfileRepository(this._apiClient);

  Future<Result<ProfileModel>> getProfile() {
    return executeApi(() async {
      return await _apiClient.getProfile();
    });
  }

  Future<Result<dynamic>> updateProfile(ProfileModel params) {
    return executeApi(() async {
      final body = <String, dynamic>{
        "fullName": params.fullName,
        "email": params.email,
      };
      if (params.profilePicture != null) {
        body["profilePicture"] = params.profilePicture;
      }
      if (params.cityId != null) {
        body["cityId"] = params.cityId;
      }
      return await _apiClient.updateProfile(body);
    });
  }
}
