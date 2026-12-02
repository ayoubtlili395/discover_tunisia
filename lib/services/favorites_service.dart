import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService extends ChangeNotifier {
  List<String> ids = [];

  bool isFavorite(String id) {
    return ids.contains(id);
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    ids = prefs.getStringList('favoris') ?? [];
    notifyListeners();
  }

  Future<void> toggle(String id) async {
    if (ids.contains(id)) {
      ids.remove(id);
    } else {
      ids.add(id);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favoris', ids);
  }
}

final favoritesService = FavoritesService();