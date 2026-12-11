import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static Future<void> saveDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', value);
  }
}
