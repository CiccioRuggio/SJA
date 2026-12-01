import 'package:flutter/material.dart';
import 'package:flutter_application_4_ex01/pages/home_centr.dart';
import 'package:flutter_application_4_ex01/pages/shared/appBar.dart';

class MyInfoCentrPage extends StatelessWidget {
  const MyInfoCentrPage({super.key});

  static const route = "/infoPage";
  static const String infoTitle = "Info App";

  @override
  Widget build(BuildContext context) {
    final Args = ModalRoute.of(context)!.settings.arguments! as GeneralArgs;
    return Scaffold(
      appBar: MyAppBar(
        title: infoTitle,
        showLeading: true,
        showActions: false,
        leadingRoute: "",
      ),
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF4FAF9),
            border: Border.all(color: const Color(0xFFD5ECE9)),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Informazioni sull'applicazione",
                  style: TextStyle(
                    fontSize: 23,
                    color: Color(0xFF318B83),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  "Nome dell'applicazione: ${Args.appTitle}",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color.fromARGB(255, 72, 167, 159),
                    fontSize: 16,
                  ),
                ),
                Text(
                  "Versione dell'App: ${Args.appVersion}",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color.fromARGB(255, 72, 167, 159),
                    fontSize: 16,
                  ),
                ),
                Text(
                  "Sviluppatore: ${Args.appDeveloper}",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color.fromARGB(255, 72, 167, 159),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
