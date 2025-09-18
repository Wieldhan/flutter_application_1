import 'package:bloc/bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:meta/meta.dart';

part 'logout_event.dart';
part 'logout_state.dart';

class LogoutBloc extends Bloc<LogoutEvent, LogoutState> {
  final FlutterSecureStorage _storage;

  LogoutBloc(this._storage) : super(LogoutInitial()) {
    on<LogoutSubmitted>(_onLogoutSubmitted);
  }

  Future<void> _onLogoutSubmitted(
    LogoutSubmitted event,
    Emitter<LogoutState> emit,
  ) async {
    emit(LogoutLoading());
    try {
      await _storage.delete(key: 'token');
      emit(LogoutSuccess());
    } catch (e) {
      // Handle error here, perhaps emit an error state
      emit(LogoutInitial()); // Or another appropriate state
    }
  }
}
