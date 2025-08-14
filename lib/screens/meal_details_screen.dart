import 'package:flutter/material.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/screens/tab_screen.dart';

class MealDetailsScreen extends StatelessWidget {
  const MealDetailsScreen({
    super.key,
    required this.meal,
    required this.addToFavorite,
  });
  final Meal meal;
  final void Function(Meal meal) addToFavorite;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title),
        actions: [FavoriteStar(addToFavorite: addToFavorite, meal: meal)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              meal.imageUrl,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 12),
            Text(
              'Ingeridents',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            for (var ingredient in meal.ingredients)
              Text(
                ingredient,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            SizedBox(height: 16),
            Text(
              'Steps',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            for (var step in meal.steps)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),

                child: Text(
                  step,
                  textAlign: TextAlign.center,

                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class FavoriteStar extends StatefulWidget {
  const FavoriteStar({
    super.key,
    required this.addToFavorite,
    required this.meal,
  });

  final void Function(Meal meal) addToFavorite;
  final Meal meal;

  @override
  State<FavoriteStar> createState() => _FavoriteStarState();
}

class _FavoriteStarState extends State<FavoriteStar> {
  @override
  Widget build(BuildContext context) {
    bool isExist = favorites.contains(widget.meal);
    return IconButton(
      onPressed: () {
        setState(() {
          widget.addToFavorite(widget.meal);
        });
      },
      icon: isExist ? Icon(Icons.star, color: Colors.amber) : Icon(Icons.star),
    );
  }
}
