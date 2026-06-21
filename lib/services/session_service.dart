import 'package:shared_preferences/shared_preferences.dart';

class SessionService {
  static const String _loginKey = 'is_logged_in';

  Future<void> saveLoginSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loginKey, true);
  }

  Future<bool> isLoggedIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loginKey) ?? false;
  }

  Future<void> clearSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loginKey);
  }
}