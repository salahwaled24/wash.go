import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/common/request_state.dart';
import '../../../../../core/common/result.dart';
import '../../../data/repository/auth_repo.dart';
import 'reset_password_state.dart';

@injectable
class ResetPasswordViewModel extends Cubit<ResetPasswordState> {
  final AuthRepository _authRepository;

  ResetPasswordViewModel(this._authRepository)
    : super(const ResetPasswordState());

  Future<void> resetPassword(String phone, String code, String password) async {
    emit(
      state.copyWith(requestState: RequestState.loading, errorMessage: null),
    );

    final result = await _authRepository.resetPassword(phone, code, password);

    switch (result) {
      case Success():
        emit(
          state.copyWith(
            requestState: RequestState.loaded,
            successMessage: result.data,
          ),
        );
        break;
      case Error():
        emit(
          state.copyWith(
            requestState: RequestState.error,
            errorMessage: result.failure.errorKey,
          ),
        );
        break;
    }
  }
}
