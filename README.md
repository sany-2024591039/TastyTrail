# TastyTrail
A simple Flutter recipe explorer using the educational TheMealDB API.

- Student name: YOUR NAME
- Student ID: YOUR ID
- Flutter version: paste the first line of `flutter --version` here.

## Run on Windows (first setup)
Extract the source archive, open this directory in VS Code, then run in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1
flutter analyze
flutter test
flutter devices
flutter run
```
The setup script creates the Android scaffold using your installed Flutter SDK without replacing the supplied Dart source. It sets the Android launcher label and adds internet permission. For GitHub submission include the generated `android/` folder, `.metadata`, `pubspec.lock`, and source files; exclude build output and `.dart_tool/`.

## Core features
- Category grid and meal lists
- Full recipe details: image, name, category, area, ingredients, measurements, instructions
- Search by meal name, including no-result messages
- Favorites saved using shared_preferences; saved recipe text is available offline
- Home, Search and Favorites navigation tabs
- Loading indicators, readable API error messages and Retry
- About screen and custom theme

## Optional extensions
Random meal, area filter, light/dark theme switch, YouTube video link, pull-to-refresh on category and meal lists.

## File guide
`main.dart`: theme, navigation, shared favorites state.
`models/`: convert JSON into Category and Meal objects.
`services/meal_api.dart`: all HTTP GET requests.
`services/favorite_store.dart`: save and read favorite recipes locally.
`screens/`: each page of the app.
`widgets/common.dart`: reusable image, meal row, error and empty-state widgets.

## Screenshots
| Home | Recipe Details | Profile |
| :---: | :---: | :---: |
| <img src="screenshots/home.png" width="220"> | <img src="screenshots/details.png" width="220"> | <img src="screenshots/profile.png" width="220"> |

## Before submission
Replace YOUR NAME and YOUR ID in this README and `lib/screens/about_screen.dart`, and replace `assets/profile.png` with your own photo in PNG format. Record your actual Flutter version, run the app, test all features including offline errors and favorites after restart, and add real screenshots. Build and commit your own changes as you learn each part; do not fabricate a commit history. Test from a fresh clone.

Recipe data: https://www.themealdb.com/
