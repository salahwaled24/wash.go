import 'package:json_annotation/json_annotation.dart';

part 'add_vehicle_request.g.dart';

@JsonSerializable(includeIfNull: false)
class AddVehicleRequest {
  final int? id;
  final int? mobileUserId;
  final int carSizeId;
  final String numberAR;
  final String numberEN;
  final String wordAR;
  final String wordEN;

  AddVehicleRequest({
    this.id,
    this.mobileUserId,
    required this.carSizeId,
    required this.numberAR,
    required this.numberEN,
    required this.wordAR,
    required this.wordEN,
  });

  factory AddVehicleRequest.fromJson(Map<String, dynamic> json) =>
      _$AddVehicleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddVehicleRequestToJson(this);
}
