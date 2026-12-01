import 'package:flutter/material.dart';
import '../app_router.dart';
import '../models/args.dart';
import '../models/product.dart';

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as OrderArgs;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ordine confermato'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // niente freccia indietro
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, size: 96, color: Colors.green),
              const SizedBox(height: 16),
              const Text(
                'Grazie per il tuo acquisto!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text('Prodotto: ${args.product.name}',
                  style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 4),
              Text('Totale pagato: ${formatPrice(args.total)}',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 24),
              ElevatedButton(
                // Svuota lo stack e torna alla Home
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRouter.home,
                  (route) => false,
                ),
                child: const Text('Torna alla Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
