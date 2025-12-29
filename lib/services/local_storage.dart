import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const _complaintsKey = 'complaints';

  static Future<SharedPreferences> _prefs() async {
    return await SharedPreferences.getInstance();
  }

  static Future<List<String>> readComplaintsRaw() async {
    final prefs = await _prefs();
    return prefs.getStringList(_complaintsKey) ?? [];
  }

  static Future<void> writeComplaintsRaw(List<String> raw) async {
    final prefs = await _prefs();
    await prefs.setStringList(_complaintsKey, raw);
  }

  static Future<void> clearAll() async {
    final prefs = await _prefs();
    await prefs.remove(_complaintsKey);
  }
}
