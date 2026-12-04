import 'package:flutter/material.dart';

import '../app_router.dart';
import '../models/destination.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Recupero degli argomenti tramite i settings della route
    final args = ModalRoute.of(context)!.settings.arguments as DestinationArgs;
    final d = args.destination;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          d.city,
          style: const TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.4,
          ),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              d.country,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 12),
            Text(d.longDescription, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Prezzo: ${d.price} €',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Durata: ${d.duration}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Attrazioni principali',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            for (final a in d.attractions)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    const Icon(Icons.place, size: 18, color: Colors.teal),
                    const SizedBox(width: 8),
                    Text(a, style: const TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                // onPressed: () => Navigator.pop(context),
                onPressed: () => Navigator.popUntil(
                  context,
                  ModalRoute.withName(AppRouter.home),
                ),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all<Color>(Colors.teal),
                  foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
                ),
                child: const Text('Torna alla home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
