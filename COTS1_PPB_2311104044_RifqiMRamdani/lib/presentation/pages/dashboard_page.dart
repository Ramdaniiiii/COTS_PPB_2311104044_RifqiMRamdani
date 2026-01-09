import 'package:flutter/material.dart';
import '../../services/recipe_service.dart';
import '../../models/recipe_model.dart';
import '../widgets/summary_card.dart';
import 'recipe_list_page.dart';
import 'add_recipe_page.dart';
import 'recipe_detail_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resep Masakan"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RecipeListPage(),
                ),
              );
            },
            child: const Text(
              "Daftar Resep",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<Recipe>>(
        future: RecipeService.getRecipes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Tidak ada resep"));
          }

          final recipes = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔹 SUMMARY
                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    SummaryCard(
                        title: "Total Resep", value: recipes.length),
                    SummaryCard(
                        title: "Sarapan",
                        value: recipes
                            .where((r) => r.category == "Sarapan")
                            .length),
                    SummaryCard(
                        title: "Makan Siang & Malam",
                        value: recipes
                            .where((r) => r.category.contains("Makan"))
                            .length),
                    SummaryCard(
                        title: "Dessert",
                        value: recipes
                            .where((r) => r.category == "Dessert")
                            .length),
                  ],
                ),

                const SizedBox(height: 24),

                /// 🔹 RESEP TERBARU
                const Text(
                  "Resep Terbaru",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                ...recipes.take(3).map(
                  (r) => Card(
                    child: ListTile(
                      leading: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.restaurant_menu,
                          color: Colors.grey,
                        ),
                      ),
                      title: Text(r.title),
                      subtitle: Text(r.category),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                RecipeDetailPage(recipe: r),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔹 BUTTON TAMBAH
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AddRecipePage(),
                        ),
                      );
                    },
                    child: const Text("Tambah Resep Baru"),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
