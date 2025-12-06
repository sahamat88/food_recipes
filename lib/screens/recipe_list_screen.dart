import 'package:flutter/material.dart';
import 'package:food_recipes/data/recipe_data.dart';
import 'package:food_recipes/models/recipe_model.dart';

class RecipeListScreen extends StatelessWidget {
  const RecipeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Recipe> recipes = RecipesData.getRecipes();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Food Recipes',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return ListTile(
            title: Text(
              recipe.title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(recipe.description, maxLines: 1),
            leading: CircleAvatar(child: Icon(Icons.food_bank)),
            onTap: () {},
          );
        },
      ),
    );
  }
}
