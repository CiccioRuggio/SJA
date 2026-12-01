import 'package:flutter/material.dart';
import '../app_router.dart';
import '../data/store_data.dart';
import '../models/args.dart';
import '../models/category.dart';
import 'contacts_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TechStore'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.contact_phone),
            tooltip: 'Contatti',
            // Navigazione LOCALE: niente rotta con nome, push diretto.
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ContactsScreen()),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Benvenuto su TechStore!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Scegli una categoria per iniziare.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            for (final c in categories) _CategoryCard(category: c),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final Category category;

  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: category.color.shade50,
        border: Border.all(color: category.color, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(category.icon, size: 48, color: category.color),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.name,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(category.description),
                const SizedBox(height: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: category.color,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.pushNamed(
                    context,
                    AppRouter.products,
                    arguments: CategoryArgs(category),
                  ),
                  child: const Text('Vedi prodotti'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
