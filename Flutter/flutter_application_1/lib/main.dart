import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _counter = 0;

  void resetCounter() {
    setState(() {
      _counter = 0;
    });
    print(_counter);
  }

  void increment() {
    setState(() {
      _counter++;
    });
    print(_counter);
  }

  void decrement() {
    setState(() {
      _counter--;
    });
    print(_counter);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.orange,
          title: Text(
            "App Counter",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              backgroundColor: Colors.orange,
            ),
          ),
        ),
        // body: Center(
        //   child: TextButton(
        //     onPressed: () {},
        //     child: const Text('Ciao Lenzoooooooooo!'),
        //   ),
        // ),
        body: Center(child: Text("Counter at the moment: $_counter", style: TextStyle(fontSize: 50))),
        persistentFooterButtons: [
          TextButton(
            onPressed: () {
              resetCounter();
            },
            child: Text(
              "RESET",
              style: TextStyle(fontSize: 35, color: Colors.pink),
            ),
          ),
          TextButton(
            onPressed: () {
              decrement();
            },
            child: Text(
              "-",
              style: TextStyle(fontSize: 50, color: Colors.pink),
            ),
          ),
          TextButton(
            onPressed: () {
              increment();
            },
            child: Text(
              "+",
              style: TextStyle(fontSize: 50, color: Colors.pink),
            ),
          ),
        ],
      ),
    );
  }
}
