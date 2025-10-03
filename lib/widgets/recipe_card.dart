import 'package:flutter/material.dart';
import 'package:recipebook/data/recipes.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;

  const RecipeCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        children: [
          Align(alignment: Alignment.topLeft, child: Text(recipe.name)),
          Align(
            alignment: Alignment.topRight,
            child: Text('Number of ingredients: ${recipe.ingredients.length}'),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Text('Cook time ${recipe.cookTime}'),
          ),
        ],
      ),
    );
  }
}
