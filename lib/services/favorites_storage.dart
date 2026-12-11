import 'dart:convert';

import 'package:my_first_app/models/meal.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Saves and loads favorite meals on the phone.
// Each favorite is stored as one JSON text inside a list of strings.
class FavoritesStorage {
  static const String _key = 'favorites';

  // Get all saved favorites.
  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    return saved
        .map((text) => Meal.fromJson(jsonDecode(text) as Map<String, dynamic>))
        .toList();
  }

  // Is this meal already a favorite?
  Future<bool> isFavorite(String mealId) async {
    final favorites = await loadFavorites();
    return favorites.any((meal) => meal.id == mealId);
  }

  // Add the meal if it is not a favorite, remove it if it is.
  // Returns true if the meal is a favorite after the change.
  Future<bool> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await loadFavorites();

    final bool alreadyFavorite = favorites.any((m) => m.id == meal.id);
    if (alreadyFavorite) {
      favorites.removeWhere((m) => m.id == meal.id);
    } else {
      favorites.add(meal);
    }

    final List<String> toSave =
        favorites.map((m) => jsonEncode(m.toJson())).toList();
    await prefs.setStringList(_key, toSave);
    return !alreadyFavorite;
  }
}
