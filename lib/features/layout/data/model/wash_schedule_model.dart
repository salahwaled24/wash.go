import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wash_schedule_model.g.dart';

@JsonSerializable()
class WashScheduleModel extends Equatable {
  final String? id;
  final int? washNumber;
  final String? date;
  final String? time;

  const WashScheduleModel({
    this.id,
    this.washNumber,
    this.date,
    this.time,
  });

  factory WashScheduleModel.fromJson(Map<String, dynamic> json) =>
      _$WashScheduleModelFromJson(json);

  Map<String, dynamic> toJson() => _$WashScheduleModelToJson(this);

  @override
  List<Object?> get props => [id, washNumber, date, time];
}
