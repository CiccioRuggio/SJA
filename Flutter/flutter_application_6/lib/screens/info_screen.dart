import 'package:flutter/material.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informazioni'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: const Padding(
          padding: EdgeInsets.all(24),
          child: SizedBox(
            width: 480,
            height: 640,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Travel Explorer',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text('Versione 1.0.0', style: TextStyle(fontSize: 16)),
                SizedBox(height: 8),
                Text(
                  'Sviluppatore: Francesco Ruggeri',
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 16),
                Text(
                  'Progetto didattico Flutter: un piccolo catalogo di destinazioni '
                  'turistiche per esercitarsi con routing, liste e passaggio di dati '
                  'tra schermate.',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
