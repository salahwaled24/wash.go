// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_size_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CarSizeModel _$CarSizeModelFromJson(Map<String, dynamic> json) => CarSizeModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  icon: json['icon'] as String?,
);

Map<String, dynamic> _$CarSizeModelToJson(CarSizeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
    };
