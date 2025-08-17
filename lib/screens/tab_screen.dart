import 'package:flutter/material.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/widgets/main_drawer.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/categories_screen.dart';
import 'package:meals_app/screens/filters_screen.dart';
import 'package:meals_app/screens/meals_screen.dart';

List<Meal> favorites = [];
Map<Filter, bool> filters = {
  Filter.glutonFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan: false,
};

class TabScreen extends StatefulWidget {
  const TabScreen({super.key});

  @override
  State<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends State<TabScreen> {
  int currentIndex = 0;
  String title = 'Pick your category';

  Widget? content;
  void addToFavorites(Meal meal) {
    bool isExist = favorites.contains(meal);
    setState(() {
      if (isExist) {
        favorites.remove(meal);
      } else {
        favorites.add(meal);
      }
    });
  }

  void _onSelectScreen(String identifier) async {
    Navigator.of(context).pop();
    if (identifier == 'filters') {
      filters =
          (await Navigator.of(context).push<Map<Filter, bool>>(
            MaterialPageRoute(builder: (ctx) => const FiltersScreen()),
          ))!;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    if (currentIndex == 1) {
      title = 'Favorites';
      content = MealsScreen(meals: favorites, addToFavorite: addToFavorites);
    } else {
      title = 'Pick your category';
      final filteredMeals =
          dummyMeals.where((meal) {
            if (filters[Filter.glutonFree]! && !meal.isGlutenFree) {
              return false;
            }
            if (filters[Filter.lactoseFree]! && !meal.isLactoseFree) {
              return false;
            }
            if (filters[Filter.vegan]! && !meal.isVegan) {
              return false;
            }
            if (filters[Filter.vegetarian]! && !meal.isVegetarian) {
              return false;
            }
            return true;
          }).toList();
      content = CategoriesScreen(
        addToFavorite: addToFavorites,
        meals: filteredMeals,
      );
    }
    return Scaffold(
      drawer: MainDrawer(onSelectScreen: _onSelectScreen),
      appBar: AppBar(title: Text(title)),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
        ],
      ),
      body: content,
    );
  }
}
