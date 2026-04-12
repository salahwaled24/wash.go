import 'package:json_annotation/json_annotation.dart';

part 'update_vehicle_request.g.dart';

@JsonSerializable(includeIfNull: false)
class UpdateVehicleRequest {
  final int id;
  final int? mobileUserId;
  final int carSizeId;
  final String numberAR;
  final String numberEN;
  final String wordAR;
  final String wordEN;

  UpdateVehicleRequest({
    required this.id,
    this.mobileUserId,
    required this.carSizeId,
    required this.numberAR,
    required this.numberEN,
    required this.wordAR,
    required this.wordEN,
  });

  factory UpdateVehicleRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateVehicleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateVehicleRequestToJson(this);
}
