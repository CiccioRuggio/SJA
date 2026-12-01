import 'package:flutter/material.dart';

class Category {
  final String name;
  final String description;
  final IconData icon;
  final MaterialColor color;

  const Category({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
  });
}
