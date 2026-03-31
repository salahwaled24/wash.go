import 'package:equatable/equatable.dart';
import '../../../../../core/common/request_state.dart';
import '../../../data/model/login_response_model.dart';

class VerifyCodeState extends Equatable {
  final RequestState requestState;
  final String? errorMessage;
  final LoginResponseModel? loginResponse;

  const VerifyCodeState({
    this.requestState = RequestState.initial,
    this.errorMessage,
    this.loginResponse,
  });

  VerifyCodeState copyWith({
    RequestState? requestState,
    String? errorMessage,
    LoginResponseModel? loginResponse,
  }) {
    return VerifyCodeState(
      requestState: requestState ?? this.requestState,
      errorMessage: errorMessage ?? this.errorMessage,
      loginResponse: loginResponse ?? this.loginResponse,
    );
  }

  @override
  List<Object?> get props => [
    requestState,
    errorMessage,
    loginResponse,
  ];
}
