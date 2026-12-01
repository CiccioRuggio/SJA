import 'package:flutter/material.dart';
import 'package:flutter_application_5_ex02/pages/contact.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showLeading;
  final bool showActions;
  final String leadingRoute;
  final categoryColor;

  const MyAppBar({
    super.key,
    required this.title,
    required this.showLeading,
    required this.showActions,
    required this.leadingRoute,
    required this.categoryColor,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final Color colorUsed =
        categoryColor ?? const Color.fromARGB(218, 105, 169, 198);

    return AppBar(
      backgroundColor: colorUsed,
      shape: RoundedRectangleBorder(),
      elevation: 5,
      centerTitle: true,
      leading: showLeading
          ? IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back_ios_new_sharp),
            )
          : null,
      title: Text(title),
      titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      actions: [
        if (showActions)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyContactPage()),
                );
              },
              icon: const Icon(Icons.contact_page_rounded),
            ),
          ),
      ],
    );
  }
}
