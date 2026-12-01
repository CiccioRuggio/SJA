import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => debugPrint("Premuto Home button"),
            icon: Icon(Icons.home),
          ),
          title: Text("ListViewBuilder", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.orange,
        ),
        body: ListView.separated(
          padding: const EdgeInsets.all(8.0),
          itemCount: 100,
          itemBuilder: (BuildContext context, int index) {
            return myListTile(
              myIcon: Icon(Icons.stadium),
              myTitle: Text("ListTile $index"),
              myIconButton: IconButton(
                onPressed: () =>
                    debugPrint("Arrow di ListTile $index premuto"),
                icon: Icon(Icons.arrow_forward_ios),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return Divider(color: Colors.red, indent: 16, endIndent: 16,);
          },
        ),
      ),
    );
  }

  Widget myListTile({
    Icon? myIcon,
    Text? myTitle,
    Text? mySubtitle,
    IconButton? myIconButton,
  }) {
    return ListTile(
      leading: myIcon,
      title: myTitle,
      subtitle: mySubtitle,
      trailing: myIconButton,
      tileColor: const Color.fromARGB(255, 166, 224, 251),
      onTap: () => debugPrint("#$myTitle premuto"),
      // hoverColor: Colors.lightBlue,
      textColor: Colors
          .black, // c'è gerarchia nell'assegnazione di valori come i colori
      iconColor: Colors.blueGrey[600],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        // side: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }
}
