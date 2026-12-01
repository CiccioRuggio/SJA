import 'package:flutter/material.dart';
import 'package:flutter_application_4_ex01/pages/destination_centr.dart';
import 'package:flutter_application_4_ex01/pages/home_centr.dart';
import 'package:flutter_application_4_ex01/pages/infoDestionation.dart';
import 'package:flutter_application_4_ex01/pages/info_centr.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: MyHomeCentrilizedPage.route,
      onGenerateRoute: (settings) {
        if (settings.name == MyHomeCentrilizedPage.route) {
          return MaterialPageRoute(
            settings: RouteSettings(
              name: settings.name,
              arguments: GeneralArgs(
                appTitle: "Traveler Explorer",
                appVersion: "1.0.0",
                appDeveloper: "Francesco Ruggeri",
              ),
            ),
            builder: (_) => const MyHomeCentrilizedPage(),
          );
        }
        return null;
      },
      routes: {
        MyInfoCentrPage.route: (context) => const MyInfoCentrPage(),
        MyDestinationPAge.route: (context) => const MyDestinationPAge(),
        MyInfoDestinationPage.route: (context) => const MyInfoDestinationPage(),
      },
    );
  }
}
