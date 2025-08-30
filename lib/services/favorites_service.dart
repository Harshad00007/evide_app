import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const _key = "favorites";


  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }


  Future<void> toggleFavorite(String stopId) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getStringList(_key) ?? [];

    if (current.contains(stopId)) {
      current.remove(stopId);
    } else {
      current.add(stopId);
    }

    await prefs.setStringList(_key, current);
  }


  Future<bool> isFavorite(String stopId) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getStringList(_key) ?? [];
    return current.contains(stopId);
  }
}
