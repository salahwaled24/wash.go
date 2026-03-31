import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:user_wash_go/features/auth/presentation/manager/send_code_cubit/send_code_state.dart';

import '../../../../../core/common/request_state.dart';
import '../../../../../core/common/result.dart';
import '../../../data/repository/auth_repo.dart';

@injectable
class SendCodeViewModel extends Cubit<SendCodeState> {
  final AuthRepository _sendCodeUseCase;

  SendCodeViewModel(this._sendCodeUseCase) : super(const SendCodeState());

  Future<void> sendCode(String phoneNumber) async {
    emit(
      state.copyWith(requestState: RequestState.loading, errorMessage: null),
    );

    final result = await _sendCodeUseCase.sendCode(phoneNumber);

    switch (result) {
      case Success<int>():
        emit(
          state.copyWith(requestState: RequestState.loaded, otp: result.data),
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
