import 'package:shared_preferences/shared_preferences.dart';

class Session {
  static Future<String?> token() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("token");
  }

  static Future<String?> role() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("role");
  }

  static Future<int?> customerId() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt("customerId");
  }

  static Future<int?> staffId() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt("staffId");
  }

  static Future<int?> storeId() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt("storeId");
  }
}
