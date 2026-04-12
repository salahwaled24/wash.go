import 'package:equatable/equatable.dart';
import '../../../../core/common/request_state.dart';
import '../../../layout/data/model/subscription_model.dart';

class SubscriptionsState extends Equatable {
  final List<SubscriptionModel> currentSubscriptions;
  final List<SubscriptionModel> allSubscriptions;
  final RequestState currentState;
  final RequestState allState;
  final bool isInitialized;
  final bool isLoadingMore;
  final bool isGuest;

  const SubscriptionsState({
    this.currentSubscriptions = const [],
    this.allSubscriptions = const [],
    this.currentState = RequestState.initial,
    this.allState = RequestState.initial,
    this.isInitialized = false,
    this.isLoadingMore = false,
    this.isGuest = false,
  });

  SubscriptionsState copyWith({
    List<SubscriptionModel>? currentSubscriptions,
    List<SubscriptionModel>? allSubscriptions,
    RequestState? currentState,
    RequestState? allState,
    bool? isInitialized,
    bool? isLoadingMore,
    bool? isGuest,
  }) {
    return SubscriptionsState(
      currentSubscriptions: currentSubscriptions ?? this.currentSubscriptions,
      allSubscriptions: allSubscriptions ?? this.allSubscriptions,
      currentState: currentState ?? this.currentState,
      allState: allState ?? this.allState,
      isInitialized: isInitialized ?? this.isInitialized,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isGuest: isGuest ?? this.isGuest,
    );
  }

  @override
  List<Object?> get props => [
        currentSubscriptions,
        allSubscriptions,
        currentState,
        allState,
        isInitialized,
        isLoadingMore,
        isGuest,
      ];
}
