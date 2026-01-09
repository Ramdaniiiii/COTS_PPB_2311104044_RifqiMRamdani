import 'package:flutter/material.dart';
import '../../services/recipe_service.dart';

class AddRecipePage extends StatefulWidget {
  const AddRecipePage({super.key});

  @override
  State<AddRecipePage> createState() => _AddRecipePageState();
}

class _AddRecipePageState extends State<AddRecipePage> {
  final titleCtrl = TextEditingController();
  final ingCtrl = TextEditingController();
  final stepCtrl = TextEditingController();
  String category = "Sarapan";
  bool isLoading = false;

  @override
  void dispose() {
    titleCtrl.dispose();
    ingCtrl.dispose();
    stepCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Resep")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: "Judul Resep"),
            ),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: category,
              items: ["Sarapan", "Makan Siang", "Makan Malam", "Dessert"]
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => category = v!),
              decoration: const InputDecoration(labelText: "Kategori"),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: ingCtrl,
              decoration: const InputDecoration(labelText: "Bahan"),
              maxLines: 2,
            ),

            const SizedBox(height: 8),

            TextField(
              controller: stepCtrl,
              decoration: const InputDecoration(labelText: "Langkah"),
              maxLines: 3,
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        if (titleCtrl.text.isEmpty ||
                            ingCtrl.text.isEmpty ||
                            stepCtrl.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                                  Text("Semua field wajib diisi"),
                            ),
                          );
                          return;
                        }

                        setState(() => isLoading = true);

                        try {
                          await RecipeService.addRecipe(
                            title: titleCtrl.text,
                            category: category,
                            ingredients: ingCtrl.text,
                            steps: stepCtrl.text,
                          );

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Resep berhasil ditambahkan"),
                              ),
                            );
                            Navigator.pop(context);
                          }
                        } catch (e) {
                          setState(() => isLoading = false);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  "Gagal menambahkan resep"),
                            ),
                          );
                        }
                      },
                child: isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text("Simpan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
