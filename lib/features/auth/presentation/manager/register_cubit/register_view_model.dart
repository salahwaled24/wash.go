import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/common/request_state.dart';
import 'register_state.dart';

@injectable
class RegisterViewModel extends Cubit<RegisterState> {
  RegisterViewModel() : super(const RegisterState());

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

    try {
      // TODO: Implement actual repository call
      await Future.delayed(const Duration(seconds: 1));
      emit(state.copyWith(requestState: RequestState.loaded));
    } catch (e) {
      emit(state.copyWith(
        requestState: RequestState.error,
        errorMessage: e.toString(),
      ));
    }
  }
}
