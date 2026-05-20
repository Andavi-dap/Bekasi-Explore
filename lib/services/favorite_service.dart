import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  static const key = "favorites";

  static Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key) ?? [];
  }

  static Future<void> addFavorite(String name) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> list = prefs.getStringList(key) ?? [];

    if (!list.contains(name)) {
      list.add(name);
      await prefs.setStringList(key, list);
    }
  }

  static Future<void> removeFavorite(String name) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> list = prefs.getStringList(key) ?? [];

    list.remove(name);
    await prefs.setStringList(key, list);
  }
}