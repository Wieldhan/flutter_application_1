part of 'logout_bloc.dart';

@immutable
sealed class LogoutEvent {}

final class LogoutSubmitted extends LogoutEvent {
  LogoutSubmitted();
}
