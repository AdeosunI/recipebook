import 'package:flutter/material.dart';
import 'package:recipebook/data/recipes.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key, required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: Padding(padding: const EdgeInsets.all(16), child: Center()),
    );
  }
}
