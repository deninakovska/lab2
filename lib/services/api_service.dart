import 'dart:convert';
import "package:http/http.dart" as http;
import '../models/meal.dart';

class ApiService {
  static const baseUrl = "https://www.themealdb.com/api/json/v1/1";

  Future<List<String>> loadCategories() async {
    final response = await http.get(Uri.parse("$baseUrl/categories.php"));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final categories = (data["categories"] as List)
          .map((e) => e["strCategory"] as String)
          .toList();
      return categories;
    }

    return [];
  }

  Future<List<Meal>> loadMealsByCategory(String cat) async {
    final response = await http.get(Uri.parse("$baseUrl/filter.php?c=$cat"));

    if (response.statusCode != 200) return [];

    final data = json.decode(response.body);

    List<Meal> meals = [];

    for (var item in data["meals"]) {
      final id = item["idMeal"];

      final detail = await loadMealDetail(id);
      meals.add(detail);
    }

    return meals;
  }

  Future<Meal> loadMealDetail(String id) async {
    final response = await http.get(Uri.parse("$baseUrl/lookup.php?i=$id"));
    final data = json.decode(response.body);

    return Meal.fromJson(data["meals"][0]);
  }

  Future<Meal?> searchMealByName(String name) async {
    try {
      final response =
      await http.get(Uri.parse("$baseUrl/search.php?s=$name"));

      if (response.statusCode != 200) return null;

      final data = json.decode(response.body);

      if (data["meals"] == null) return null;

      return Meal.fromJson(data["meals"][0]);
    } catch (e) {
      return null;
    }
  }
  Future<Meal?> loadRandomMeal() async {
    final url = Uri.parse("https://www.themealdb.com/api/json/v1/1/random.php");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data["meals"] != null) {
        return Meal.fromJson(data["meals"][0]);
      }
    }
    return null;
  }

}
