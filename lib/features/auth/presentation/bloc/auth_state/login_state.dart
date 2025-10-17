import 'package:equatable/equatable.dart';

class LoginState extends Equatable {
  final bool isLoading;
  final bool isFormValid;
  final bool? loginSuccess;
  final String? error;

  const LoginState({
    this.isLoading = false,
    this.isFormValid = false,
    this.loginSuccess = false,
    this.error,
  });

  LoginState copyWith({bool? isLoading,bool? loginSuccess, bool? isFormValid, String? error}) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      isFormValid: isFormValid ?? this.isFormValid,
      loginSuccess: loginSuccess ?? this.loginSuccess,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, isFormValid,loginSuccess, error];
}

class LoginSuccessState extends LoginState {}
