import 'package:flutter/material.dart';
import 'package:flutter_application_4_ex01/pages/destination_centr.dart';
import 'package:flutter_application_4_ex01/pages/shared/appBar.dart';
import 'package:flutter_application_4_ex01/pages/shared/navigation.dart';

class GeneralArgs {
  String appTitle;
  String appVersion;
  String appDeveloper;

  GeneralArgs({
    required this.appTitle,
    required this.appVersion,
    required this.appDeveloper,
  });
}

class MyHomeCentrilizedPage extends StatelessWidget {
  const MyHomeCentrilizedPage({super.key});

  static const route = "/";

  @override
  Widget build(BuildContext context) {
    final Args = ModalRoute.of(context)!.settings.arguments! as GeneralArgs;

    return Scaffold(
      appBar: MyAppBar(
        title: Args.appTitle,
        showLeading: false,
        showActions: true,
        leadingRoute: "",
      ),
      body: Container(
        margin: EdgeInsets.only(top: 20, left: 40, right: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(
              child: Text(
                "Benvenuto in Travel Expoler!",
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 25),
              ),
            ),
            const SizedBox(height: 300),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF4FAF9),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFD5ECE9)),
              ),
              child: Column(
                spacing: 12,
                children: [
                  Text(
                    "Questa app ti permette di navigare in varie offerte per il tuo vaggio!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF536967),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(
                        0xFF318B83,
                      ), // Stesso accentColor delle card
                      foregroundColor: Colors.white, // Colore di testo e icona
                      elevation: 2,
                      shadowColor: const Color(0x1F164B49),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          16,
                        ), // Stessi angoli arrotondati
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.3,
                      ),
                    ),
                    onPressed: () {
                      NavigateToAPage(context, MyDestinationPAge.route);
                    },
                    child: const Text("Esplora destinazioni"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
