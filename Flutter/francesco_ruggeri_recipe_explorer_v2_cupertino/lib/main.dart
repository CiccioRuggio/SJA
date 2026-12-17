import 'package:flutter/cupertino.dart';
import 'app_colors.dart';
import 'app_router.dart';

void main() {
  runApp(const RecipeExplorer());
}

class RecipeExplorer extends StatelessWidget {
  const RecipeExplorer({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Recipe Explorer',
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        primaryColor: sabbia,
        scaffoldBackgroundColor: crema,
        barBackgroundColor: sabbiaChiara,
      ),
      initialRoute: AppRouter.home,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
