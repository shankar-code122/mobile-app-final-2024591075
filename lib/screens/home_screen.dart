import 'package:flutter/material.dart';
import 'package:my_first_app/models/category.dart';
import 'package:my_first_app/services/meal_api.dart';
import 'package:my_first_app/services/meal_exception.dart';
import 'package:my_first_app/screens/about_screen.dart';
import 'package:my_first_app/screens/meal_list_screen.dart';
import 'package:my_first_app/widgets/error_view.dart';

/// Home screen: shows all meal categories in a grid.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MealApi _api = MealApi();

  List<Category> _categories = [];
  bool _isLoading = true;
  String? _errorMessage; // null = no error

  @override
  void initState() {
    super.initState();
    _loadCategories(); // initState cannot be async, so we call an async method
  }

  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final categories = await _api.fetchCategories();
      if (!mounted) return;
      setState(() => _categories = categories);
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
      appBar: AppBar(
        title: const Text('Recipe Explorer'),
        actions: [
          // Info button opens the About screen.
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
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

    // 2. Error with a Retry button
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _loadCategories);
    }

    // 3. The category grid
    return GridView.builder(
      padding: const EdgeInsets.all(12.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.0,
        mainAxisSpacing: 12.0,
      ),
      itemCount: _categories.length,
      itemBuilder: (context, index) {
        final Category category = _categories[index];
        return Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              // Open the meal list and send the category name to it.
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MealListScreen(categoryName: category.name),
                ),
              );
            },
            child: Column(
              children: [
                Expanded(
                  child: Image.network(
                    category.thumbnail,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.restaurant, size: 48.0),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    category.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}