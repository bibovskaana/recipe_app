import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';

class MealService {
  static const _base = 'www.themealdb.com';

  Future<List<dynamic>> _get(String file, String key,
      [Map<String, String>? params]) async {
    final uri = Uri.https(_base, '/api/json/v1/1/$file', params);
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Грешка ${response.statusCode}');
    }
    return jsonDecode(response.body)[key] ?? [];
  }

  Future<List<Category>> categories() async {
    final data = await _get('categories.php', 'categories');
    return data.map((e) => Category.fromJson(e)).toList();
  }

  Future<List<Meal>> mealsByCategory(String category) async {
    final data = await _get('filter.php', 'meals', {'c': category});
    return data.map((e) => Meal.fromJson(e)).toList();
  }

  Future<List<Meal>> search(String query, String category) async {
    final data = await _get('search.php', 'meals', {'s': query});
    return data
        .where((e) => e['strCategory'] == category)
        .map((e) => Meal.fromJson(e))
        .toList();
  }

  Future<Recipe> recipe(String id) async {
    final data = await _get('lookup.php', 'meals', {'i': id});
    return Recipe.fromJson(data.first);
  }

  Future<Recipe> randomRecipe() async {
    final data = await _get('random.php', 'meals');
    return Recipe.fromJson(data.first);
  }
}