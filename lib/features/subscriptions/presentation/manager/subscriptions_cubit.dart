import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/features/subscriptions/presentation/manager/subscriptions_state.dart';
import '../../../../core/di/injectable_initializer.dart';
import '../../../../core/session/session_manager.dart';
import '../../../layout/data/model/subscription_model.dart';
import '../../../layout/data/repository/subscription_repo.dart';
import '../../../../core/common/result.dart';
import '../../../../core/common/request_state.dart';

@lazySingleton
class SubscriptionsCubit extends Cubit<SubscriptionsState> {
  final SubscriptionRepository _repository;

  SubscriptionsCubit(this._repository) : super(const SubscriptionsState());

  static SubscriptionsCubit get(context) => BlocProvider.of(context);

  Future<void> initialize() async {
    if (state.isInitialized) return;

    if (getIt<SessionManager>().isGuest) {
      emit(state.copyWith(isGuest: true, isInitialized: true));
      return;
    }

    emit(
      state.copyWith(
        currentState: RequestState.loading,
        allState: RequestState.loading,
      ),
    );

    final results = await Future.wait([
      _repository.getCurrentSubscriptions(),
      _repository.getSubscriptions(
        1,
        100,
      ), // Request a large page for 'all' mapping or typical pagination
    ]);

    final currentResult = results[0];
    final allResult = results[1];

    if (isClosed) return;
    List<SubscriptionModel> currentSubs = [];
    RequestState newCurrentState = RequestState.error;
    switch (currentResult) {
      case Success<List<SubscriptionModel>>(:final data):
        currentSubs = data.map((e) => e.copyWith(isPrevious: false)).toList();
        newCurrentState = RequestState.loaded;
      case Error<List<SubscriptionModel>>(:final failure):
        print("erorrr//  $failure.errorkey ");
        newCurrentState = RequestState.error;
    }
    List<SubscriptionModel> allSubs = [];
    RequestState newAllState = RequestState.error;
    switch (allResult) {
      case Success<List<SubscriptionModel>>(:final data):
        allSubs = data.map((e) => e.copyWith(isPrevious: true)).toList();
        newAllState = RequestState.loaded;
      case Error<List<SubscriptionModel>>(:final failure):
        print("erorr//     $failure.errorkey");
        newAllState = RequestState.error;
    }

    emit(
      state.copyWith(
        currentSubscriptions: currentSubs,
        allSubscriptions: allSubs,
        currentState: newCurrentState,
        allState: newAllState,
        isInitialized: true,
      ),
    );
  }

  void toggleExpand(int id) {
    if (state.currentState == RequestState.loaded) {
      final currentList = state.currentSubscriptions.map((e) {
        if (e.id == id) {
          return e.copyWith(isExpanded: !e.isExpanded);
        }
        return e;
      }).toList();
      emit(state.copyWith(currentSubscriptions: currentList));
    }
  }

  void scheduleAppointment(int id, DateTime datetime) {
    if (state.currentState == RequestState.loaded) {
      final currentList = state.currentSubscriptions.map((e) {
        if (e.id == id) {
          return e.copyWith(
            nextAppointment: datetime,
            isExpanded: false, // Do not expand anymore
          );
        }
        return e;
      }).toList();
      emit(state.copyWith(currentSubscriptions: currentList));
    }
  }
}
