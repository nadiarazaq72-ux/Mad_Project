import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

class UserService {
  static const _key = 'user_profile';

  static Future<UserProfile?> load() async {
    final sp = await SharedPreferences.getInstance();
    final s = sp.getString(_key);
    if (s == null) return null;
    try {
      return UserProfile.fromRawJson(s);
    } catch (_) {
      return null;
    }
  }

  static Future<void> save(UserProfile profile) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_key, profile.toRawJson());
  }

  static Future<void> clear() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_key);
  }
}
