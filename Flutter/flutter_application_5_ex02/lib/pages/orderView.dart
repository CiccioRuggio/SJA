import "package:flutter/material.dart";
import "package:flutter_application_5_ex02/pages/completedOrder.dart";
import "package:flutter_application_5_ex02/pages/productDetails.dart";
import "package:flutter_application_5_ex02/pages/shared/appBar.dart";
import "package:flutter_application_5_ex02/pages/shared/navigation.dart";

class MyOrderPage extends StatelessWidget {
  const MyOrderPage({super.key});

  static const route = "/orderPage";
  static const String title = "Riepilogo ordine";

  static const double speditionCost = 5.99;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments! as OrderArgs;
    final totalPrice = speditionCost + args.price;
    final categoryColor = args.categoryColor;
    final categoryTint = Color.fromARGB(
      24,
      categoryColor.red,
      categoryColor.green,
      categoryColor.blue,
    );

    return Scaffold(
      appBar: MyAppBar(
        title: title,
        showLeading: true,
        showActions: false,
        leadingRoute: "",
        categoryColor: categoryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 18,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: categoryTint,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "RIEPILOGO",
                        style: TextStyle(
                          color: categoryColor,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                    const Text(
                      "Il tuo ordine",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        height: 1.15,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: categoryTint,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Color.fromARGB(
                            65,
                            categoryColor.red,
                            categoryColor.green,
                            categoryColor.blue,
                          ),
                        ),
                      ),
                      child: Row(
                        spacing: 12,
                        children: [
                          Icon(
                            Icons.shopping_bag_outlined,
                            color: categoryColor,
                            size: 26,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 5,
                              children: [
                                Text(
                                  args.productName,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  args.marca,
                                  style: const TextStyle(
                                    color: Color(0xFF536967),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(color: Color(0xFFE0ECEA), height: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Prezzo prodotto",
                          style: TextStyle(
                            color: Color(0xFF536967),
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          "€${args.price.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Spedizione",
                          style: TextStyle(
                            color: Color(0xFF536967),
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          "€${speditionCost.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: categoryTint,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Totale",
                            style: TextStyle(
                              color: categoryColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            "€${totalPrice.toStringAsFixed(2)}",
                            style: TextStyle(
                              color: categoryColor,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Icon(
                          Icons.local_shipping_outlined,
                          color: categoryColor,
                          size: 22,
                        ),
                        const Expanded(
                          child: Text(
                            "La spedizione standard è inclusa nel totale.",
                            style: TextStyle(
                              color: Color(0xFF536967),
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Divider(color: Color(0xFFE0ECEA), height: 1),

                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        spacing: 2,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.red,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 28,
                                vertical: 14,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: Text(
                              "Annulla",
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              NavigateTaAPage(
                                context,
                                MyCompletedOrderPage.route,
                                argumentsPassed: CompletedOrderArgs(
                                  productName: args.productName,
                                  totalPrice: totalPrice,
                                  categoryColor: categoryColor,
                                ),
                              );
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
                            child: Text(
                              "Conferma Ordine",
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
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

class CompletedOrderArgs {
  final String productName;
  final double totalPrice;
  final Color categoryColor;

  CompletedOrderArgs({
    required this.productName,
    required this.totalPrice,
    required this.categoryColor,
  });
}
