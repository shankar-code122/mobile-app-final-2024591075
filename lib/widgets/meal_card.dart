import 'package:flutter/material.dart';
import 'package:my_first_app/models/meal.dart';

// One row in a list of meals: small picture + name.
class MealCard extends StatelessWidget {
  const MealCard({super.key, required this.meal, required this.onTap});

  final Meal meal;
  final VoidCallback onTap; // what to do when the row is tapped

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.network(
            meal.thumbnail,
            width: 56.0,
            height: 56.0,
            fit: BoxFit.cover,
            // If the picture can't load, show an icon instead.
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.restaurant, size: 56.0),
          ),
        ),
        title: Text(meal.name),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
