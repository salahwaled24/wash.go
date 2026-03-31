part of 'onboarding_cubit.dart';

abstract class OnboardingState {}

class OnboardingInitial extends OnboardingState {}

class OnboardingPageChange extends OnboardingState {
  final int pageIndex;
  
  OnboardingPageChange(this.pageIndex);
}

class OnboardingFinished extends OnboardingState {}
