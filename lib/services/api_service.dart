import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}

class ApiService {
  static const _host = 'www.themealdb.com';
  static const _basePath = '/api/json/v1/1';

  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<Map<String, dynamic>> _get(
    String endpoint, [
    Map<String, String>? query,
  ]) async {
    final uri = Uri.https(_host, '$_basePath/$endpoint', query);
    final http.Response response;
    try {
      response = await _client.get(uri).timeout(const Duration(seconds: 15));
    } catch (_) {
      throw const ApiException('Нема конекција со серверот.');
    }
    if (response.statusCode != 200) {
      throw ApiException('Грешка од серверот (${response.statusCode}).');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  /// categories.php
  Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');
    final list = data['categories'] as List<dynamic>? ?? [];
    return list
        .map((e) => Category.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// filter.php?c={category}
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _get('filter.php', {'c': category});
    return _parseMeals(data);
  }

  /// search.php?s={query}; резултатите се од сите категории, па ако е
  /// зададена [category] се задржуваат само јадењата од неа.
  Future<List<Meal>> searchMeals(String query, {String? category}) async {
    final data = await _get('search.php', {'s': query});
    final meals = _parseMeals(data);
    if (category == null) return meals;
    return meals
        .where((m) => m.category?.toLowerCase() == category.toLowerCase())
        .toList();
  }

  /// lookup.php?i={id}
  Future<MealDetail> fetchMealDetail(String id) async {
    final data = await _get('lookup.php', {'i': id});
    return _parseSingleMeal(data);
  }

  /// random.php
  Future<MealDetail> fetchRandomMeal() async {
    final data = await _get('random.php');
    return _parseSingleMeal(data);
  }

  // "meals" е null кога нема резултати.
  List<Meal> _parseMeals(Map<String, dynamic> data) {
    final list = data['meals'];
    if (list is! List) return [];
    return list.map((e) => Meal.fromJson(e as Map<String, dynamic>)).toList();
  }

  MealDetail _parseSingleMeal(Map<String, dynamic> data) {
    final list = data['meals'];
    if (list is! List || list.isEmpty) {
      throw const ApiException('Рецептот не е пронајден.');
    }
    return MealDetail.fromJson(list.first as Map<String, dynamic>);
  }
}
