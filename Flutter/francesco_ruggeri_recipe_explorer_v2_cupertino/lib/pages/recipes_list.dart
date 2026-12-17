import 'package:flutter/cupertino.dart';
import '../app_colors.dart';
import '../app_router.dart';
import '../models/recipe_args.dart';
import '../models/recipe_model.dart';
import '../services/recipe_service.dart';

class RecipesList extends StatefulWidget {
  const RecipesList({super.key});

  @override
  State<RecipesList> createState() => _RecipesListState();
}

class _RecipesListState extends State<RecipesList> {
  late Future<List<RecipeModel>> futureRecipes;

  @override
  void initState() {
    futureRecipes = getRecipes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Tutte le ricette'),
      ),
      child: FutureBuilder<List<RecipeModel>>(
        future: futureRecipes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CupertinoActivityIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text("Errore nel caricamento"));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final r = snapshot.data![index];
              return GestureDetector(
                onTap:
                    () => Navigator.pushNamed(
                      context,
                      AppRouter.recipeDetail,
                      arguments: RecipeArgs(r.id!),
                    ),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: CupertinoDynamicColor.resolve(sabbiaChiara, context),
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
                    children: [
                      Image(
                        image: NetworkImage(r.image!),
                        width: 70,
                        height: 70,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              r.name!,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              r.cuisine!,
                              style: TextStyle(
                                color: CupertinoDynamicColor.resolve(
                                  testoSecondario,
                                  context,
                                ),
                              ),
                            ),
                            Text('${r.prepTimeMinutes} min di preparazione'),
                          ],
                        ),
                      ),
                      Icon(
                        CupertinoIcons.chevron_right,
                        color: CupertinoDynamicColor.resolve(sabbia, context),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
