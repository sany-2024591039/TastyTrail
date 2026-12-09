import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Send a GET request and turn the response into a list of JSON objects.
  Future<List<Map<String, dynamic>>> _get(String path, String key,
      [Map<String, String>? parameters]) async {
    final uri = Uri.parse('$baseUrl/$path').replace(queryParameters: parameters);
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) throw Exception('Request failed');
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final items = json[key];
    if (items == null) return [];
    return (items as List).map((item) => Map<String, dynamic>.from(item as Map)).toList();
  }

  Future<List<Category>> categories() async =>
      (await _get('categories.php', 'categories')).map(Category.fromJson).toList();
  Future<List<Meal>> byCategory(String name) async =>
      (await _get('filter.php', 'meals', {'c': name})).map(Meal.fromJson).toList();
  Future<List<Meal>> search(String query) async =>
      (await _get('search.php', 'meals', {'s': query})).map(Meal.fromJson).toList();
  Future<List<Meal>> byArea(String area) async =>
      (await _get('filter.php', 'meals', {'a': area})).map(Meal.fromJson).toList();
  Future<List<String>> areas() async => (await _get('list.php', 'meals', {'a': 'list'}))
      .map((item) => item['strArea']?.toString() ?? '').where((s) => s.isNotEmpty).toList();
  Future<Meal> detail(String id) async {
    final result = await _get('lookup.php', 'meals', {'i': id});
    if (result.isEmpty) throw Exception('Meal not found');
    return Meal.fromJson(result.first);
  }
  Future<Meal> random() async {
    final result = await _get('random.php', 'meals');
    if (result.isEmpty) throw Exception('Meal not found');
    return Meal.fromJson(result.first);
  }
}
