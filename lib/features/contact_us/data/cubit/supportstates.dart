abstract class SupportStates {}

class SupportInitialState extends SupportStates {}

class SupportLoadingState extends SupportStates {}

class SupportSuccessState extends SupportStates {
  final String message;

  SupportSuccessState(this.message);
}

class SupportErrorState extends SupportStates {
  final String error;

  SupportErrorState(this.error);
}
