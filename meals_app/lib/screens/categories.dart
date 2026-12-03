import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';
import '../widgets/category_grid_item.dart';
import '../data/dummy_data.dart';
import 'meals.dart';
import '../models/category.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen(
      {Key? key, required this.onToggleFavorites, required this.availableMeals})
      : super(key: key);

  final void Function(Meal meal) onToggleFavorites;
  final List<Meal> availableMeals;

  void _selectCategory(BuildContext context, Category category) {
    final filteredMeals = availableMeals
        .where(((element) => element.categories.contains(category.id)))
        .toList();
    // Navigator.push(context, route)
    Navigator.of(context).push(
      MaterialPageRoute(
          builder: (ctx) => MealsScreen(
                title: 'Some title',
                meals: filteredMeals,
                onToggleFavorites: onToggleFavorites,
              )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 3 / 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20),
        children: [
          for (final category in availableCategories)
            CategoryGridItem(
              category: category,
              onSelectedCategory: () {
                _selectCategory(context, category);
              },
            ),
        ]);
  }
}
