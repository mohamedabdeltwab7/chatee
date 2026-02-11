part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

/// sign in
final class LoginSuccessState extends AuthState {
  String message;
  LoginSuccessState(this.message);
}

final class LoginErrorState extends AuthState {
  String errorMessage;
  LoginErrorState(this.errorMessage);
}

final class LoginLoadingState extends AuthState {}

///sign up
final class SignupSuccessState extends AuthState {
  String message;
  SignupSuccessState(this.message);
}

final class SignupErrorState extends AuthState {
  String errorMessage;
  SignupErrorState(this.errorMessage);
}

final class SignupLoadingState extends AuthState {}
