import 'package:equatable/equatable.dart';

import '../../../../core/common/request_state.dart';
import '../../data/model/profile_model.dart';

class ProfileState extends Equatable {
  final RequestState requestState;
  final ProfileModel? profile;
  final bool isUpdating;
  final String? errorMessage;

  const ProfileState({
    this.requestState = RequestState.initial,
    this.profile,
    this.isUpdating = false,
    this.errorMessage,
  });

  ProfileState copyWith({
    RequestState? requestState,
    ProfileModel? profile,
    bool? isUpdating,
    String? errorMessage,
  }) {
    return ProfileState(
      requestState: requestState ?? this.requestState,
      profile: profile ?? this.profile,
      isUpdating: isUpdating ?? this.isUpdating,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        requestState,
        profile,
        isUpdating,
        errorMessage,
      ];
}
