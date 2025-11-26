class MealDetail {
  String id;
  String name;
  String instructions;
  String thumbnail;
  String? youtube;
  Map<String, String> ingredients;

  MealDetail({
    required this.id,
    required this.name,
    required this.instructions,
    required this.thumbnail,
    required this.ingredients,
    this.youtube,
  });

  MealDetail.fromJson(Map<String, dynamic> data)
      : id = data['idMeal'],
        name = data['strMeal'],
        instructions = data['strInstructions'],
        thumbnail = data['strMealThumb'],
        youtube = data['strYoutube'],
        ingredients = _extractIngredients(data);

  static Map<String, String> _extractIngredients(Map<String, dynamic> json) {
    final Map<String, String> result = {};

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null &&
          ingredient.toString().trim().isNotEmpty) {
        result[ingredient] = measure ?? "";
      }
    }
    return result;
  }

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strInstructions': instructions,
    'strMealThumb': thumbnail,
    'strYoutube': youtube,
    'ingredients': ingredients,
  };
}