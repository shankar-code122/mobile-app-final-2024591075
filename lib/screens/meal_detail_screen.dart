import 'package:flutter/material.dart';
import 'package:my_first_app/models/meal.dart';
import 'package:my_first_app/services/favorites_storage.dart';
import 'package:my_first_app/services/meal_api.dart';
import 'package:my_first_app/services/meal_exception.dart';
import 'package:my_first_app/widgets/error_view.dart';

// Shows the full recipe of ONE meal.
class MealDetailScreen extends StatefulWidget {
  const MealDetailScreen({super.key, required this.mealId});

  final String mealId; // sent from the previous screen

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();

  Meal? _meal; // empty (null) until the meal is loaded
  bool _isLoading = true;
  bool _isFavorite = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  Future<void> _loadMeal() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final meal = await _api.fetchMealById(widget.mealId);
      if (!mounted) return;
      final bool favorite = await _storage.isFavorite(meal.id);
      if (!mounted) return;
      setState(() {
        _meal = meal;
        _isFavorite = favorite;
      });
    } on MealException catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.message);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = 'Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // Heart tapped: save or remove this meal.
  Future<void> _toggleFavorite() async {
    final Meal? meal = _meal;
    if (meal == null) return;
    final bool nowFavorite = await _storage.toggleFavorite(meal);
    if (!mounted) return;
    setState(() => _isFavorite = nowFavorite);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_meal?.name ?? 'Meal details'),
        actions: [
          // Only show the heart after the meal has loaded.
          if (_meal != null)
            IconButton(
              icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
              onPressed: _toggleFavorite,
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    // 1. Loading
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // 2. Error (or no meal) with Retry
    final Meal? meal = _meal;
    if (_errorMessage != null || meal == null) {
      return ErrorView(
        message: _errorMessage ?? 'Meal not found.',
        onRetry: _loadMeal,
      );
    }

    // 3. The recipe
    final TextStyle? headingStyle = Theme.of(context).textTheme.titleLarge;

    return ListView(
      children: [
        Image.network(
          meal.thumbnail,
          height: 250.0,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const SizedBox(
            height: 250.0,
            child: Center(child: Icon(Icons.restaurant, size: 64.0)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(meal.name, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8.0),
              // Chips for the category and the country.
              Wrap(
                spacing: 8.0,
                children: [
                  if (meal.category.isNotEmpty)
                    Chip(label: Text(meal.category)),
                  if (meal.area.isNotEmpty) Chip(label: Text(meal.area)),
                ],
              ),
              const SizedBox(height: 16.0),
              Text('Ingredients', style: headingStyle),
              const SizedBox(height: 8.0),
              // One line of text for every ingredient.
              ...meal.ingredients.map((item) => Text('• $item')),
              const SizedBox(height: 16.0),
              Text('Instructions', style: headingStyle),
              const SizedBox(height: 8.0),
              Text(meal.instructions),
            ],
          ),
        ),
      ],
    );
  }
}
