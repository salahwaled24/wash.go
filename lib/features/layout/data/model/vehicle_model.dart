import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'vehicle_model.g.dart';

@JsonSerializable()
class VehicleModel extends Equatable {
  final int? id;
  final String? wordAR;
  final String? wordEN;
  final String? numberAR;
  final String? numberEN;
  final int? carSizeId;
  final String? carSizeName;
  final int? mobileUserId;

  const VehicleModel({
    this.id,
    this.wordAR,
    this.wordEN,
    this.numberAR,
    this.numberEN,
    this.carSizeId,
    this.carSizeName,
    this.mobileUserId,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) =>
      _$VehicleModelFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        wordAR,
        wordEN,
        numberAR,
        numberEN,
        carSizeId,
        carSizeName,
        mobileUserId,
      ];

  VehicleModel copyWith({
    int? id,
    String? wordAR,
    String? wordEN,
    String? numberAR,
    String? numberEN,
    int? carSizeId,
    String? carSizeName,
    int? mobileUserId,
  }) {
    return VehicleModel(
      id: id ?? this.id,
      wordAR: wordAR ?? this.wordAR,
      wordEN: wordEN ?? this.wordEN,
      numberAR: numberAR ?? this.numberAR,
      numberEN: numberEN ?? this.numberEN,
      carSizeId: carSizeId ?? this.carSizeId,
      carSizeName: carSizeName ?? this.carSizeName,
      mobileUserId: mobileUserId ?? this.mobileUserId,
    );
  }
}
