import 'package:equatable/equatable.dart';
import '../../../../../core/common/request_state.dart';

class ResetPasswordState extends Equatable {
  final RequestState requestState;
  final String? errorMessage;
  final String? successMessage;

  const ResetPasswordState({
    this.requestState = RequestState.initial,
    this.errorMessage,
    this.successMessage,
  });

  ResetPasswordState copyWith({
    RequestState? requestState,
    String? errorMessage,
    String? successMessage,
  }) {
    return ResetPasswordState(
      requestState: requestState ?? this.requestState,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
    );
  }

  @override
  List<Object?> get props => [
    requestState,
    errorMessage,
    successMessage,
  ];
}
