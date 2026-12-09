import 'package:flutter/material.dart';
import '../models/meal.dart';

class FoodImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  const FoodImage(this.url, {super.key, this.fit = BoxFit.cover});
  @override
  Widget build(BuildContext context) {
    Widget placeholder() => ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Center(child: Icon(Icons.restaurant_menu_rounded, size: 32)),
    );
    if (url.isEmpty) return placeholder();
    return Image.network(url, fit: fit, width: double.infinity, height: double.infinity,
      errorBuilder: (_, __, ___) => placeholder(),
      loadingBuilder: (context, child, progress) => progress == null ? child : placeholder());
  }
}

class ErrorPanel extends StatelessWidget {
  final VoidCallback retry;
  const ErrorPanel({super.key, required this.retry});
  @override
  Widget build(BuildContext context) => Center(child: Padding(
    padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.cloud_off_outlined, size: 48), const SizedBox(height: 12),
      const Text('Could not load recipes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8), const Text('Check your internet connection and try again.', textAlign: TextAlign.center),
      const SizedBox(height: 18), FilledButton.icon(onPressed: retry, icon: const Icon(Icons.refresh), label: const Text('Retry')),
    ])));
}

class EmptyPanel extends StatelessWidget {
  final IconData icon;
  final String title, message;
  const EmptyPanel({super.key, required this.icon, required this.title, required this.message});
  @override
  Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(28),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 56, color: Theme.of(context).colorScheme.primary), const SizedBox(height: 16),
      Text(title, style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
      const SizedBox(height: 8), Text(message, textAlign: TextAlign.center),
    ])));
}

class MealTile extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;
  final bool saved;
  const MealTile({super.key, required this.meal, required this.onTap, this.saved = false});
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(padding: const EdgeInsets.only(bottom: 10), child: Material(
      color: colors.surfaceContainer, borderRadius: BorderRadius.circular(20), clipBehavior: Clip.antiAlias,
      child: InkWell(onTap: onTap, child: Padding(padding: const EdgeInsets.all(10), child: Row(children: [
        SizedBox(width: 84, height: 84, child: ClipRRect(borderRadius: BorderRadius.circular(14), child: FoodImage(meal.image))),
        const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(meal.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          const SizedBox(height: 5), Text(meal.area.isNotEmpty ? meal.area : 'View recipe', style: TextStyle(color: colors.onSurfaceVariant, fontSize: 13)),
        ])), Icon(saved ? Icons.favorite_rounded : Icons.chevron_right_rounded, color: colors.primary),
      ])))));
  }
}
