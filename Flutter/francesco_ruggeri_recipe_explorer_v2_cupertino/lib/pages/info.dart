import 'package:flutter/cupertino.dart';
import '../app_colors.dart';

class InfoWidget extends StatelessWidget {
  const InfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Informazioni')),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Recipe Explorer',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Versione 1.0.1',
                style: TextStyle(
                  fontSize: 16,
                  color: CupertinoDynamicColor.resolve(
                    testoSecondario,
                    context,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Sviluppatore: Francesco Ruggeri',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'Progetto d\'esame Flutter: un elenco di ricette scaricate da '
                'dummyjson.com, con lista e dettaglio di ogni ricetta.',
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
