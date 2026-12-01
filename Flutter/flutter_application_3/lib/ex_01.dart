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
          foregroundColor: Colors.white,
          leading: IconButton(
            onPressed: () => debugPrint("Icona indietro AppBar premuto"),
            icon: Icon(Icons.arrow_back_ios),
          ),
          title: Text("My First App simulation"),
          actions: [
            IconButton(
              onPressed: () => debugPrint("Icona Logout AppBar premuto"),
              icon: Icon(Icons.logout),
            ),
          ],
          flexibleSpace: Padding(padding: const EdgeInsets.all(8.0)),
          // centerTitle: false,
          // title: const Text(
          //   "UI Components",
          //   style: TextStyle(color: Colors.white),
          // ),
          backgroundColor: const Color.fromARGB(255, 42, 106, 255),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                spacing: 8,
                children: [
                  Column(
                    spacing: 8,
                    children: [
                      myListTile(
                        myIcon: Icon(Icons.account_circle),
                        myTitle: Text("Username", style: TextStyle()),
                      ),
                      myListTile(
                        myIcon: Icon(Icons.email),
                        myTitle: Text("email", style: TextStyle()),
                      ),
                      myListTile(
                        myIcon: Icon(Icons.cable),
                        myTitle: Text("Termini e condizioni"),
                        myIconButton: IconButton(
                          onPressed: () =>
                              debugPrint("Arrow di Termini e condizioni premuto"),
                          icon: Icon(Icons.arrow_forward_ios),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    spacing: 8,
                    children: List.generate(
                      100,
                      (index) => Column(
                        spacing: 8,
                        children: [
                          myListTile(
                            myIcon: Icon(Icons.cable),
                            myTitle: Text("Termini e condizioni"),
                            myIconButton: IconButton(
                              onPressed: () => debugPrint(
                                "Arrow $index di Termini e condizioni premuto",
                              ),
                              icon: Icon(Icons.arrow_forward_ios),
                            ),
                          ),
                          myListTile(
                            myIcon: Icon(Icons.cable),
                            myTitle: Text("Policy"),
                            myIconButton: IconButton(
                              onPressed: () =>
                                  debugPrint("Arrow $index di Policy premuto"),
                              icon: Icon(Icons.arrow_forward_ios),
                            ),
                          ),
                          myListTile(
                            myIcon: Icon(Icons.cable),
                            myTitle: Text("Tour"),
                            myIconButton: IconButton(
                              onPressed: () =>
                                  debugPrint("Arrow $index di Tour premuto"),
                              icon: Icon(Icons.arrow_forward_ios),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: Colors.white,
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              TextButton(
                onPressed: () => debugPrint("Annulla premuto"),
                style: TextButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 166, 224, 251),
                  // foregroundColor: Colors.white, // colore del testo
                  elevation: 4,
                  shadowColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Annulla"),
              ),
              TextButton(
                onPressed: () => debugPrint("Salva premuto"),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white, // colore del testo
                  elevation: 4,
                  shadowColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Salva"),
              ),
            ],
          ),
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
      onTap: () => debugPrint("Tile #$myTitle"),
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
