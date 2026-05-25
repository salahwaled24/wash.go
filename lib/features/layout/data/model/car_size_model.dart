import 'package:equatable/equatable.dart';
//
// class CarModel extends Equatable {
//   final String id;
//   final String plateCode;
//   final String plateNumber;
//   final String carType;
//   final String carSize;
//
//   const CarModel({
//     required this.id,
//     required this.plateCode,
//     required this.plateNumber,
//     required this.carType,
//     required this.carSize,
//   });
//
//   @override
//   List<Object?> get props => [id, plateCode, plateNumber, carType, carSize];
// }

import 'package:json_annotation/json_annotation.dart';

part 'car_size_model.g.dart';

@JsonSerializable()
class CarSizeModel extends Equatable {
  final int? id;
  final String? name;
  final String? icon;

  const CarSizeModel({this.id, this.name, this.icon});

  factory CarSizeModel.fromJson(Map<String, dynamic> json) =>
      _$CarSizeModelFromJson(json);

  Map<String, dynamic> toJson() => _$CarSizeModelToJson(this);

  @override
  List<Object?> get props => [id, name, icon];
}
