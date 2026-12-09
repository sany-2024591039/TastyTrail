class Ingredient {
  final String name;
  final String measure;
  const Ingredient(this.name, this.measure);
}

class Meal {
  final String id, name, image, category, area, instructions, youtube;
  final List<Ingredient> ingredients;
  const Meal({required this.id, required this.name, required this.image,
    this.category = '', this.area = '', this.instructions = '',
    this.youtube = '', this.ingredients = const []});

  factory Meal.fromJson(Map<String, dynamic> json) {
    String value(String key) => json[key]?.toString().trim() ?? '';
    final ingredients = <Ingredient>[];
    // TheMealDB provides up to 20 numbered ingredients and measures.
    for (int i = 1; i <= 20; i++) {
      final name = value('strIngredient$i');
      if (name.isNotEmpty) {
        ingredients.add(Ingredient(name, value('strMeasure$i')));
      }
    }
    return Meal(id: value('idMeal'), name: value('strMeal'),
      image: value('strMealThumb'), category: value('strCategory'),
      area: value('strArea'), instructions: value('strInstructions'),
      youtube: value('strYoutube'), ingredients: ingredients);
  }

  Map<String, dynamic> toJson() => {
    'idMeal': id, 'strMeal': name, 'strMealThumb': image,
    'strCategory': category, 'strArea': area,
    'strInstructions': instructions, 'strYoutube': youtube,
    for (int i = 0; i < ingredients.length; i++) ...{
      'strIngredient${i + 1}': ingredients[i].name,
      'strMeasure${i + 1}': ingredients[i].measure,
    },
  };
}
