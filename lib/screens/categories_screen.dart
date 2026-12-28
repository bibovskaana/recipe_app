import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/meal_service.dart';
import '../widgets/async_view.dart';
import '../widgets/category_card.dart';
import '../widgets/search_field.dart';
import 'meals_screen.dart';
import 'recipe_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final _service = MealService();
  late final Future<List<Category>> _categories = _service.categories();
  String _query = '';

  void _open(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Категории'),
        actions: [
          IconButton(
            icon: const Icon(Icons.casino_outlined),
            tooltip: 'Рандом рецепт на денот',
            onPressed: () =>
                _open(RecipeScreen(recipe: _service.randomRecipe())),
          ),
        ],
      ),
      body: Column(
        children: [
          SearchField(
            hint: 'Пребарај категорија',
            onChanged: (value) => setState(() => _query = value.toLowerCase()),
          ),
          Expanded(
            child: AsyncView<List<Category>>(
              future: _categories,
              builder: (all) {
                final items = all
                    .where((c) => c.name.toLowerCase().contains(_query))
                    .toList();
                if (items.isEmpty) {
                  return const Center(child: Text('Нема резултати'));
                }
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (_, i) => CategoryCard(
                    category: items[i],
                    onTap: () => _open(MealsScreen(category: items[i].name)),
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