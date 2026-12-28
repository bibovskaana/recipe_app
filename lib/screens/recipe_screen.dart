import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/recipe.dart';
import '../widgets/async_view.dart';

class RecipeScreen extends StatelessWidget {
  final Future<Recipe> recipe;

  const RecipeScreen({super.key, required this.recipe});

  Widget _section(String title, Widget child) => Card(
    margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          child,
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Рецепт')),
      body: AsyncView<Recipe>(
        future: recipe,
        builder: (r) => ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            Image.network(r.image, height: 280, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Text(r.name,
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.w800)),
            ),
            _section(
              'Состојки',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final item in r.ingredients)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text('• $item'),
                    ),
                ],
              ),
            ),
            _section('Инструкции', Text(r.instructions)),
            if (r.youtube.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(12),
                child: FilledButton.icon(
                  icon: const Icon(Icons.play_circle_outline),
                  label: const Text('Гледај на YouTube'),
                  onPressed: () => launchUrl(Uri.parse(r.youtube),
                      mode: LaunchMode.externalApplication),
                ),
              ),
          ],
        ),
      ),
    );
  }
}