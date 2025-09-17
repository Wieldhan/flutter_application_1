import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/login_request_model.dart';
import 'package:flutter_application_1/models/login_response_model.dart';
import 'package:flutter_application_1/services/api_service.dart';
import 'package:flutter_application_1/utils/session_manager.dart';
import 'package:meta/meta.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthService auth;
  LoginBloc(this.auth) : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());

    final request = LoginRequest(
      identifier: event.identifier,
      password: event.password,
    );

    final result = await auth.login(request);

    result.fold(
      (failure) => emit(LoginFailed(failure)), // failure itu String
      (loginData) {
        final sessionManager = SessionManager();
        sessionManager.saveSession(loginData.accessToken);
        emit(LoginSuccess(loginData));
      },
    );
  }
}
