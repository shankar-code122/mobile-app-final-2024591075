/// One meal. Used for lists (only id, name, thumbnail are filled)
/// and for the detail screen (all fields are filled).
class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.ingredients = const [],
    this.youtube = '',
  });

  final String id;
  final String name;
  final String thumbnail; // image URL
  final String category;
  final String area; // country, e.g. "Japanese"
  final String instructions;
  final List<String> ingredients; // e.g. "3/4 cup soy sauce"
  final String youtube;

  factory Meal.fromJson(Map<String, dynamic> json) {
    // Ingredients come as 20 separate fields. Keep only the non-empty ones.
    final List<String> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      final String name = (json['strIngredient$i'] as String? ?? '').trim();
      final String measure = (json['strMeasure$i'] as String? ?? '').trim();
      if (name.isNotEmpty) {
        ingredients.add(measure.isEmpty ? name : '$measure $name');
      }
    }

    return Meal(
      id: json['idMeal'] as String? ?? '',
      name: json['strMeal'] as String? ?? 'Unknown',
      thumbnail: json['strMealThumb'] as String? ?? '',
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? '',
      instructions: json['strInstructions'] as String? ?? '',
      ingredients: ingredients,
      youtube: json['strYoutube'] as String? ?? '',
    );
  }

  // Turns the meal back into JSON so we can save it as a favorite.
  // Only id, name and picture are needed for the favorites list.
  Map<String, dynamic> toJson() {
    return {'idMeal': id, 'strMeal': name, 'strMealThumb': thumbnail};
  }
}
