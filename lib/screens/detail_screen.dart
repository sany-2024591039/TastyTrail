import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal.dart';
import '../widgets/common.dart';

class DetailScreen extends StatefulWidget {
  final Future<Meal> Function() load;
  final bool Function(String) isFavorite;
  final Future<void> Function(Meal) toggleFavorite;
  const DetailScreen({super.key, required this.load, required this.isFavorite, required this.toggleFavorite});
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late Future<Meal> future;
  bool saving = false;
  @override
  void initState() { super.initState(); future = widget.load(); }
  void retry() => setState(() => future = widget.load());
  // Disable the heart while the local save operation is running.
  Future<void> toggle(Meal meal) async {
    if (saving) return;
    setState(() => saving = true);
    try { await widget.toggleFavorite(meal); }
    catch (_) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not save. Try again.'))); }
    finally { if (mounted) setState(() => saving = false); }
  }
  Future<void> video(String url) async {
    try {
      final uri = Uri.parse(url);
      if (uri.scheme != 'https' && uri.scheme != 'http') throw Exception();
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) throw Exception();
    } catch (_) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not open video.'))); }
  }
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(appBar: AppBar(title: const Text('Recipe details')), body: FutureBuilder<Meal>(future: future, builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
      if (snapshot.hasError || !snapshot.hasData) return ErrorPanel(retry: retry);
      final meal = snapshot.data!;
      final saved = widget.isFavorite(meal.id);
      return ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 28), children: [
        SizedBox(height: 240, child: ClipRRect(borderRadius: BorderRadius.circular(24), child: FoodImage(meal.image))),
        const SizedBox(height: 18), Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Text(meal.name, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold))),
          const SizedBox(width: 8), IconButton.filledTonal(tooltip: saved ? 'Remove favorite' : 'Add favorite', onPressed: saving ? null : () => toggle(meal),
            icon: Icon(saved ? Icons.favorite : Icons.favorite_border, color: saved ? colors.primary : null)),
        ]), const SizedBox(height: 8), Wrap(spacing: 8, runSpacing: 8, children: [
          if (meal.category.isNotEmpty) Chip(avatar: const Icon(Icons.restaurant, size: 17), label: Text(meal.category)),
          if (meal.area.isNotEmpty) Chip(avatar: const Icon(Icons.public, size: 17), label: Text(meal.area)),
        ]), const SizedBox(height: 22), Text('Ingredients', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8), if (meal.ingredients.isEmpty) const Text('No ingredients listed.'),
        for (final ingredient in meal.ingredients) ...[
          Padding(padding: const EdgeInsets.symmetric(vertical: 9), child: Row(children: [
            Icon(Icons.circle, size: 7, color: colors.primary), const SizedBox(width: 10), Expanded(child: Text(ingredient.name)),
            const SizedBox(width: 12), Flexible(child: Text(ingredient.measure, textAlign: TextAlign.end, style: TextStyle(color: colors.onSurfaceVariant))),
          ])), const Divider(height: 1),
        ], const SizedBox(height: 22), Text('Cooking instructions', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12), Text(meal.instructions.isEmpty ? 'No instructions available.' : meal.instructions, style: const TextStyle(fontSize: 16, height: 1.6)),
        if (meal.youtube.isNotEmpty) ...[const SizedBox(height: 24), FilledButton.icon(onPressed: () => video(meal.youtube), icon: const Icon(Icons.play_circle_outline), label: const Text('Watch recipe video'))],
      ]);
    }));
  }
}
