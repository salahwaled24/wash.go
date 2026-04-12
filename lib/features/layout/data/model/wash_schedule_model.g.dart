// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wash_schedule_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WashScheduleModel _$WashScheduleModelFromJson(Map<String, dynamic> json) =>
    WashScheduleModel(
      id: json['id'] as String?,
      washNumber: (json['washNumber'] as num?)?.toInt(),
      date: json['date'] as String?,
      time: json['time'] as String?,
    );

Map<String, dynamic> _$WashScheduleModelToJson(WashScheduleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'washNumber': instance.washNumber,
      'date': instance.date,
      'time': instance.time,
    };
