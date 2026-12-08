import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_app/models/meal.dart';
import 'package:my_first_app/models/category.dart';

void main() {
  test('collects only non-empty ingredients with measures', () {
    final meal = Meal.fromJson({
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': 'water',
      'strMeasure2': '1/2 cup',
      'strIngredient3': '',
      'strMeasure3': '',
      'strIngredient4': null,
    });
    expect(meal.ingredients, ['3/4 cup soy sauce', '1/2 cup water']);
  });

  test('works when optional fields are missing (filter.php result)', () {
    final meal = Meal.fromJson({'idMeal': '1', 'strMeal': 'Pie'});
    expect(meal.category, '');
    expect(meal.ingredients, isEmpty);

  });
    test('Category.fromJson reads the category fields', () {
    final category = Category.fromJson({
      'idCategory': '1',
      'strCategory': 'Beef',
      'strCategoryThumb': 'https://x.com/beef.png',
      'strCategoryDescription': 'Beef is meat.',
    });
    expect(category.name, 'Beef');
    expect(category.thumbnail, 'https://x.com/beef.png');
  });
}
  