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
          centerTitle: false,
          title: const Text(
            "UI Components",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.orange,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                spacing: 8,
                children: List.generate(100, (index) => myListTile(index)),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget myListTile(int index) {
    return ListTile(
      leading: Icon(Icons.home_outlined),
      title: Text("Title", style: TextStyle(color: Colors.blue)),
      subtitle: Text("Subtitle"),
      trailing: IconButton(
        onPressed: () => debugPrint("Arrow #$index"),
        icon: Icon(Icons.arrow_forward_ios_rounded, color: Colors.purpleAccent),
      ),
      tileColor: Colors.yellow,
      onTap: () => debugPrint("Tile #$index"),
      // hoverColor: Colors.lightBlue,
      textColor: Colors
          .white, // c'è gerarchia nell'assegnazione di valori come i colori
      iconColor: Colors.green,
    );
  }
}
