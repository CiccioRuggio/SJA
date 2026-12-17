import 'package:flutter/cupertino.dart';
import '../app_colors.dart';
import '../models/recipe_model.dart';
import '../services/recipe_service.dart';

class RecipeDetails extends StatefulWidget {
  const RecipeDetails({super.key, required this.id});

  final int id;

  @override
  State<RecipeDetails> createState() => _RecipeDetailsState();
}

class _RecipeDetailsState extends State<RecipeDetails> {
  late Future<RecipeModel> futureRecipe;

  @override
  void initState() {
    futureRecipe = getRecipeById(widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Dettaglio ricetta'),
      ),
      child: FutureBuilder<RecipeModel>(
        future: futureRecipe,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CupertinoActivityIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text("Errore nel caricamento"));
          }
          final r = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image(
                      image: NetworkImage(r.image!),
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      r.name!,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${r.cuisine} • ${r.difficulty}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: CupertinoDynamicColor.resolve(sabbia, context),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: CupertinoDynamicColor.resolve(
                          sabbiaChiara,
                          context,
                        ),
                        border: Border.all(
                          color: CupertinoDynamicColor.resolve(
                            sabbiaBordo,
                            context,
                          ),
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${r.prepTimeMinutes} min'),
                          Text('${r.servings} porzioni'),
                          Text('★ ${r.rating}'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Ingredienti',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (final i in r.ingredients!)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text(
                          '• $i',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    const SizedBox(height: 20),
                    const Text(
                      'Preparazione',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (int n = 0; n < r.instructions!.length; n++)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          '${n + 1}. ${r.instructions![n]}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
