import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class LoginResponseModel {
  final String fullName;
  final String phoneNumber;
  final int? cityId;
  final String token;

  const LoginResponseModel({
    required this.fullName,
    required this.phoneNumber,
    required this.cityId,
    required this.token,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      fullName: json['fullName'] ?? "",
      phoneNumber: json['phoneNumber'] ?? "",
      cityId: json['cityId'] ?? 0,
      token: json['token'] ?? "",
    );
  }


}