import 'package:flutter/material.dart';
import 'package:flutter_application_5_ex02/pages/orderView.dart';
import 'package:flutter_application_5_ex02/pages/shared/appBar.dart';

class MyCompletedOrderPage extends StatelessWidget {
  const MyCompletedOrderPage({super.key});
  static const route = "/completedOrder";

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments! as CompletedOrderArgs;
    final categoryColor = args.categoryColor;
    final categoryTint = Color.fromARGB(
      24,
      categoryColor.red,
      categoryColor.green,
      categoryColor.blue,
    );

    return Scaffold(
      appBar: MyAppBar(
        title: "Ordine completato",
        showLeading: false,
        showActions: false,
        leadingRoute: "",
        categoryColor: categoryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Card(
              elevation: 3,
              shadowColor: Color.fromARGB(
                40,
                categoryColor.red,
                categoryColor.green,
                categoryColor.blue,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 16,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      color: categoryColor,
                      size: 64,
                    ),
                    const Text(
                      "Grazie per il tuo acquisto!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Text(
                      "Il tuo ordine è stato completato.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF536967), fontSize: 15),
                    ),
                    const Divider(color: Color(0xFFE0ECEA), height: 1),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: categoryTint,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 6,
                        children: [
                          const Text(
                            "Prodotto acquistato",
                            style: TextStyle(
                              color: Color(0xFF536967),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            args.productName,
                            style: TextStyle(
                              color: categoryColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Totale pagato",
                          style: TextStyle(
                            color: Color(0xFF536967),
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          "€${args.totalPrice.toStringAsFixed(2)}",
                          style: TextStyle(
                            color: categoryColor,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.popUntil(context, (route) => route.isFirst);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: categoryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        "Torna alla Home",
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
