import '../../../../../core/common/request_state.dart';
import '../../../data/model/login_response_model.dart';

class RegisterState {
  final RequestState requestState;
  final String? errorMessage;
  final LoginResponseModel? user;

  const RegisterState({
    this.requestState = RequestState.initial,
    this.errorMessage,
    this.user,
  });

  RegisterState copyWith({
    RequestState? requestState,
    String? errorMessage,
    LoginResponseModel? user,
  }) {
    return RegisterState(
      requestState: requestState ?? this.requestState,
      errorMessage: errorMessage ?? this.errorMessage,
      user: user ?? this.user,
    );
  }
}
