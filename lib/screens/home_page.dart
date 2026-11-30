import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../services/recipe_service.dart';
import '../widgets/recipe_item.dart';
import 'recipe_details_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<RecipeModel> recipes = RecipeService.getRecipes();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FC),

      appBar: AppBar(
        title: const Text(
          'Food Recipes',
          style: TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFD4B9FF),
        elevation: 0,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 5),
        itemCount: recipes.length,

        itemBuilder: (context, index) {
          final recipe = recipes[index];

          return RecipeItem(
            recipe: recipe,

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return RecipeDetailsPage(
                      recipe: recipe,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}