import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoriteStore {
  static const key = 'tasty_trail_favorites';
  final SharedPreferences prefs;
  FavoriteStore(this.prefs);

  List<Meal> load() {
    final meals = <Meal>[];
    for (final item in prefs.getStringList(key) ?? <String>[]) {
      try {
        meals.add(Meal.fromJson(Map<String, dynamic>.from(jsonDecode(item) as Map)));
      } catch (_) {
        // Skip an invalid saved record rather than crashing the app.
      }
    }
    return meals;
  }

  Future<void> save(List<Meal> meals) async {
    final ok = await prefs.setStringList(key, meals.map((meal) => jsonEncode(meal.toJson())).toList());
    if (!ok) throw Exception('Could not save favorites');
  }
}
