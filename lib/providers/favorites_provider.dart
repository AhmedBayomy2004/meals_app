import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/models/meal.dart';

class FavortiesNotifier extends StateNotifier<List<Meal>> {
  FavortiesNotifier() : super([]);
  bool toggleFavoriteStatus(Meal meal) {
    bool isExist = state.contains(meal);
    if (isExist) {
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favoriteProvider = StateNotifierProvider<FavortiesNotifier, List<Meal>>((
  ref,
) {
  return FavortiesNotifier();
});
