import 'package:flutter/material.dart';

void NavigateTaAPage(
  BuildContext context,
  String route, {
  Object? argumentsPassed,
}) {
  Navigator.pushNamed(context, route, arguments: argumentsPassed);
}
