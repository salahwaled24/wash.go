import 'package:json_annotation/json_annotation.dart';

part 'support_response_model.g.dart';

@JsonSerializable()
class SupportResponseModel {
  final bool success;
  final String message;
  final int id;

  SupportResponseModel({
    required this.success,
    required this.message,
    required this.id,
  });

  factory SupportResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SupportResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupportResponseModelToJson(this);
}
