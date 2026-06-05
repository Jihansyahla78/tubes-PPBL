import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TentorPreferences {
  TentorPreferences._();

  static const _keyLastSection = 'tentor_last_section';
  static const _keyThemeMode = 'tentor_theme_mode';
  static const _keyLastVisit = 'tentor_last_visit';
  static const _keyFavoriteSubject = 'tentor_favorite_subject';
  static const _keyDefaultView = 'tentor_default_view';
  static const _keyNotifyEnabled = 'tentor_notify_enabled';

  static Future<SharedPreferences> _prefs() async {
    return SharedPreferences.getInstance();
  }

  static Future<String> getLastSection() async {
    final prefs = await _prefs();
    return prefs.getString(_keyLastSection) ?? 'Belum ada aktivitas';
  }

  static Future<void> setLastSection(String section) async {
    final prefs = await _prefs();
    await prefs.setString(_keyLastSection, section);
    await setLastVisit(DateTime.now());
  }

  static Future<String> getThemeMode() async {
    final prefs = await _prefs();
    return prefs.getString(_keyThemeMode) ?? 'Terang';
  }

  static Future<void> setThemeMode(String themeMode) async {
    final prefs = await _prefs();
    await prefs.setString(_keyThemeMode, themeMode);
  }

  static Future<String> getLastVisit() async {
    final prefs = await _prefs();
    return prefs.getString(_keyLastVisit) ?? '';
  }

  static Future<void> setLastVisit(DateTime dateTime) async {
    final prefs = await _prefs();
    await prefs.setString(_keyLastVisit, dateTime.toIso8601String());
  }

  static Future<String> getLastVisitLabel() async {
    final raw = await getLastVisit();
    if (raw.isEmpty) return 'Belum pernah membuka dashboard';

    final dateTime = DateTime.tryParse(raw);
    if (dateTime == null) return 'Data tanggal tidak valid';

    return DateFormat('EEEE, dd MMM yyyy HH:mm', 'id').format(dateTime);
  }

  static Future<String> getFavoriteSubject() async {
    final prefs = await _prefs();
    return prefs.getString(_keyFavoriteSubject) ?? 'Tidak ada favorit';
  }

  static Future<void> setFavoriteSubject(String subject) async {
    final prefs = await _prefs();
    await prefs.setString(_keyFavoriteSubject, subject);
  }

  static Future<String> getDefaultView() async {
    final prefs = await _prefs();
    return prefs.getString(_keyDefaultView) ?? 'dashboard';
  }

  static Future<void> setDefaultView(String view) async {
    final prefs = await _prefs();
    await prefs.setString(_keyDefaultView, view);
  }

  static Future<bool> getNotifyEnabled() async {
    final prefs = await _prefs();
    return prefs.getBool(_keyNotifyEnabled) ?? true;
  }

  static Future<void> setNotifyEnabled(bool enabled) async {
    final prefs = await _prefs();
    await prefs.setBool(_keyNotifyEnabled, enabled);
  }
}
