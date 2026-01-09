import 'package:flutter/material.dart';
import '../../services/recipe_service.dart';
import '../../models/recipe_model.dart';
import 'recipe_detail_page.dart';

class RecipeListPage extends StatefulWidget {
  const RecipeListPage({super.key});

  @override
  State<RecipeListPage> createState() => _RecipeListPageState();
}

class _RecipeListPageState extends State<RecipeListPage> {
  String category = "Semua";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Resep")),
      body: FutureBuilder<List<Recipe>>(
        future: RecipeService.getRecipes(),
        builder: (context, snapshot) {
          // ⏳ loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ error
          if (snapshot.hasError) {
            return Center(
              child: Text("Error: ${snapshot.error}"),
            );
          }

          // 📭 kosong
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Tidak ada resep"));
          }

          var recipes = snapshot.data!;
          if (category != "Semua") {
            recipes = recipes.where((e) => e.category == category).toList();
          }

          return Column(
            children: [
              // 🔍 SEARCH (UI aja dulu)
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: "Cari resep atau bahan...",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              // 🏷️ FILTER
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final c in [
                      "Semua",
                      "Sarapan",
                      "Makan Siang",
                      "Makan Malam",
                      "Dessert"
                    ])
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ChoiceChip(
                          label: Text(c),
                          selected: category == c,
                          onSelected: (_) => setState(() => category = c),
                        ),
                      ),
                  ],
                ),
              ),

              // 📋 LIST RESEP
              Expanded(
                child: ListView.builder(
                  itemCount: recipes.length,
                  itemBuilder: (_, i) {
                    final r = recipes[i];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.restaurant),
                        ),
                        title: Text(r.title),
                        subtitle: Text(r.category),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                RecipeDetailPage(recipe: r),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
