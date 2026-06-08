// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportResponseModel _$SupportResponseModelFromJson(
  Map<String, dynamic> json,
) => SupportResponseModel(
  success: json['success'] as bool,
  message: json['message'] as String,
  id: (json['id'] as num).toInt(),
);

Map<String, dynamic> _$SupportResponseModelToJson(
  SupportResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'id': instance.id,
};
