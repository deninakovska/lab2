class Meal {
  String id;
  String name;
  String img;
  String category;
  String instructions;
  String youtube;
  List<String> ingredients;
  List<String> measures;

  Meal({
    required this.id,
    required this.name,
    required this.img,
    required this.category,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
    required this.measures,
  });

  Meal.fromJson(Map<String, dynamic> data)
      : id = data['idMeal'],
        name = data['strMeal'],
        img = data['strMealThumb'],
        category = data['strCategory'] ?? "",
        instructions = data['strInstructions'] ?? "",
        youtube = data['strYoutube'] ?? "",
        ingredients = _parseIngredients(data),
        measures = _parseMeasures(data);

  static List<String> _parseIngredients(Map<String, dynamic> data) {
    List<String> list = [];
    for (int i = 1; i <= 20; i++) {
      final ing = data['strIngredient$i'];
      if (ing != null && ing.toString().trim().isNotEmpty) {
        list.add(ing);
      }
    }
    return list;
  }

  static List<String> _parseMeasures(Map<String, dynamic> data) {
    List<String> list = [];
    for (int i = 1; i <= 20; i++) {
      final meas = data['strMeasure$i'];
      if (meas != null && meas.toString().trim().isNotEmpty) {
        list.add(meas);
      }
    }
    return list;
  }

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strMealThumb': img,
    'strCategory': category,
    'strInstructions': instructions,
    'strYoutube': youtube,
  };
}
