import 'dart:async';
import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/common.dart';

class SearchScreen extends StatefulWidget {
  final MealApi api;
  final ValueChanged<Meal> openMeal;
  const SearchScreen({super.key, required this.api, required this.openMeal});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final controller = TextEditingController();
  Timer? debounce;
  Future<List<Meal>>? results;
  String query = '';
  void search(String value) {
    debounce?.cancel();
    final term = value.trim();
    setState(() { query = term; results = term.isEmpty ? null : widget.api.search(term); });
  }
  // Wait briefly after typing so we do not request the API for every keystroke.
  void onChanged(String value) {
    debounce?.cancel();
    if (value.trim().isEmpty) { search(value); return; }
    debounce = Timer(const Duration(milliseconds: 400), () => search(value));
  }
  @override
  void dispose() { debounce?.cancel(); controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Column(children: [
    Padding(padding: const EdgeInsets.fromLTRB(20, 12, 20, 12), child: TextField(
      controller: controller, onChanged: onChanged, onSubmitted: search, textInputAction: TextInputAction.search,
      decoration: InputDecoration(hintText: 'Search chicken, pasta, curry...', prefixIcon: const Icon(Icons.search),
        suffixIcon: IconButton(onPressed: () { controller.clear(); search(''); }, icon: const Icon(Icons.close)),
        filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none)))),
    Expanded(child: results == null ? const EmptyPanel(icon: Icons.travel_explore, title: 'What are you craving?', message: 'Search for a meal by name.') :
      FutureBuilder<List<Meal>>(future: results, builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
        if (snapshot.hasError) return ErrorPanel(retry: () => search(query));
        final items = snapshot.data ?? [];
        if (items.isEmpty) return EmptyPanel(icon: Icons.search_off, title: 'No results for "$query"', message: 'Try a different meal name.');
        return ListView.builder(padding: const EdgeInsets.symmetric(horizontal: 20), itemCount: items.length,
          itemBuilder: (context, i) => MealTile(meal: items[i], onTap: () => widget.openMeal(items[i])));
      })),
  ]);
}
