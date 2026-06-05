import 'package:shared_preferences/shared_preferences.dart';

class AdminSession {
  static const String keyLogin = "is_login";
  static const String keyAdminName = "admin_name";

  // simpan login
  static Future<void> login(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyLogin, true);
    await prefs.setString(keyAdminName, name);
  }

  // cek login
  static Future<bool> isLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyLogin) ?? false;
  }

  // ambil nama admin
  static Future<String> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyAdminName) ?? "Admin";
  }

  // logout
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}