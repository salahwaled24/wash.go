class SubscriptionEntity {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final double rating;
  final String dateRange;
  final int remainingWashes;
  final DateTime? nextAppointment; // null if not scheduled
  final bool isPrevious;
  bool isExpanded;
  final List<WashScheduleEntity> schedules;

  SubscriptionEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.dateRange,
    required this.remainingWashes,
    this.nextAppointment,
    this.isPrevious = false,
    this.isExpanded = false,
    this.schedules = const [],
  });
}

class WashScheduleEntity {
  final String id;
  final int washNumber;
  final String date;
  final String time;

  WashScheduleEntity({
    required this.id,
    required this.washNumber,
    required this.date,
    required this.time,
  });
}
