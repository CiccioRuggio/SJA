import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeTextButtonWidget(),
    );
  }
}

class HomeTextButtonWidget extends StatelessWidget {
  const HomeTextButtonWidget({super.key});

  final bool guardButton = true;

  void buy() {
    print("Buy called");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text(
          "MyTitle",
          style: TextStyle(color: Colors.white, fontSize: 30),
        ),
        actions: [
          TextButton(
            onPressed: guardButton ? () => print("Ok Buy") : null,
            child: Text("Buy"),
          ),
          IconButton(
            iconSize: 10,
            color: Colors.white,
            highlightColor: Colors.red.shade100,
            hoverColor: Colors.cyan,
            onPressed: () => print("iconButton pressed"),
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        //child: Text("Io Sono il body"),
        //child: Text("Io Sono il body"),
        child: Icon(Icons.home, color: Colors.orange, size: 90),
      ),
      // floatingActionButton: TextButton(
      //   onPressed: guardButton ? () => print("Ok Buy") : null,
      //   child: Text("Buy"),
      // ),
      // floatingActionButton: MyElevatedButton(
      //   bgColor: Colors.red,
      //   textColor: Colors.white,
      // ),
      floatingActionButton: IconButton(
        iconSize: 30,
        color: Colors.orange,
        highlightColor: Colors.red,
        hoverColor: Colors.cyan,
        onPressed: () => print("iconButton pressed"),
        icon: Icon(Icons.room_preferences),
      ),
    );
  }
}

class MyElevatedButton extends StatelessWidget {
  const MyElevatedButton({
    super.key,
    required this.bgColor,
    required this.textColor,
  });
  final Color bgColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        //shadowColor: Colors.transparent,
        //overlayColor: Colors.transparent,
        elevation: 0,
      ),
      onPressed: () {},
      child: Text("Buy", style: TextStyle(color: textColor)),
    );
  }
}