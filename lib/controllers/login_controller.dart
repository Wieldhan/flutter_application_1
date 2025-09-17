import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/login_request_model.dart';
import '../services/api_service.dart';

class LoginController {
  final AuthService apiService;
  final FlutterSecureStorage storage;

  LoginController({required this.apiService, required this.storage});

  Future<String?> login(String identifier, String password) async {
    final request = LoginRequest(identifier: identifier, password: password);
    final result = await apiService.login(request);

    return result.fold((error) async => error, (response) async {
      await storage.write(key: 'token', value: response.token);
      return null;
    });
  }

  Future<void> logout() async {
    await storage.delete(key: 'token');
  }
}
