/// One meal category, e.g. "Seafood" or "Dessert".
class Category {
  const Category({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  final String id;
  final String name;
  final String thumbnail; // image URL
  final String description;

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['idCategory'] as String? ?? '',
      name: json['strCategory'] as String? ?? 'Unknown',
      thumbnail: json['strCategoryThumb'] as String? ?? '',
      description: json['strCategoryDescription'] as String? ?? '',
    );
  }
}