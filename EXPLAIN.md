# Simple viva preparation

1. What is a widget? A reusable part of the interface, such as Text, Row or Card.
2. Why StatefulWidget? The selected tab, search results, theme and saved recipes can change.
3. What does setState do? It tells Flutter to rebuild the affected widget after a variable changes.
4. What is Scaffold? The basic page structure, with AppBar, body and bottom navigation.
5. Why GridView? Categories need two columns; ListView is used for meal lists.
6. How do pages open? Navigator.push with MaterialPageRoute. The selected meal ID is used for the detail API request.
7. Why async/await? API and storage operations take time. await waits for a Future without blocking the UI.
8. How do you parse JSON? jsonDecode converts the response, then Category.fromJson or Meal.fromJson creates typed objects.
9. Why MealApi? All API code stays outside the UI. Changing an endpoint only requires editing the service.
10. How do favorites survive restart? FavoriteStore converts each Meal to JSON and stores a string list in shared_preferences. main loads it when the app starts.
11. How do errors work? FutureBuilder displays a spinner while waiting, an error panel with Retry if the Future fails, and data when successful.
12. Why check null? API fields and empty search responses may be null. The model supplies empty strings and the service supplies an empty list.
13. What is IndexedStack? It shows the selected tab and preserves the state of other tabs.
14. Why a TextEditingController? It reads and clears the search input. A short timer reduces calls while typing; dispose cancels the timer and releases the controller.

## Practice modifications
- Change the theme seed color in main.dart.
- Change crossAxisCount from 2 to 3 in home_screen.dart.
- Change the default tab selectedIndex to 1 in main.dart.
- Change a title or placeholder string in any screen.
- Change the API timeout in meal_api.dart.
- Try saving and removing a favorite, then restart the app.

## Data flow
Home -> MealApi.categories -> Category.fromJson -> GridView -> MealListScreen -> MealApi.byCategory -> Meal.fromJson -> DetailScreen -> MealApi.detail -> ingredients and instructions.
