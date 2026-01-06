import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  static Future<void> saveStudentData({
    required String name,
    required String college,
    required String city,
    required String phone,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isRegistered', true);
    await prefs.setString('name', name);
    await prefs.setString('college', college);
    await prefs.setString('city', city);
    await prefs.setString('phone', phone);
  }

  static Future<bool> isStudentRegistered() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isRegistered') ?? false;
  }

  static Future<Map<String, String>> getStudentData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.getString('name') ?? '',
      'college': prefs.getString('college') ?? '',
      'city': prefs.getString('city') ?? '',
      'phone': prefs.getString('phone') ?? '',
    };
  }

  static Future<void> clearStudentData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
