import 'package:flutter/material.dart';

/// Raggiunta con navigazione locale (Navigator.push + MaterialPageRoute),
/// quindi NON è registrata in app_router.dart.
class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contatti'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.location_on, color: Colors.indigo),
            title: Text('Indirizzo'),
            subtitle: Text('Via Etnea 100, 95100 Catania (CT)'),
          ),
          ListTile(
            leading: Icon(Icons.phone, color: Colors.indigo),
            title: Text('Telefono'),
            subtitle: Text('+39 095 1234567'),
          ),
          ListTile(
            leading: Icon(Icons.email, color: Colors.indigo),
            title: Text('Email'),
            subtitle: Text('info@techstore.it'),
          ),
          ListTile(
            leading: Icon(Icons.access_time, color: Colors.indigo),
            title: Text('Orari di apertura'),
            subtitle: Text('Lun-Sab: 9:00-13:00 / 16:00-20:00\nDom: chiuso'),
          ),
        ],
      ),
    );
  }
}
