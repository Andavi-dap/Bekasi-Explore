import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  static Future<void> saveUser(String name, int points) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', name);
    await prefs.setInt('points', points);
  }

  static Future<Map<String, dynamic>> getUser() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      "name": prefs.getString('name') ?? "Guest",
      "points": prefs.getInt('points') ?? 0,
    };
  }

  // 🔥 LEVEL AUTO
  static int getLevel(int points) {
    return (points ~/ 1000) + 1;
  }

  // 🔥 PROGRESS BAR
  static double getProgress(int points) {
    int current = points % 1000;
    return current / 1000;
  }
}