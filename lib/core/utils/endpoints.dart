abstract class Endpoints {
  static const String baseUrl = 'https://washgo.easacc.online';
  static const String login = '$baseUrl/api/MobileAuth/login';
  static const String sendCode = '$baseUrl/api/MobileAuth/send-code';
  static const String verifyCode = "$baseUrl/api/MobileAuth/verify-code";
  static const String resetPassword = "$baseUrl/api/MobileAuth/reset-password";
  static const String register = '$baseUrl/api/MobileAuth/register';
  static const String getProfile = '$baseUrl/api/MProfile';
  static const String updateProfile = '$baseUrl/api/MProfile/update';
  static const String getVehicles = '$baseUrl/api/MCar/getAllPagination';
  static const String addVehicle = '$baseUrl/api/MCar/add';
  static const String updateVehicle = '$baseUrl/api/MCar/update';
  static const String deleteVehicle = '$baseUrl/api/MCar/delete';
  static const String getSubscriptions =
      '$baseUrl/api/MSubscription/getAllPagination';
  static const String getCurrentSubscriptions =
      '$baseUrl/api/MSubscription/current';
  static const String getCarSizes = "$baseUrl/api/DCarSize";
  static const String support = '$baseUrl/api/MSupport';
}
