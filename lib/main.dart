import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../screens/home_page.dart';
import '../screens/meal_detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meal App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),

      initialRoute: "/home",

      routes: {
        "/home": (context) => const HomePage(),
        "/details": (context) => const MealDetailPageWrapper(),
      },
    );
  }
}

class MealDetailPageWrapper extends StatelessWidget {
  const MealDetailPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final meal = ModalRoute.of(context)!.settings.arguments as Meal;
    return MealDetailPage(meal: meal);
  }
}