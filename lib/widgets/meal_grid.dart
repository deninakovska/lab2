import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../screens/meal_detail_page.dart';

class MealGrid extends StatelessWidget {
  final List<Meal> meals;

  const MealGrid({super.key, required this.meals});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: meals.length,
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
      itemBuilder: (context, i) {
        final meal = meals[i];
        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => MealDetailPage(meal: meal)),
          ),
          child: Card(
              child: Column(
                  children: [
              Expanded(child: Image.network(meal.img)),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
            meal.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        ],
        ),
        ),
        );
      },
    );
  }
}