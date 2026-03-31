
import '../../../../../core/common/request_state.dart';
import '../../../data/model/login_response_model.dart';

class LoginState {
  final RequestState requestState;
  final LoginResponseModel? user;
  final String? errorMessage;

  const LoginState({
    this.requestState = RequestState.initial,
    this.user,
    this.errorMessage,
  });

  LoginState copyWith({
    RequestState? requestState,
    LoginResponseModel? user,
    String? errorMessage,
  }) {
    return LoginState(
      requestState: requestState ?? this.requestState,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}