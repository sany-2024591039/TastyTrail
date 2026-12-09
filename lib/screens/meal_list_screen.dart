import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../widgets/common.dart';

class MealListScreen extends StatefulWidget {
  final String title;
  final Future<List<Meal>> Function() load;
  final ValueChanged<Meal> openMeal;
  const MealListScreen({super.key, required this.title, required this.load, required this.openMeal});
  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  late Future<List<Meal>> meals;
  @override
  void initState() { super.initState(); meals = widget.load(); }
  Future<void> refresh() async {
    final next = widget.load();
    setState(() => meals = next);
    try { await next; } catch (_) {}
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(widget.title)),
    body: FutureBuilder<List<Meal>>(future: meals, builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
      if (snapshot.hasError) return ErrorPanel(retry: refresh);
      final items = snapshot.data ?? [];
      if (items.isEmpty) return const EmptyPanel(icon: Icons.search_off, title: 'No meals found', message: 'Try another category or area.');
      return RefreshIndicator(onRefresh: refresh, child: ListView.builder(physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16), itemCount: items.length, itemBuilder: (context, i) => MealTile(meal: items[i], onTap: () => widget.openMeal(items[i]))));
    }));
}
