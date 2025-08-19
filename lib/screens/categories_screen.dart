import 'package:flutter/material.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/meals_screen.dart';
import 'package:meals_app/widgets/category_grid_item.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key, required this.meals});

  final List<Meal> meals;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      //  lowerBound: 0, default
      //  upperBound: 1, default
      duration: Duration(milliseconds: 300),
    );
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _animationController,
        child: GridView(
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
                                widget.meals
                                    .where(
                                      (meal) =>
                                          meal.categories.contains(category.id),
                                    )
                                    .toList(),
                          ),
                    ),
                  );
                },
              ),
          ],
        ),
        builder:
            (context, child) => Padding(
              padding: EdgeInsets.only(
                top: 100 - _animationController.value * 100,
              ),
              child: child,
            ),
      ),
    );
  }
}
