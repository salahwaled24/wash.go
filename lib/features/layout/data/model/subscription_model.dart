import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'wash_schedule_model.dart';

part 'subscription_model.g.dart';

@JsonSerializable()
class SubscriptionModel extends Equatable {
  final int? id;
  final String? name;
  final String? description;
  final String? imageUrl;
  final double? price;
  final double? rating;
  final String? dateRange;
  final int? usedCount;
  final int? serviceTime;
  final int? allCount;
  final List<WashScheduleModel>? schedules;

  // UI State fields (not part of JSON but useful for the view)
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool isPrevious;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool isExpanded;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final DateTime? nextAppointment;

  const SubscriptionModel({
    this.id,
    this.name,
    this.description,
    this.imageUrl,
    this.price,
    this.rating,
    this.dateRange,
    this.usedCount,
    this.serviceTime,
    this.allCount,
    this.schedules,
    this.isPrevious = false,
    this.isExpanded = false,
    this.nextAppointment,
  });

  String get displayTitle => name ?? '';
  String get displayDescription => description ?? '';
  String get displayImage => (imageUrl == null || imageUrl!.isEmpty)
      ? 'https://ui-avatars.com/api/?name=WashGo'
      : imageUrl!;
  double get displayRating => rating ?? 0.0;
  double get displayPrice => price ?? 0.0;
  int get remainingWashes => usedCount ?? 0;

  SubscriptionModel copyWith({
    int? id,
    String? name,
    String? description,
    String? imageUrl,
    double? price,
    double? rating,
    String? dateRange,
    int? usedCount,
    int? serviceTime,
    int? allCount,
    List<WashScheduleModel>? schedules,
    bool? isPrevious,
    bool? isExpanded,
    DateTime? nextAppointment,
  }) {
    return SubscriptionModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      dateRange: dateRange ?? this.dateRange,
      usedCount: usedCount ?? this.usedCount,
      serviceTime: serviceTime ?? this.serviceTime,
      allCount: allCount ?? this.allCount,
      schedules: schedules ?? this.schedules,
      isPrevious: isPrevious ?? this.isPrevious,
      isExpanded: isExpanded ?? this.isExpanded,
      nextAppointment: nextAppointment ?? this.nextAppointment,
    );
  }

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        imageUrl,
        price,
        rating,
        dateRange,
        usedCount,
        serviceTime,
        allCount,
        schedules,
        isPrevious,
        isExpanded,
        nextAppointment,
      ];
}
