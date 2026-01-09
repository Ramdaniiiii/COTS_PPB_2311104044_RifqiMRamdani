import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config/app_config.dart';
import '../models/recipe_model.dart';

class RecipeService {
  /// 👉 GET SEMUA RESEP
  static Future<List<Recipe>> getRecipes() async {
    final response = await http.get(
      Uri.parse('${AppConfig.recipesEndpoint}?select=*'),
      headers: {
        'apikey': AppConfig.supabaseKey,
        'Authorization': 'Bearer ${AppConfig.supabaseKey}',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil data resep');
    }

    final List data = jsonDecode(response.body);
    return data.map((e) => Recipe.fromJson(e)).toList();
  }

  /// 👉 POST TAMBAH RESEP (TANPA IMAGE)
  static Future<void> addRecipe({
    required String title,
    required String category,
    required String ingredients,
    required String steps,
  }) async {
    final response = await http.post(
      Uri.parse(AppConfig.recipesEndpoint),
      headers: {
        'apikey': AppConfig.supabaseKey,
        'Authorization': 'Bearer ${AppConfig.supabaseKey}',
        'Content-Type': 'application/json',
        'Prefer': 'return=representation',
      },
      body: jsonEncode({
        'title': title,
        'category': category,
        'ingredients': ingredients,
        'steps': steps,
        'note': '',
      }),
    );

    if (response.statusCode != 201) {
      throw Exception('Gagal menambahkan resep');
    }
  }

  /// 👉 DELETE RESEP
  static Future<void> deleteRecipe(int id) async {
    final response = await http.delete(
      Uri.parse('${AppConfig.recipesEndpoint}?id=eq.$id'),
      headers: {
        'apikey': AppConfig.supabaseKey,
        'Authorization': 'Bearer ${AppConfig.supabaseKey}',
      },
    );

    if (response.statusCode != 204) {
      throw Exception('Gagal menghapus resep');
    }
  }
}
