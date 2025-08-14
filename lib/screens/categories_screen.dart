import 'package:flutter/material.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/meals_screen.dart';
import 'package:meals_app/widgets/category_grid_item.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({
    super.key,
    required this.addToFavorite,
    required this.meals,
  });
  final void Function(Meal meal) addToFavorite;
  final List<Meal> meals;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView(
        padding: EdgeInsets.all(20),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.5,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        children: [
          for (var category in availableCategories)
            CategoryGridItem(
              category: category,
              onSelect: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder:
                        (context) => MealsScreen(
                          title: category.title,
                          meals:
                              meals
                                  .where(
                                    (meal) =>
                                        meal.categories.contains(category.id),
                                  )
                                  .toList(),
                          addToFavorite: addToFavorite,
                        ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
