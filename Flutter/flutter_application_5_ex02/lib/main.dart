import 'package:flutter/material.dart';
import 'package:flutter_application_5_ex02/pages/categoryProducts.dart';
import 'package:flutter_application_5_ex02/pages/completedOrder.dart';
import 'package:flutter_application_5_ex02/pages/contact.dart';
import 'package:flutter_application_5_ex02/pages/home.dart';
import 'package:flutter_application_5_ex02/pages/orderView.dart';
import 'package:flutter_application_5_ex02/pages/productDetails.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: MyHomePage.route,
      onGenerateRoute: (settings) {
        if (settings.name == MyHomePage.route) {
          return MaterialPageRoute(
            settings: RouteSettings(
              name: settings.name,
              // arguments:
            ),
            builder: (_) => const MyHomePage(),
          );
        }
        return null;
      },
      routes: {
        MyCategoryProducts.route: (context) => const MyCategoryProducts(),
        MyProductDetailsPage.route: (context) => const MyProductDetailsPage(),
        MyOrderPage.route: (context) => const MyOrderPage(),
        MyCompletedOrderPage.route: (context) => const MyCompletedOrderPage(),
      },
    );
  }
}
