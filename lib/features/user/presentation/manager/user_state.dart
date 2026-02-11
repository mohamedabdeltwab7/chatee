part of 'user_cubit.dart';

@immutable
sealed class UserState {}

final class UserInitial extends UserState {}
/// add user
final class AddUserSuccessState extends UserState {
  String message;
  AddUserSuccessState(this.message);
}

final class AddUserLoadingState extends UserState {}

final class AddUserErrorState extends UserState {
  String message;
  AddUserErrorState(this.message);
}
/// get user

final class GetUserSuccessState extends UserState {
  UserModel user;
  GetUserSuccessState(this.user);
}

final class GetUserLoadingState extends UserState {}

final class GetUserErrorState extends UserState {
  String message;
  GetUserErrorState(this.message);
}


