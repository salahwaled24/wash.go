import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:user_wash_go/features/layout/presentation/manager/home_tab_cubit/home_state.dart';

import '../../../../../core/common/request_state.dart';
import '../../../../../core/common/result.dart';
import '../../../data/model/subscription_model.dart';
import '../../../data/repository/subscription_repo.dart';
@lazySingleton
class HomeCubit extends Cubit<HomeState> {
  final SubscriptionRepository _repository;

  HomeCubit(this._repository) : super(const HomeState());

  static const int pageSize = 10;

  Future<void> fetchInitialPackages() async {
    // If already loaded or currently loading, skip
    if (state.status == RequestState.loaded || state.status == RequestState.loading) return;

    emit(state.copyWith(status: RequestState.loading));

    final result = await _repository.getSubscriptions(1, pageSize);

    if (isClosed) return;

    switch (result) {
      case Success<List<SubscriptionModel>>(:final data):
        emit(state.copyWith(
          status: RequestState.loaded,
          subscriptions: data,
          currentPage: 1,
          hasMore: data.length >= pageSize,
        ));
      case Error<List<SubscriptionModel>>(:final failure):
        emit(state.copyWith(
          status: RequestState.error,
          errorMessage: failure.errorKey,
        ));
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;

    emit(state.copyWith(isLoadingMore: true));

    final nextPage = state.currentPage + 1;
    final result = await _repository.getSubscriptions(nextPage, pageSize);

    if (isClosed) return;

    switch (result) {
      case Success<List<SubscriptionModel>>(:final data):
        emit(state.copyWith(
          isLoadingMore: false,
          subscriptions: [...state.subscriptions, ...data],
          currentPage: nextPage,
          hasMore: data.length >= pageSize,
        ));
      case Error<List<SubscriptionModel>>():
        emit(state.copyWith(
          isLoadingMore: false,
        ));
    }
  }
}
