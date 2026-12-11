import 'package:flutter/material.dart';
import 'package:my_first_app/models/meal.dart';
import 'package:my_first_app/screens/meal_detail_screen.dart';
import 'package:my_first_app/services/meal_api.dart';
import 'package:my_first_app/services/meal_exception.dart';
import 'package:my_first_app/widgets/error_view.dart';
import 'package:my_first_app/widgets/meal_card.dart';

// Shows the meals of ONE category.
class MealListScreen extends StatefulWidget {
  const MealListScreen({super.key, required this.categoryName});

  final String categoryName; // sent from the Home screen

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi _api = MealApi();

  List<Meal> _meals = []; // the meals we show
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      // widget.categoryName is the name sent from the Home screen.
      final meals = await _api.fetchMealsByCategory(widget.categoryName);
      if (!mounted) return;
      setState(() => _meals = meals);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _loadMeals);
    }
    if (_meals.isEmpty) {
      return const Center(child: Text('No meals found.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: _meals.length,
      itemBuilder: (context, index) {
        final Meal meal = _meals[index];
        return MealCard(
          meal: meal,
          onTap: () {
            // Open the detail screen and send the meal id to it.
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MealDetailScreen(mealId: meal.id),
              ),
            );
          },
        );
      },
    );
  }
}
