import 'package:flutter/material.dart';
import 'package:flutter_application_4_ex01/pages/info_centr.dart';
import 'package:flutter_application_4_ex01/pages/shared/navigation.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showLeading;
  final bool showActions;
  final String leadingRoute;

  const MyAppBar({
    super.key,
    required this.title,
    required this.showLeading,
    required this.showActions,
    required this.leadingRoute,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color.fromARGB(182, 162, 246, 244),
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
                NavigateToAPage(
                  context,
                  leadingRoute.isEmpty ? MyInfoCentrPage.route : leadingRoute,
                );
              },
              icon: const Icon(Icons.info_outline_rounded),
            ),
          ),
      ],
    );
  }
}
