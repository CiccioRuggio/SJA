import 'package:flutter/material.dart';
import 'package:flutter_application_5_ex02/pages/orderView.dart';
import 'package:flutter_application_5_ex02/pages/shared/appBar.dart';
import 'package:flutter_application_5_ex02/pages/shared/navigation.dart';
import 'package:flutter_application_5_ex02/pages/shared/productList.dart';

class MyProductDetailsPage extends StatelessWidget {
  const MyProductDetailsPage({super.key});

  static const route = "/productDetails";

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case "smartphone":
        return Colors.blue;
      case "computer":
        return const Color(0xFF318B83);
      case "tablet":
        return Colors.purple;
      case "accessori":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments! as ProductArgs;
    final categoryColor = _getCategoryColor(args.category);
    final categoryTint = Color.fromARGB(
      24,
      categoryColor.red,
      categoryColor.green,
      categoryColor.blue,
    );
    final availability = args.avaibility == 0
        ? "Non disponibile"
        : "${args.avaibility} ${args.avaibility == 1 ? "pezzo" : "pezzi"} disponibili";

    final Color avaibilityColor = args.avaibility == 0
        ? const Color.fromARGB(167, 232, 68, 56)
        : const Color.fromARGB(147, 108, 209, 111);

    return Scaffold(
      appBar: MyAppBar(
        title: args.productName,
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
                  spacing: 16,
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
                        args.category,
                        style: TextStyle(
                          color: categoryColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      args.productName,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        height: 1.15,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          args.marca,
                          style: TextStyle(
                            color: categoryColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: categoryTint,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            "€${args.price.toStringAsFixed(2)}",
                            style: TextStyle(
                              color: categoryColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Divider(color: Color(0xFFE0ECEA), height: 1),
                    Text(
                      args.longCaption,
                      style: const TextStyle(
                        color: Color(0xFF536967),
                        fontSize: 16,
                        height: 1.5,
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 16,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 12,
                            children: [
                              Icon(
                                Icons.tune_rounded,
                                color: categoryColor,
                                size: 22,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 5,
                                  children: [
                                    const Text(
                                      "Caratteristiche tecniche",
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFF536967),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      args.techSkill,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.black87,
                                        height: 1.4,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Divider(color: Color(0xFFD5ECE9), height: 1),
                          Row(
                            spacing: 12,
                            children: [
                              Icon(
                                Icons.inventory_2_outlined,
                                color: categoryColor,
                                size: 22,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 5,
                                  children: [
                                    const Text(
                                      "Disponibilità",
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFF536967),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: avaibilityColor,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          availability,
                                          style: const TextStyle(
                                            fontSize: 15,
                                            color: Colors.black87,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Divider(color: Color(0xFFE0ECEA), height: 1),

                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          NavigateTaAPage(
                            context,
                            MyOrderPage.route,
                            argumentsPassed: OrderArgs(
                              marca: args.marca,
                              price: args.price,
                              productName: args.productName,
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
                          "Acquista",
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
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

class OrderArgs {
  final String productName;
  final double price;
  final String marca;
  final Color categoryColor;

  OrderArgs({
    required this.marca,
    required this.price,
    required this.productName,
    required this.categoryColor,
  });
}
