import 'package:flutter/material.dart';
import '../models/meal.dart';

class MealDetailPage extends StatelessWidget {
  final Meal meal;

  const MealDetailPage({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50, left: 16),
              child: Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon:
                  const Icon(Icons.arrow_back, color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Image.network(meal.img, height: 200),
            const SizedBox(height: 20),
            Text(
              meal.name,
              style:
              const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("Category: ${meal.category}",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            _detailData(meal),
          ],
        ),
      ),
    );
  }

  Widget _detailData(Meal meal) {
    return Container(
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Information",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _info("Name", meal.name),
          _info("Category", meal.category),
          const SizedBox(height: 16),
          const Text("Ingredients",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          for (int i = 0; i < meal.ingredients.length; i++)
            Text("${meal.ingredients[i]}: ${meal.measures[i]}"),
          const SizedBox(height: 16),
          const Text("Instructions",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text(meal.instructions),
        ],
      ),
    );
  }

  Widget _info(String label, String value) {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        );
    }
}