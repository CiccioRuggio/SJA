import 'package:flutter/material.dart';
import '../app_router.dart';
import '../data/store_data.dart';
import '../models/args.dart';
import '../models/product.dart';

class OrderSummaryScreen extends StatelessWidget {
  const OrderSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as ProductArgs;
    final p = args.product;

    // Calcolo dinamico del totale
    final total = p.price + shippingCost;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riepilogo ordine'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(p.name,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(p.brand, style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 16),
            _row('Prezzo prodotto', formatPrice(p.price)),
            _row('Spese di spedizione', formatPrice(shippingCost)),
            const Divider(height: 32),
            _row('Totale', formatPrice(total), bold: true),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(
                  context,
                  AppRouter.orderConfirmation,
                  arguments: OrderArgs(p, total),
                ),
                child: const Text('Conferma ordine'),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Annulla'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    final style = TextStyle(
      fontSize: 18,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }
}
