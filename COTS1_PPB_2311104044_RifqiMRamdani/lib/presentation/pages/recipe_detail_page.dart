import 'package:flutter/material.dart';
import '../../models/recipe_model.dart';

class RecipeDetailPage extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetailPage({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Resep"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔥 GANTI IMAGE DENGAN ICON
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.restaurant_menu,
                size: 80,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              recipe.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Chip(label: Text(recipe.category)),

            const SizedBox(height: 16),

            const Text(
              "Bahan-bahan",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(recipe.ingredients),

            const SizedBox(height: 16),

            const Text(
              "Langkah-langkah",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(recipe.steps),

            if (recipe.note.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text(
                "Catatan",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(recipe.note),
            ],
          ],
        ),
      ),
    );
  }
}
