import 'package:equatable/equatable.dart';
import '../../../../../core/common/request_state.dart';
import '../../../data/model/subscription_model.dart';

class HomeState extends Equatable {
  final RequestState status;
  final List<SubscriptionModel> subscriptions;
  final bool isLoadingMore;
  final int currentPage;
  final bool hasMore;
  final String? errorMessage;

  const HomeState({
    this.status = RequestState.initial,
    this.subscriptions = const [],
    this.isLoadingMore = false,
    this.currentPage = 0,
    this.hasMore = true,
    this.errorMessage,
  });

  HomeState copyWith({
    RequestState? status,
    List<SubscriptionModel>? subscriptions,
    bool? isLoadingMore,
    int? currentPage,
    bool? hasMore,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      subscriptions: subscriptions ?? this.subscriptions,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        subscriptions,
        isLoadingMore,
        currentPage,
        hasMore,
        errorMessage,
      ];
}
