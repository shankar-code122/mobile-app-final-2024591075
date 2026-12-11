# Recipe Explorer

A Flutter mobile app that lets you browse recipes from [TheMealDB](https://www.themealdb.com/api.php), search for meals and save your favorites.

## Student information

- **Name:** CHAPAGAIN SHANKAR
- **Student ID:** 2024591075
- **App name:** Recipe Explorer
- **Flutter version:** Flutter 3.50.2 • channel stable • https://github.com/flutter/flutter.git

## Features

1. Home screen with a grid of meal categories
2. Meal list for each category
3. Meal detail with image, name, category, area, ingredients with measures and instructions
4. Search by meal name, with a "No meals found" message
5. Favorites: heart button on the detail screen, a Favorites screen, saved with `shared_preferences`
6. Bottom navigation bar with Home, Search and Favorites
7. Loading indicator and error message with a Retry button on every screen that loads data
8. About screen with name, student ID and photo

## How to run

1. Install Flutter and Android Studio, and start an Android emulator.
2. Clone the repository:
   ```
   git clone https://github.com/shankar-code122/mobile-app-final-2024591075.git
   cd mobile-app-final-2024591075
   ```
3. Get the packages:
   ```
   flutter pub get
   ```
4. Run the app:
   ```
   flutter run
   ```

## Project structure

```
lib/
  main.dart          app entry point and bottom navigation
  models/            Category and Meal (data classes)
  services/          MealApi (internet) and FavoritesStorage (saved data)
  screens/           Home, Meal list, Meal detail, Search, Favorites, About
  widgets/           ErrorView and MealCard (reusable pieces)
```

## Screenshots

| Home | Meal detail | Favorites |
| --- | --- | --- |
| ![Home](screenshots/home.png) | ![Detail](screenshots/detail.png) | ![Favorites](screenshots/favorites.png) |

| Search | About |
| --- | --- |
| ![Search](screenshots/search.png) | ![About](screenshots/about.png) |

## Bonus features

None yet.
