// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionModel _$SubscriptionModelFromJson(Map<String, dynamic> json) =>
    SubscriptionModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      rating: (json['rating'] as num?)?.toDouble(),
      dateRange: json['dateRange'] as String?,
      usedCount: (json['usedCount'] as num?)?.toInt(),
      serviceTime: (json['serviceTime'] as num?)?.toInt(),
      allCount: (json['allCount'] as num?)?.toInt(),
      schedules: (json['schedules'] as List<dynamic>?)
          ?.map((e) => WashScheduleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SubscriptionModelToJson(SubscriptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'price': instance.price,
      'rating': instance.rating,
      'dateRange': instance.dateRange,
      'usedCount': instance.usedCount,
      'serviceTime': instance.serviceTime,
      'allCount': instance.allCount,
      'schedules': instance.schedules,
    };
