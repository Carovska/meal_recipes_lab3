
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesService {
  static const String favoritesKey = 'favorite_meals';

  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(favoritesKey) ?? [];

    return data.map((item) {
      return Meal.fromJson(jsonDecode(item));
    }).toList();
  }

  Future<void> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    final exists = favorites.any((item) => item.id == meal.id);

    if (exists) {
      favorites.removeWhere((item) => item.id == meal.id);
    } else {
      favorites.add(meal);
    }

    final data = favorites.map((item) {
      return jsonEncode({
        'idMeal': item.id,
        'strMeal': item.name,
        'strMealThumb': item.image,
      });
    }).toList();

    await prefs.setStringList(favoritesKey, data);
  }

  Future<bool> isFavorite(String mealId) async {
    final favorites = await getFavorites();
    return favorites.any((meal) => meal.id == mealId);
  }
}

