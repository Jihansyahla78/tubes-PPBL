import 'package:shared_preferences/shared_preferences.dart';

class StudentSession {
  static const String keyStudentId = "student_id";
  static const String keyStudentName = "student_name";
  static const String keyStudentEmail = "student_email";
  static const String keyIsLogin = "is_student_login";

  // Login
  static Future<void> login(int id, String name, String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(keyStudentId, id);
    await prefs.setString(keyStudentName, name);
    await prefs.setString(keyStudentEmail, email);
    await prefs.setBool(keyIsLogin, true);
  }

  // Check login
  static Future<bool> isLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyIsLogin) ?? false;
  }

  // Get student ID
  static Future<int?> getId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(keyStudentId);
  }

  // Get student Name
  static Future<String> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyStudentName) ?? "Siswa";
  }

  // Get student Email
  static Future<String> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyStudentEmail) ?? "";
  }

  // Logout
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyStudentId);
    await prefs.remove(keyStudentName);
    await prefs.remove(keyStudentEmail);
    await prefs.remove(keyIsLogin);
  }
}
