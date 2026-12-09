
import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/meal_api.dart';
import '../widgets/common.dart';

class HomeScreen extends StatefulWidget {
  final MealApi api;
  final ValueChanged<String> openCategory;
  final VoidCallback openRandom;
  final VoidCallback openAreas;

  const HomeScreen({
    super.key,
    required this.api,
    required this.openCategory,
    required this.openRandom,
    required this.openAreas,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Category>> categories;

  @override
  void initState() {
    super.initState();
    categories = widget.api.categories();
  }

  Future<void> refresh() async {
    setState(() {
      categories = widget.api.categories();
    });

    try {
      await categories;
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return FutureBuilder<List<Category>>(
      future: categories,
      builder: (context, snapshot) {
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return ErrorPanel(retry: refresh);
        }

        final items = snapshot.data ?? [];

        if (items.isEmpty) {
          return const EmptyPanel(
            icon: Icons.restaurant,
            title: 'No categories',
            message: 'Try again later.',
          );
        }

        return RefreshIndicator(
          onRefresh: refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Discover your next meal',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 6),

              Text(
                'Follow the flavor.',
                style: TextStyle(color: colors.primary),
              ),

              const SizedBox(height: 16),

              Card(
                color: colors.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Try something new',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: colors.onPrimaryContainer,
                              ),
                            ),

                            const SizedBox(height: 8),

                            FilledButton.icon(
                              onPressed: widget.openRandom,
                              icon: const Icon(Icons.shuffle),
                              label: const Text('Random meal'),
                            ),
                          ],
                        ),
                      ),

                      Icon(
                        Icons.ramen_dining,
                        size: 48,
                        color: colors.onPrimaryContainer,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Categories',
                      style:
                          Theme.of(context).textTheme.titleLarge,
                    ),
                  ),

                  TextButton.icon(
                    onPressed: widget.openAreas,
                    icon: const Icon(Icons.public),
                    label: const Text('By area'),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  mainAxisExtent: 145,
                ),
                itemBuilder: (context, index) {
                  final category = items[index];

                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () =>
                          widget.openCategory(category.name),
                      child: Column(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: FoodImage(
                                category.image,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(
                              category.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
