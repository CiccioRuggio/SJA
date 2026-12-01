import 'package:flutter/material.dart';
import 'package:flutter_application_5_ex02/pages/categoryProducts.dart';
import 'package:flutter_application_5_ex02/pages/model/categoryModel.dart';
import 'package:flutter_application_5_ex02/pages/shared/navigation.dart';

class MyCategoryList extends StatelessWidget {
  final CategoryModel category;

  const MyCategoryList({super.key, required this.category});

  Color getCategoryColor(String colorName) {
    switch (colorName.toLowerCase()) {
      case "blue":
        return Colors.blue;
      case 'teal':
        return const Color(0xFF318B83);
      case 'purple':
        return Colors.purple;
      case 'orange':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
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
    final categoryColor = getCategoryColor(category.categoryColor);
    final categoryTint = Color.fromARGB(
      24,
      categoryColor.red,
      categoryColor.green,
      categoryColor.blue,
    );
    final categoryBorder = Color.fromARGB(
      65,
      categoryColor.red,
      categoryColor.green,
      categoryColor.blue,
    );

    return Container(
      width: 245,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: categoryBorder),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 12,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: categoryTint,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              getCategoryIcon(category.categoryName),
              color: categoryColor,
              size: 26,
            ),
          ),
          Text(
            category.categoryName,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
          ),
          Text(
            category.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF536967),
              fontSize: 14,
              height: 1.4,
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                NavigateTaAPage(
                  context,
                  MyCategoryProducts.route,
                  argumentsPassed: categoryArgs(
                    category: category.categoryName,
                    categoryColor: categoryColor,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: categoryColor,
                foregroundColor: categoryColor.computeLuminance() > 0.4
                    ? Colors.black87
                    : Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              child: const Text(
                "Esplora",
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class categoryArgs {
  final String category;
  final Color categoryColor;

  categoryArgs({required this.category, required this.categoryColor});
}
