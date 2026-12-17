import 'package:flutter/cupertino.dart';
import 'models/recipe_args.dart';
import 'pages/homepage.dart';
import 'pages/info.dart';
import 'pages/recipes_list.dart';
import 'pages/recipes_details.dart';

class AppRouter {
  static const String home = '/';
  static const String recipes = '/recipes';
  static const String recipeDetail = '/recipe-detail';
  static const String info = '/info';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case recipes:
        return _page(const RecipesList(), settings);
      case recipeDetail:
        final args = settings.arguments as RecipeArgs;
        return _page(RecipeDetails(id: args.id), settings);
      case info:
        return _page(const InfoWidget(), settings);
      case home:
      default:
        return _page(const HomeWidget(), settings);
    }
  }

  static CupertinoPageRoute _page(Widget screen, RouteSettings settings) {
    return CupertinoPageRoute(builder: (_) => screen, settings: settings);
  }
}
