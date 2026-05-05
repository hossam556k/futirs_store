import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static late SharedPreferences prefs;

  static init() async {
    prefs = await SharedPreferences.getInstance();
  }

  // SET
  static Future<bool> setData(String key, dynamic value) async {
    if (value is bool) return await prefs.setBool(key, value);
    return false;
  }

  // GET
  static bool? getData(String key) {
    return prefs.getBool(key);
  }
}