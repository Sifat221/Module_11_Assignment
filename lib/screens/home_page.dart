import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../services/recipe_service.dart';
import '../widgets/recipe_item.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<RecipeModel> recipes = RecipeService.getRecipes();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Recipes'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),

      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];

          return RecipeItem(
            recipe: recipe,
          );
        },
      ),
    );
  }
}