import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_wash_go/features/contact_us/data/repositry/suppoert_repo.dart';
import 'package:user_wash_go/features/contact_us/presentation/support_model.dart';
import 'supportstates.dart';

class SupportCubit extends Cubit<SupportStates> {
  final SupportRepository repository;

  SupportCubit(this.repository) : super(SupportInitialState());

  Future<void> supportUs({
    required String subject,
    required String content,
  }) async {
    emit(SupportLoadingState());

    try {
      final response = await repository.supportUs(
        SupportRequest(subject: subject, content: content),
      );
      print("successsssssssssss");

      emit(SupportSuccessState(response.message));
    } catch (e) {
      emit(SupportErrorState(e.toString()));
    }
  }
}
