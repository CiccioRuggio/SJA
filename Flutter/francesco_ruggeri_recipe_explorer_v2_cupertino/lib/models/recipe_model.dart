class RecipeModel {
  int? id;
  String? name;
  List<dynamic>? ingredients;
  List<dynamic>? instructions;
  int? prepTimeMinutes;
  int? servings;
  String? difficulty;
  String? cuisine;
  num? rating;
  String? image;

  RecipeModel({
    this.id,
    this.name,
    this.ingredients,
    this.instructions,
    this.prepTimeMinutes,
    this.servings,
    this.difficulty,
    this.cuisine,
    this.rating,
    this.image,
  });

  RecipeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    ingredients = json['ingredients'];
    instructions = json['instructions'];
    prepTimeMinutes = json['prepTimeMinutes'];
    servings = json['servings'];
    difficulty = json['difficulty'];
    cuisine = json['cuisine'];
    rating = json['rating'];
    image = json['image'];
  }
}
