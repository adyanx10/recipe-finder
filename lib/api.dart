import 'dart:convert';
import 'package:http/http.dart';
import 'recipe.dart';

Future<List<Recipe>> getData(String name) async {
  Response response = await get(
    Uri.parse(
      'https://www.themealdb.com/api/json/v1/1/search.php?s=${Uri.encodeQueryComponent(name)}',
    ),
  );

  List<Recipe> recipes = [];

  if (response.statusCode == 200) {
    String data = response.body;

    final meals = jsonDecode(data)['meals'];

    if (meals != null) {
      for (var meal in meals) {
        String ingredients = '';

        for (int i = 1; i <= 20; i++) {
          String ingredient = meal['strIngredient$i'] ?? '';

          if (ingredient != '') {
            ingredients += '$ingredient\n';
          }
        }

        recipes.add(
          Recipe(
            meal['idMeal'],
            meal['strMeal'],
            meal['strMealThumb'],
            ingredients,
            meal['strInstructions'],
          ),
        );
      }
    }
  } else {
    throw Exception('Failed to load recipes');
  }

  return recipes;
}