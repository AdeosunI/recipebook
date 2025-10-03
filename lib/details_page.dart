import 'package:flutter/material.dart';
import 'package:recipebook/data/recipes.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key, required this.recipe, required this.heroTag});

  final Recipe recipe;
  final String heroTag;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Hero(
        tag: heroTag,
        child: Material(color: Colors.transparent, child: Text(recipe.name)),
      ),
    ),
    body: Padding(padding: const EdgeInsets.all(16), child: Center()),
  );
}
