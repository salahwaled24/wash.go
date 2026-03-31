part of 'subscriptions_cubit.dart';

abstract class SubscriptionsState {}

class SubscriptionsInitial extends SubscriptionsState {}

class SubscriptionsLoaded extends SubscriptionsState {
  final List<SubscriptionEntity> current;
  final List<SubscriptionEntity> previous;

  SubscriptionsLoaded({required this.current, required this.previous});
}
