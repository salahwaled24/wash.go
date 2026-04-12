import 'package:injectable/injectable.dart';
import 'package:user_wash_go/core/utils/constant_manager.dart';
import 'package:user_wash_go/core/utils/constant_manager.dart';
import 'package:user_wash_go/core/utils/constant_manager.dart';
import 'package:user_wash_go/core/utils/constant_manager.dart';
import '../service/shared_pref_helper.dart';

enum UserType { user, guest }

@singleton
class SessionManager {
  UserType _userType = UserType.guest;
  String? _token;

  UserType get userType => _userType;
  String? get token => _token;

  bool get isGuest => _userType == UserType.guest;
  bool get isLoggedIn => _userType == UserType.user;

  Future<void> init() async {
    _token = await SharedPrefHelper.getSecureString(AppConstants.token);
    if (_token != null && _token!.isNotEmpty) {
      _userType = UserType.user;
    } else {
      _userType = UserType.guest;
    }
  }

  Future<void> login(String token) async {
    _token = token;
    _userType = UserType.user;
    await SharedPrefHelper.setSecureString(AppConstants.token, token);
  }

  Future<void> logout() async {
    _token = null;
    _userType = UserType.guest;
    await SharedPrefHelper.removeSecureString(AppConstants.token);
    await SharedPrefHelper.clearData();
  }

  Future<void> guestLogin() async {
    _token = null;
    _userType = UserType.guest;
    await SharedPrefHelper.removeSecureString(AppConstants.token);
  }
}
