import 'package:flutter/material.dart';
import 'package:recipebook/data/recipes.dart';
import 'package:recipebook/widgets/recipe_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe book',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(title: 'Recipe Book'),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ListView.separated(
            itemCount: recipes.length,
            itemBuilder: (_, int index) => RecipeCard(recipe: recipes[index]),
            separatorBuilder: (_, _) => const SizedBox(height: 10),
          ),
        ),
      ),
    );
  }
}
