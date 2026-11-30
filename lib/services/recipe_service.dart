import 'dart:convert';

import '../models/recipe_model.dart';

class RecipeService {
  static const String recipeJson = '''
  {
    "recipes": [
      {
        "title": "Pasta Carbonara",
        "description": "Creamy pasta dish with bacon and cheese.",
        "ingredients": ["spaghetti", "bacon", "egg", "cheese"]
      },
      {
        "title": "Caprese Salad",
        "description": "Simple and refreshing salad with tomatoes, mozzarella, and basil.",
        "ingredients": ["tomatoes", "mozzarella", "basil"]
      },
      {
        "title": "Banana Smoothie",
        "description": "Healthy and creamy smoothie with bananas and milk.",
        "ingredients": ["bananas", "milk"]
      },
      {
        "title": "Chicken Stir-Fry",
        "description": "Quick and flavorful stir-fried chicken with vegetables.",
        "ingredients": ["chicken breast", "broccoli", "carrot", "soy sauce"]
      },
      {
        "title": "Grilled Salmon",
        "description": "Delicious grilled salmon with lemon and herbs.",
        "ingredients": ["salmon fillet", "lemon", "olive oil", "dill"]
      },
      {
        "title": "Vegetable Curry",
        "description": "Spicy and aromatic vegetable curry.",
        "ingredients": ["mixed vegetables", "coconut milk", "curry powder"]
      },
      {
        "title": "Berry Parfait",
        "description": "Layered dessert with fresh berries and yogurt.",
        "ingredients": ["berries", "yogurt", "granola"]
      }
    ]
  }
  ''';

  static const Map<String, String> recipeImages = {
    'Pasta Carbonara':
    'assets/images/pasta_carbonara.jpg',
    'Caprese Salad':
    'assets/images/caprese_salad.jpg',
    'Banana Smoothie':
    'assets/images/banana_smoothie.jpg',
    'Chicken Stir-Fry':
    'assets/images/chicken_stir_fry.jpg',
    'Grilled Salmon':
    'assets/images/grilled_salmon.jpg',
    'Vegetable Curry':
    'assets/images/vegetable_curry.jpg',
    'Berry Parfait':
    'assets/images/berry_parfait.jpg',
  };

  static List<RecipeModel> getRecipes() {
    final Map<String, dynamic> jsonData = jsonDecode(recipeJson);

    final List<dynamic> recipeList = jsonData['recipes'];

    return recipeList.map((recipe) {
      final Map<String, dynamic> recipeData =
      Map<String, dynamic>.from(recipe);

      final String title = recipeData['title'];

      return RecipeModel.fromJson(
        recipeData,
        imageUrl: recipeImages[recipeData['title']] ?? '',
      );
    }).toList();
  }
}