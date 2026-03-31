import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/common/request_state.dart';
import '../../../../../core/common/result.dart';
import '../../../data/repository/auth_repo.dart';
import 'verify_code_state.dart';

@injectable
class VerifyCodeViewModel extends Cubit<VerifyCodeState> {
  final AuthRepository _authRepository;

  VerifyCodeViewModel(this._authRepository) : super(const VerifyCodeState());

  Future<void> verifyCode(String phoneNumber, String code) async {
    emit(
      state.copyWith(requestState: RequestState.loading, errorMessage: null),
    );

    final result = await _authRepository.verifyCode(phoneNumber, code);

    switch (result) {
      case Success():
        emit(
          state.copyWith(
            requestState: RequestState.loaded,
            loginResponse: result.data,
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
