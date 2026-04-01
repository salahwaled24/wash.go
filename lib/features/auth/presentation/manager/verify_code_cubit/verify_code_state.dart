import 'package:equatable/equatable.dart';
import '../../../../../core/common/request_state.dart';

class VerifyCodeState extends Equatable {
  final RequestState requestState;
  final String? errorMessage;

  const VerifyCodeState({
    this.requestState = RequestState.initial,
    this.errorMessage,
  });

  VerifyCodeState copyWith({
    RequestState? requestState,
    String? errorMessage,
  }) {
    return VerifyCodeState(
      requestState: requestState ?? this.requestState,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    requestState,
    errorMessage,
  ];
}
