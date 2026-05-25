// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_vehicle_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateVehicleRequest _$UpdateVehicleRequestFromJson(
  Map<String, dynamic> json,
) =>
    UpdateVehicleRequest(
      id: (json['id'] as num).toInt(),
      mobileUserId: (json['mobileUserId'] as num?)?.toInt(),
      carSizeId: (json['carSizeId'] as num).toInt(),
      numberAR: json['numberAR'] as String,
      numberEN: json['numberEN'] as String,
      wordAR: json['wordAR'] as String,
      wordEN: json['wordEN'] as String,
    );

Map<String, dynamic> _$UpdateVehicleRequestToJson(
  UpdateVehicleRequest instance,
) =>
    <String, dynamic>{
      'id': instance.id,
      'mobileUserId': instance.mobileUserId,
      'carSizeId': instance.carSizeId,
      'numberAR': instance.numberAR,
      'numberEN': instance.numberEN,
      'wordAR': instance.wordAR,
      'wordEN': instance.wordEN,
    };
