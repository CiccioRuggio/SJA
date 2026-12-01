import 'package:flutter/material.dart';
import 'package:flutter_application_5_ex02/pages/model/productsModel.dart';
import 'package:flutter_application_5_ex02/pages/productDetails.dart';
import 'package:flutter_application_5_ex02/pages/shared/navigation.dart';

class ProductArgs {
  final String category;
  final String longCaption;
  final String productName;
  final String techSkill;
  final String marca;
  final double price;
  final int avaibility;

  ProductArgs({
    required this.avaibility,
    required this.longCaption,
    required this.productName,
    required this.techSkill,
    required this.category,
    required this.marca,
    required this.price,
  });
}

class MyProductList extends StatelessWidget {
  final Productsmodel product;
  const MyProductList({super.key, required this.product});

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

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case "smartphone":
        return Icons.phone_android_rounded;
      case "computer":
        return Icons.computer_rounded;
      case "tablet":
        return Icons.tablet_android_rounded;
      case "accessori":
        return Icons.headphones_rounded;
      default:
        return Icons.devices_other_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = _getCategoryColor(product.category);
    final categoryTint = Color.fromARGB(
      24,
      accentColor.red,
      accentColor.green,
      accentColor.blue,
    );
    final availabilityColor = product.avaibility == 0
        ? const Color(0xFFC44C4C)
        : accentColor;
    final availabilityTint = Color.fromARGB(
      20,
      availabilityColor.red,
      availabilityColor.green,
      availabilityColor.blue,
    );
    final availability = product.avaibility == 0
        ? "Esaurito"
        : "${product.avaibility} disponibili";

    return Card(
      color: Colors.white,
      elevation: 2,
      shadowColor: Color.fromARGB(
        30,
        accentColor.red,
        accentColor.green,
        accentColor.blue,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: categoryTint,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(
                _getCategoryIcon(product.category),
                color: accentColor,
                size: 25,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text(
                    product.productName,
                    style: const TextStyle(
                      color: Color(0xFF203432),
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    product.marca,
                    style: const TextStyle(
                      color: Color(0xFF536967),
                      fontSize: 14,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: availabilityTint,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      availability,
                      style: TextStyle(
                        color: availabilityColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: () {
                    NavigateTaAPage(
                      context,
                      MyProductDetailsPage.route,
                      argumentsPassed: ProductArgs(
                        avaibility: product.avaibility,
                        longCaption: product.longCaption,
                        productName: product.productName,
                        techSkill: product.techSkill,
                        category: product.category,
                        marca: product.marca,
                        price: product.price,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: accentColor.computeLuminance() > 0.4
                        ? Colors.black87
                        : Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Dettagli"),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: categoryTint,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "€${product.price.toStringAsFixed(2)}",
                    style: TextStyle(
                      color: accentColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
