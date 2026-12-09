import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/meal.dart';
import 'services/meal_api.dart';
import 'services/favorite_store.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/meal_list_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/areas_screen.dart';
import 'screens/about_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(TastyTrailApp(store: FavoriteStore(prefs)));
}

class TastyTrailApp extends StatefulWidget {
  final FavoriteStore store;
  const TastyTrailApp({super.key, required this.store});

  @override
  State<TastyTrailApp> createState() => _TastyTrailAppState();
}

class _TastyTrailAppState extends State<TastyTrailApp> {
  bool darkMode = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TastyTrail',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFFE8B86D)),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE8B86D),
          brightness: Brightness.dark,
          surface: const Color(0xFF101820),
        ),
      ),
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      home: MainScreen(
        store: widget.store,
        darkMode: darkMode,
        changeTheme: (value) => setState(() => darkMode = value),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  final FavoriteStore store;
  final bool darkMode;
  final ValueChanged<bool> changeTheme;
  const MainScreen({super.key, required this.store, required this.darkMode,
    required this.changeTheme});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final api = MealApi();
  int selectedIndex = 0;
  late List<Meal> favorites;

  @override
  void initState() {
    super.initState();
    favorites = widget.store.load();
  }

  bool isFavorite(String id) {
    return favorites.any((meal) => meal.id == id);
  }

  // Save the new list first, then update the screen.
  Future<void> toggleFavorite(Meal meal) async {
    final updated = List<Meal>.from(favorites);
    if (isFavorite(meal.id)) {
      updated.removeWhere((item) => item.id == meal.id);
    } else {
      updated.add(meal);
    }
    await widget.store.save(updated);
    if (mounted) setState(() => favorites = updated);
  }

  void openMeal(Meal meal) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(
      load: () => api.detail(meal.id),
      isFavorite: isFavorite, toggleFavorite: toggleFavorite,
    )));
  }

  void openSavedMeal(Meal meal) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(
      load: () async => meal,
      isFavorite: isFavorite, toggleFavorite: toggleFavorite,
    )));
  }

  void openCategory(String name) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => MealListScreen(
      title: name, load: () => api.byCategory(name), openMeal: openMeal,
    )));
  }

  void openArea(String name) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => MealListScreen(
      title: name, load: () => api.byArea(name), openMeal: openMeal,
    )));
  }

  void openRandom() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(
      load: api.random, isFavorite: isFavorite, toggleFavorite: toggleFavorite,
    )));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(api: api, openCategory: openCategory, openRandom: openRandom,
        openAreas: () => Navigator.push(context, MaterialPageRoute(
          builder: (_) => AreasScreen(api: api, openArea: openArea)))),
      SearchScreen(api: api, openMeal: openMeal),
      FavoritesScreen(meals: favorites, openMeal: openSavedMeal),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('TastyTrail', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(tooltip: 'Switch theme',
            onPressed: () => widget.changeTheme(!widget.darkMode),
            icon: Icon(widget.darkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined)),
          IconButton(tooltip: 'About', icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()))),
        ],
      ),
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) => setState(() => selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Favorites'),
        ],
      ),
    );
  }
}
