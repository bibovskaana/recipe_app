import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/async_view.dart';
import '../widgets/meal_card.dart';
import '../widgets/search_field.dart';
import 'recipe_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final _service = MealService();
  late Future<List<Meal>> _meals = _service.mealsByCategory(widget.category);

  void _search(String value) {
    final query = value.trim();
    setState(() {
      _meals = query.isEmpty
          ? _service.mealsByCategory(widget.category)
          : _service.search(query, widget.category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: Column(
        children: [
          SearchField(hint: 'Пребарај јадење', onChanged: _search),
          Expanded(
            child: AsyncView<List<Meal>>(
              future: _meals,
              builder: (meals) {
                if (meals.isEmpty) {
                  return const Center(child: Text('Нема резултати'));
                }
                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  gridDelegate:
                  const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,
                    childAspectRatio: 0.8,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: meals.length,
                  itemBuilder: (_, i) => MealCard(
                    meal: meals[i],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RecipeScreen(
                            recipe: _service.recipe(meals[i].id)),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
