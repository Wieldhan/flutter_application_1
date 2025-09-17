part of 'login_bloc.dart';

@immutable
sealed class LoginState {}

class LoginInitial extends LoginState {
  final String? lastUsername; // misalnya simpan username terakhir
  LoginInitial({this.lastUsername});
}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final LoginResponse data;
  LoginSuccess(this.data);
}

class LoginFailed extends LoginState {
  final String message;
  LoginFailed(this.message);
}
