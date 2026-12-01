import 'package:flutter/material.dart';
import '../app_router.dart';
import '../data/store_data.dart';
import '../models/args.dart';
import '../models/product.dart';

/// Schermata UNICA e riutilizzabile: mostra i prodotti della categoria ricevuta.
class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as CategoryArgs;
    final category = args.category;

    // Filtro i prodotti della categoria scelta
    final items = products.where((p) => p.category == category.name).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name), // titolo dinamico
        backgroundColor: category.color,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final p = items[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: category.color.shade50,
              border: Border.all(color: category.color, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        p.name,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(
                      formatPrice(p.price),
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                Text(p.brand, style: const TextStyle(color: Colors.black54)),
                const SizedBox(height: 4),
                Text(
                  p.available ? 'Disponibile' : 'Non disponibile',
                  style: TextStyle(
                    color: p.available ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      AppRouter.productDetail,
                      arguments: ProductArgs(p),
                    ),
                    child: const Text('Dettagli'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
