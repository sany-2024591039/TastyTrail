import 'package:flutter_test/flutter_test.dart';
import 'package:tasty_trail/models/meal.dart';
import 'package:tasty_trail/models/category.dart';

void main() {
  test('Meal reads ingredients and ignores empty values', () {
    final meal = Meal.fromJson({
      'idMeal': '123', 'strMeal': 'Soup',
      'strIngredient1': 'Carrot', 'strMeasure1': '2',
      'strIngredient2': '', 'strIngredient3': null,
    });
    expect(meal.name, 'Soup');
    expect(meal.ingredients.length, 1);
    expect(meal.ingredients.first.measure, '2');
    expect(Meal.fromJson(meal.toJson()).ingredients.first.name, 'Carrot');
  });
  test('Category reads name and image', () {
    final category = Category.fromJson({'strCategory': 'Seafood', 'strCategoryThumb': 'image'});
    expect(category.name, 'Seafood');
    expect(category.image, 'image');
  });
}
