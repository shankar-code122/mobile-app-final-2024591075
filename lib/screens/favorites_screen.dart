import 'package:flutter/material.dart';
import 'package:my_first_app/models/meal.dart';
import 'package:my_first_app/screens/meal_detail_screen.dart';
import 'package:my_first_app/services/favorites_storage.dart';
import 'package:my_first_app/widgets/meal_card.dart';

// Shows the meals the user saved with the heart button.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage _storage = FavoritesStorage();

  List<Meal> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await _storage.loadFavorites();
    if (!mounted) return;
    setState(() {
      _favorites = favorites;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_favorites.isEmpty) {
      return const Center(child: Text('No favorites yet. Tap the heart on a meal.'));
    }

    return ListView.builder(
      itemCount: _favorites.length,
      itemBuilder: (context, index) {
        final Meal meal = _favorites[index];
        return MealCard(
          meal: meal,
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MealDetailScreen(mealId: meal.id),
              ),
            );
            // The user may have removed the heart, so load the list again.
            _loadFavorites();
          },
        );
      },
    );
  }
}
