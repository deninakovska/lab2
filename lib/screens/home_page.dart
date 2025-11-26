import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../widgets/meal_grid.dart';
import 'meal_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService _api = ApiService();
  List<Meal> _meals = [];
  List<Meal> _filteredMeals = [];
  bool _isLoading = true;
  bool _isSearching = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  void loadMeals() async {
    final meals = await _api.loadMealsByCategory("Beef");

    setState(() {
      _meals = meals;
      _filteredMeals = meals;
      _isLoading = false;
    });
  }

  void _filterMeals(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredMeals = _meals;
      } else {
        _filteredMeals = _meals
            .where((meal) =>
            meal.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  Future<void> _searchInAPI(String q) async {
    setState(() => _isSearching = true);

    final meal = await _api.searchMealByName(q);

    setState(() {
      _isSearching = false;
      _filteredMeals = meal == null ? [] : [meal];
    });
  }
  void _openRandomMeal() async {
    final randomMeal = await _api.loadRandomMeal();
    if (randomMeal != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MealDetailPage(meal: randomMeal),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50,

      appBar: AppBar(
        backgroundColor: Colors.lightBlue.shade50,
        elevation: 0,
        title: const Text(
          "Meals",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          OutlinedButton(
            onPressed: _openRandomMeal,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.indigo, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
            ),
            child: const Text(
              "Get Random Recipe",
              style: TextStyle(
                color: Colors.indigo,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],


      ),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search meals...",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onChanged: _filterMeals,
            ),
          ),
          Expanded(
            child: _filteredMeals.isEmpty && _searchQuery.isNotEmpty
                ? _emptyState()
                : Padding(
              padding: const EdgeInsets.all(12),
              child: MealGrid(meals: _filteredMeals),
            ),
          )
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          const Text("No meals found", style: TextStyle(fontSize: 18)),
          const SizedBox(height: 16),
          TextButton(
            onPressed:
            _isSearching ? null : () => _searchInAPI(_searchQuery),
            child: _isSearching
                ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
                : const Text("Search in API"),
          )
        ],
      ),
    );
  }
}
