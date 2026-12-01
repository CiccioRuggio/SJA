import 'package:flutter/material.dart';
import 'package:flutter_application_4_ex01/pages/home_centr.dart';

void NavigateToAPage(
  BuildContext context,
  String route, {
  Object? argumentsPassed,
}) {
  final args = ModalRoute.of(context)!.settings.arguments! as GeneralArgs;
  Navigator.pushNamed(context, route, arguments: argumentsPassed ?? args);
}
