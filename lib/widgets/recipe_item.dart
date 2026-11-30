import 'package:flutter/material.dart';

import '../models/recipe_model.dart';

class RecipeItem extends StatelessWidget {
  final RecipeModel recipe;
  final VoidCallback onTap;

  const RecipeItem({
    super.key,
    required this.recipe,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF8F1F9),
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 5,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),

      child: ListTile(
        onTap: onTap,

        leading: const Icon(
          Icons.restaurant,
          color: Colors.deepPurple,
          size: 20,
        ),

        title: Text(
          recipe.title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),

        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.deepPurple,
          size: 24,
        ),
      ),
    );
  }
}