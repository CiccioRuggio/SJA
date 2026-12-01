import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("build called");
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(
        appBarTitle: "CustomWidget",
        bodyMessage: "Hello World",
        showAppBarTitle: true,
        body: Text(
          "Io sono il Body passasto come Widget Text sul custom Widget",
          style: TextStyle(fontSize: 30, color: Colors.pink),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final String appBarTitle;
  final String bodyMessage;
  final bool showAppBarTitle;
  final Text body;

  const HomePage({
    super.key,
    required this.appBarTitle,
    required this.bodyMessage,
    required this.showAppBarTitle,
    required this.body,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late String barTitle;
  bool showBarTitle = false;
  late Text myBody;

  @override
  void initState() {
    barTitle = widget.appBarTitle;
    if (widget.showAppBarTitle) {
      showBarTitle = true;
    }
    myBody = widget.body;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            showBarTitle
                ? Text(
                  barTitle,
                  style: TextStyle(fontSize: 30, color: Colors.white),
                )
                : Text(
                  "Hello boys",
                  style: TextStyle(fontSize: 30, color: Colors.white),
                ),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        //child: Text(widget.bodyMessage, style: TextStyle(fontSize: 30)),
        child: myBody,
      ),
    );
  }
}