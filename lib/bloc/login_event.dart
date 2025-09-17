part of 'login_bloc.dart';

@immutable
sealed class LoginEvent {}

class LoginSubmitted extends LoginEvent {
  final String identifier;
  final String password;
  LoginSubmitted({required this.identifier, required this.password});
}
