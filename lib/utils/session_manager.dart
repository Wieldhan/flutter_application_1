import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constant.dart';

class SessionManager {
  Future<void> saveSession(String accessToken) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(AppConstant.tokenKey, accessToken);
  }

  Future<String> getAccessToken() async {
    final pref = await SharedPreferences.getInstance();
    final accessToken = pref.getString(AppConstant.tokenKey);
    return accessToken ?? '';
  }

  Future<void> removeAccessToken() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove(AppConstant.tokenKey);
  }
}
