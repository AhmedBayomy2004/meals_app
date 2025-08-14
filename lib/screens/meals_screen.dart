import 'package:flutter/material.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({
    super.key,
    this.title,
    required this.meals,
    required this.addToFavorite,
  });
  final String? title;
  final List<Meal> meals;
  final void Function(Meal meal) addToFavorite;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: title != null ? AppBar(title: Text(title!)) : null,
      body:
          meals.isEmpty
              ? Center(
                child: Text(
                  title == null
                      ? 'No meals Availiable!\nTry adding some meals to Favorites!'
                      : 'No meals Availiable!\nTry Selecting another category', // will be used in favorites
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              )
              : ListView.builder(
                itemCount: meals.length,
                itemBuilder:
                    (context, index) => MealItem(
                      meal: meals[index],
                      addToFavorite: addToFavorite,
                    ),
              ),
    );
  }
}
