import 'package:equatable/equatable.dart';

class SignUpState extends Equatable {
  final bool isLoading;
  final bool isFormValid;
  final String? error;
  final bool? signUpSuccess;

  const SignUpState({
    this.isLoading = false,
    this.isFormValid = false,
    this.signUpSuccess = false,
    this.error,
  });

  SignUpState copyWith({bool? isLoading, bool? isFormValid,bool? signUpSuccess, String? error}) {
    return SignUpState(
      isLoading: isLoading ?? this.isLoading,
      isFormValid: isFormValid ?? this.isFormValid,
      signUpSuccess: signUpSuccess ?? this.signUpSuccess,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, isFormValid,signUpSuccess, error];
}

class SignUpSuccessState extends SignUpState {}

