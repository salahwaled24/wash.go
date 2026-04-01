abstract class Endpoints {
  static const String baseUrl = 'https://washgo.easacc.online';
  static const String login = '$baseUrl/api/MobileAuth/login';
  static const String sendCode = '$baseUrl/api/MobileAuth/send-code';
  static const String verifyCode="$baseUrl/api/MobileAuth/verify-code";
  static const String resetPassword="$baseUrl/api/MobileAuth/reset-password";
  static const String register = '$baseUrl/api/MobileAuth/register';
  // static const String getUser="$baseUrl/api/EProfile";
  // static const String updateStatus="$baseUrl/api/EProfile/update-status";
  // static const String getStats="$baseUrl/api/EHome/stats";
  // static const String getIssues="$baseUrl/api/EEmergency/issue-types";
  // static const String updateProfile="$baseUrl/api/EProfile/update-profile";
  // static const String getTodayBookings="$baseUrl/api/EBookings/today";
  // static const String getUpcomingBookings="$baseUrl/api/EBookings/upcoming";
  // static const String getCompletedBookings="$baseUrl/api/EBookings/completed";
  //
  // static const String startService="$baseUrl/api/EBookingAction/start-service";
  // static const String startWashing="$baseUrl/api/EBookingAction/start-washing";
  // static const String completeWashing="$baseUrl/api/EBookingAction/complete-washing";
  // static const String updateLocation="$baseUrl/api/ELocation/update";
  // static const String homeSummary="$baseUrl/api/EHome/summary";
  // static const String sendIssue="$baseUrl/api/EEmergency";
}