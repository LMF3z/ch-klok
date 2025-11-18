import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static Future<bool> saveString(String key, String value) async {
    final pref = await SharedPreferences.getInstance();
    return pref.setString(key, value);
  }

  static Future<String?> getString(String key) async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(key);
  }

  static Future<bool> removeKey(String key) async {
    final pref = await SharedPreferences.getInstance();
    return pref.remove(key);
  }

  static Future<bool> clearAll() async {
    final pref = await SharedPreferences.getInstance();
    return pref.clear();
  }

  static Future<bool> updateKey(String key, String value) async {
    final before = await getString(key);

    if (before == null) {
      return false;
    }

    final pref = await SharedPreferences.getInstance();

    return pref.setString(key, value);
  }
}
