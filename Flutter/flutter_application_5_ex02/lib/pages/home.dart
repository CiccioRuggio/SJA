import 'package:flutter/material.dart';
import 'package:flutter_application_5_ex02/pages/model/categoryModel.dart';
import 'package:flutter_application_5_ex02/pages/shared/appBar.dart';
import 'package:flutter_application_5_ex02/pages/shared/categoryRowList.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  static const route = "/";
  static const String title = "TechStore";
  static const Color accentColor = Color(0xFF318B83);

  static final List<CategoryModel> categoryList = [
    CategoryModel(
      categoryColor: "blue",
      categoryName: "Smartphone",
      description: "I nostri ultimi smartphone",
    ),
    CategoryModel(
      categoryColor: "teal",
      categoryName: "Computer",
      description: "Notebook e desktop per lavoro e gaming",
    ),
    CategoryModel(
      categoryColor: "purple",
      categoryName: "Tablet",
      description: "Leggeri e potenti per studiare e creare",
    ),
    CategoryModel(
      categoryColor: "orange",
      categoryName: "Accessori",
      description: "Cuffie, caricatori e custodie originali",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
        title: title,
        showLeading: false,
        showActions: true,
        leadingRoute: "",
        categoryColor: null,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF5F3),
                border: Border.all(color: const Color(0xFFD5ECE9)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                spacing: 12,
                children: [
                  const Icon(
                    Icons.devices_rounded,
                    color: accentColor,
                    size: 30,
                  ),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4,
                      children: [
                        Text(
                          "Benvenuto nel TechStore",
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          "La tecnologia giusta per te.",
                          style: TextStyle(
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
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  "Categorie",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                Text(
                  "Scorri e scegli cosa vuoi esplorare",
                  style: TextStyle(color: Color(0xFF536967), fontSize: 14),
                ),
              ],
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 270),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return MyCategoryList(category: categoryList[index]);
                },
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemCount: categoryList.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
