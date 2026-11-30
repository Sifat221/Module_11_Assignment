class RecipeModel {
  final String title;
  final String description;
  final List<String> ingredients;
  final String imageUrl;

  RecipeModel({
    required this.title,
    required this.description,
    required this.ingredients,
    required this.imageUrl,
  });

  factory RecipeModel.fromJson(
      Map<String, dynamic> json, {
        required String imageUrl,
      }) {
    return RecipeModel(
      title: json['title'],
      description: json['description'],
      ingredients: List<String>.from(json['ingredients']),
      imageUrl: imageUrl,
    );
  }
}