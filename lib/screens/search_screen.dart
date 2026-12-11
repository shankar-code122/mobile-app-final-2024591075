import 'package:flutter/material.dart';
import 'package:my_first_app/models/meal.dart';
import 'package:my_first_app/screens/meal_detail_screen.dart';
import 'package:my_first_app/services/meal_api.dart';
import 'package:my_first_app/services/meal_exception.dart';
import 'package:my_first_app/widgets/error_view.dart';
import 'package:my_first_app/widgets/meal_card.dart';

// Lets the user type a name and shows the meals that match.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi _api = MealApi();
  final TextEditingController _controller = TextEditingController();

  List<Meal> _results = [];
  bool _isLoading = false;
  bool _hasSearched = false; // false until the first search is done
  String? _errorMessage;

  @override
  void dispose() {
    _controller.dispose(); // free the controller when the screen closes
    super.dispose();
  }

  Future<void> _search() async {
    final String query = _controller.text.trim();
    if (query.isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final meals = await _api.searchMeals(query);
      if (!mounted) return;
      setState(() {
        _results = meals;
        _hasSearched = true;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: 'Search meals, e.g. chicken',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _search,
                ),
              ),
            ),
          ),
          Expanded(child: _buildResults()),
        ],
      ),
    );
  }

  Widget _buildResults() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _search);
    }

    if (!_hasSearched) {
      return const Center(child: Text('Type a meal name and press search.'));
    }

    // Searched, but the API found nothing.
    if (_results.isEmpty) {
      return Center(child: Text('No meals found for "${_controller.text.trim()}".'));
    }

    return ListView.builder(
      itemCount: _results.length,
      itemBuilder: (context, index) {
        final Meal meal = _results[index];
        return MealCard(
          meal: meal,
          onTap: () {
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
