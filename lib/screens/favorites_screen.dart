import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../widgets/common.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Meal> meals;
  final ValueChanged<Meal> openMeal;
  const FavoritesScreen({super.key, required this.meals, required this.openMeal});
  @override
  Widget build(BuildContext context) => meals.isEmpty
    ? const EmptyPanel(icon: Icons.favorite_border, title: 'Your personal cookbook', message: 'Tap the heart on a recipe to save it here.')
    : ListView.builder(padding: const EdgeInsets.all(20), itemCount: meals.length,
        itemBuilder: (context, i) => MealTile(meal: meals[i], saved: true, onTap: () => openMeal(meals[i])));
}
