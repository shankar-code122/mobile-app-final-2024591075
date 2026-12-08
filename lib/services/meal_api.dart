import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recipe_explorer/models/category.dart';
import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/services/meal_exception.dart';

/// Talks to TheMealDB. Docs: https://themealdb.com/documentation
class MealApi {
  static const String _host = 'www.themealdb.com';
  static const String _basePath = '/api/json/v1/1';

  /// Home screen: all categories.
  Future<List<Category>> fetchCategories() async {
    final data = await _getJson('categories.php');
    final List<dynamic> list = data['categories'] as List<dynamic>? ?? [];
    return list
        .map((item) => Category.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Meal list screen: meals in one category (only id, name, thumbnail).
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _getJson('filter.php', {'c': category});
    return _toMealList(data['meals']);
  }

  /// Detail screen: the full recipe of one meal.
  Future<Meal> fetchMealById(String id) async {
    final data = await _getJson('lookup.php', {'i': id});
    final List<Meal> meals = _toMealList(data['meals']);
    if (meals.isEmpty) {
      throw const MealException('Meal not found.');
    }
    return meals.first;
  }

  /// Search screen: an empty list means "nothing found".
  Future<List<Meal>> searchMeals(String name) async {
    final data = await _getJson('search.php', {'s': name});
    return _toMealList(data['meals']);
  }

  /// "meals" is null when nothing is found, so we check for null here
  /// and return an empty list instead of crashing.
  List<Meal> _toMealList(dynamic meals) {
    if (meals == null) return [];
    return (meals as List<dynamic>)
        .map((item) => Meal.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Sends the GET request and returns the decoded JSON.
  /// Throws a MealException with a friendly message when something fails.
  Future<Map<String, dynamic>> _getJson(
    String endpoint, [
    Map<String, String>? query,
  ]) async {
    final Uri url = Uri.https(_host, '$_basePath/$endpoint', query);

    final http.Response response;
    try {
      response = await http.get(url).timeout(const Duration(seconds: 10));
    } on TimeoutException {
      throw const MealException('The server is too slow. Please try again.');
    } catch (_) {
      throw const MealException(
        'No internet connection. Please check your network.',
      );
    }

    if (response.statusCode != 200) {
      throw MealException('Server error (${response.statusCode}).');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}