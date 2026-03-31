import 'package:equatable/equatable.dart';

import '../../../../../core/common/request_state.dart';

class SendCodeState extends Equatable {
  final RequestState requestState;
  final String? errorMessage;
  final int? otp;

  const SendCodeState({
    this.requestState = RequestState.initial,
    this.errorMessage,
    this.otp,
  });

  SendCodeState copyWith({
    RequestState? requestState,
    String? errorMessage,
    int? otp,
  }) {
    return SendCodeState(
      requestState: requestState ?? this.requestState,
      errorMessage: errorMessage,
      otp: otp ?? this.otp,
    );
  }

  @override
  List<Object?> get props => [
    requestState,
    errorMessage,
    otp,
  ];
}