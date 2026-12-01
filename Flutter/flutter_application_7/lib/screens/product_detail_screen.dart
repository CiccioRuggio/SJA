import 'package:flutter/material.dart';
import '../app_router.dart';
import '../models/args.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as ProductArgs;
    final p = args.product;

    // Colore gestito dinamicamente in base alla disponibilità
    final availabilityColor = p.available ? Colors.green : Colors.red;

    return Scaffold(
      appBar: AppBar(
        title: Text(p.name),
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
                    const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            Text(p.brand,
                style: const TextStyle(fontSize: 16, color: Colors.black54)),
            const SizedBox(height: 12),
            Text(
              formatPrice(p.price),
              style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo),
            ),
            const SizedBox(height: 8),
            Text(
              p.available ? 'Disponibile in magazzino' : 'Non disponibile',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: availabilityColor),
            ),
            const SizedBox(height: 16),
            Text(p.description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            const Text('Caratteristiche tecniche',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            for (final s in p.specs)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Text('• $s', style: const TextStyle(fontSize: 16)),
              ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                // Se non disponibile il pulsante è disabilitato (onPressed null)
                onPressed: p.available
                    ? () => Navigator.pushNamed(
                          context,
                          AppRouter.orderSummary,
                          arguments: ProductArgs(p),
                        )
                    : null,
                child: const Text('Acquista'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
