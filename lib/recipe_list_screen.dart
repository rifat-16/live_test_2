import 'package:flutter/material.dart';
import 'recipe_model.dart';
import 'recipe_detail_screen.dart';

class RecipeListScreen extends StatelessWidget {
  final List<Recipe> recipes = parseRecipes();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Food Recipes"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: ListTile(
              leading: Icon(Icons.restaurant_menu),
              title: Text(
                recipes[index].title,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(recipes[index].description),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RecipeDetailScreen(recipe: recipes[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
