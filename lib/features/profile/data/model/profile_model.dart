import 'package:json_annotation/json_annotation.dart';

part 'profile_model.g.dart';

@JsonSerializable()
class ProfileModel {
  final int? id;
  final String? fullName;
  final String? email;
  final String? phoneNumber;
  final String? profilePicture;
  final String? cityName;
  final int? cityId;
  final String? registrationDate;

  ProfileModel({
    this.id,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.profilePicture,
    this.cityName,
    this.cityId,
    this.registrationDate,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileModelToJson(this);
}
