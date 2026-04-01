import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/common/request_state.dart';
import '../../../../../core/common/result.dart';
import '../../../data/repository/auth_repo.dart';
import 'register_state.dart';


@injectable
class RegisterViewModel extends Cubit<RegisterState> {
  final AuthRepository _repository;

  RegisterViewModel(this._repository) : super(const RegisterState());

  Future<void> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required bool agreeToTerms,
  }) async {
    emit(state.copyWith(requestState: RequestState.loading, errorMessage: null));

    if (!agreeToTerms) {
      emit(state.copyWith(requestState: RequestState.error, errorMessage: "يجب الموافقة على الشروط والأحكام"));
      return;
    }

    var result = await _repository.register(phone, fullName, email, password);

    switch (result) {
      case Success<String>():
        emit(state.copyWith(
          requestState: RequestState.loaded,
        ));
      case Error<String>():
        emit(state.copyWith(
            requestState: RequestState.error,
            errorMessage: result.failure.errorKey));
    }
  }
}
