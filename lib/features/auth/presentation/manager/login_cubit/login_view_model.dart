import 'package:bloc/bloc.dart';

import 'package:injectable/injectable.dart';

import '../../../../../core/common/request_state.dart';
import '../../../../../core/common/result.dart';
import '../../../../../core/error/failure.dart';

import '../../../../../core/service/shared_pref_helper.dart';
import '../../../../../core/session/session_manager.dart';
import '../../../../../core/di/injectable_initializer.dart';
import '../../../../../core/utils/constant_manager.dart';
import '../../../../profile/presentation/cubit/profile_cubit.dart';
import '../../../data/model/login_response_model.dart';
import '../../../data/repository/auth_repo.dart';
import 'login_state.dart';

@injectable
class LoginViewModel extends Cubit<LoginState> {
  final AuthRepository repository;

  LoginViewModel(this.repository) : super(const LoginState());

  Future<void> login({required String phone, required String password}) async {
    emit(state.copyWith(requestState: RequestState.loading, errorMessage: null));

    final result = await repository.login(phone, password);

    switch (result) {
      case Success<LoginResponseModel>():
        final sessionManager = getIt.get<SessionManager>();
        final profileCubit = getIt.get<ProfileCubit>();
        await sessionManager.login(result.data.token);
        profileCubit.loadProfile(forceRefresh: true);
        emit(state.copyWith(requestState: RequestState.loaded, user: result.data));

        break;

      case Error<LoginResponseModel>():
        emit(state.copyWith(
          requestState: RequestState.error,
          errorMessage: result.failure.errorKey,
        ));
        break;
    }
  }
}
