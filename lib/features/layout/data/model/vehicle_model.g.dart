// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleModel _$VehicleModelFromJson(Map<String, dynamic> json) => VehicleModel(
  id: (json['id'] as num?)?.toInt(),
  wordAR: json['wordAR'] as String?,
  wordEN: json['wordEN'] as String?,
  numberAR: json['numberAR'] as String?,
  numberEN: json['numberEN'] as String?,
  carSizeId: (json['carSizeId'] as num?)?.toInt(),
  carSizeName: json['carSizeName'] as String?,
  mobileUserId: (json['mobileUserId'] as num?)?.toInt(),
);

Map<String, dynamic> _$VehicleModelToJson(VehicleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'wordAR': instance.wordAR,
      'wordEN': instance.wordEN,
      'numberAR': instance.numberAR,
      'numberEN': instance.numberEN,
      'carSizeId': instance.carSizeId,
      'carSizeName': instance.carSizeName,
      'mobileUserId': instance.mobileUserId,
    };
