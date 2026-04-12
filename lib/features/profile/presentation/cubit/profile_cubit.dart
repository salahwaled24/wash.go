import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/common/request_state.dart';
import '../../../../core/common/result.dart';
import '../../../../core/session/session_manager.dart';
import '../../data/model/profile_model.dart';
import '../../data/repository/profile_repo.dart';
import 'profile_state.dart';

@lazySingleton
class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository _repository;
  final SessionManager _sessionManager;

  ProfileModel? _cachedProfile;

  ProfileCubit(this._repository, this._sessionManager) : super(const ProfileState());

  void clearCache() {
    _cachedProfile = null;
    emit(const ProfileState(requestState: RequestState.guest));
  }

  Future<void> loadProfile({bool forceRefresh = false}) async {
    if (_sessionManager.isGuest) {
      emit(state.copyWith(requestState: RequestState.guest));
      return;
    }

    if (_cachedProfile != null && !forceRefresh) {
      emit(state.copyWith(
        requestState: RequestState.loaded,
        profile: _cachedProfile,
      ));
      return;
    }

    emit(state.copyWith(requestState: RequestState.loading, errorMessage: null));

    final result = await _repository.getProfile();

    switch (result) {
      case Success(data: final data):
        _cachedProfile = data;
        emit(state.copyWith(
          requestState: RequestState.loaded,
          profile: _cachedProfile,
        ));
      case Error(failure: final failure):
        emit(state.copyWith(
          requestState: RequestState.error,
          errorMessage: failure.errorKey,
        ));
    }
  }

  Future<void> updateProfile({
    required String fullName,
    required String email,
    String? profilePicture,
    int? cityId,
  }) async {
    emit(state.copyWith(isUpdating: true, errorMessage: null));

    final result = await _repository.updateProfile(ProfileModel(
      fullName: fullName,
      email: email,
      profilePicture: profilePicture,
      cityId: cityId,
    ));

    switch (result) {
      case Success():
        _cachedProfile = ProfileModel(
          id: _cachedProfile?.id,
          fullName: fullName,
          email: email,
          phoneNumber: _cachedProfile?.phoneNumber,
          profilePicture: profilePicture ?? _cachedProfile?.profilePicture,
          cityName: _cachedProfile?.cityName,
          cityId: cityId ?? _cachedProfile?.cityId,
          registrationDate: _cachedProfile?.registrationDate,
        );
        emit(state.copyWith(
          isUpdating: false,
          profile: _cachedProfile,
        ));
      case Error(failure: final failure):
        emit(state.copyWith(
          isUpdating: false,
          errorMessage: failure.errorKey,
        ));
    }
  }
}
