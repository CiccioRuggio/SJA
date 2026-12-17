import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/recipe_model.dart';

Future<List<RecipeModel>> getRecipes() async {
  final response = await http.get(
    Uri.parse("https://dummyjson.com/recipes"), // prof non so se c'era un motivo effettivo per limitarlo a 15, ma ho visto che erano poche di più e non rallenta quindi l'ho levato, spero non sia un problema <3
    // Uri.parse("https://dummyjson.com/recipes?limit=15"),
  );
  debugPrint("statusCode: ${response.statusCode}");

  final jsonData = json.decode(response.body);
  final jsonDataList = jsonData['recipes'] as List<dynamic>;

  return List.from(jsonDataList).map((recipeJson) {
    return RecipeModel.fromJson(recipeJson);
  }).toList();
}

Future<RecipeModel> getRecipeById(int id) async {
  final response = await http.get(
    Uri.parse("https://dummyjson.com/recipes/$id"),
  );
  debugPrint("statusCode: ${response.statusCode}");

  final jsonData = json.decode(response.body);
  return RecipeModel.fromJson(jsonData);
}
