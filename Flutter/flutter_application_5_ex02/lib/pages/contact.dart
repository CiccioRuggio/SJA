import 'package:flutter/material.dart';
import 'package:flutter_application_5_ex02/pages/shared/appBar.dart';

class ShopInfo {
  final String address;
  final String number;
  final String email;
  final String openingTime;

  const ShopInfo({
    required this.address,
    required this.number,
    required this.email,
    required this.openingTime,
  });
}

class MyContactPage extends StatelessWidget {
  const MyContactPage({super.key});

  static const String title = "Contatti";
  static const Color accentColor = Color(0xFF318B83);

  static const ShopInfo infoList = ShopInfo(
    address: "Via dei matti 1",
    number: "123456789",
    email: "ciaociaomail222@cheLeggi?.com",
    openingTime: "22:00",
  );

  Widget _infoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF4FAF9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD5ECE9)),
      ),
      child: Row(
        spacing: 12,
        children: [
          Icon(icon, color: accentColor, size: 23),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF536967),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
        title: title,
        showLeading: true,
        showActions: false,
        leadingRoute: "",
        categoryColor: accentColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: Card(
              elevation: 3,
              shadowColor: const Color(0x33164844),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16,
                  children: [
                    Row(
                      spacing: 12,
                      children: [
                        const Icon(
                          Icons.support_agent_rounded,
                          color: accentColor,
                          size: 30,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 4,
                            children: [
                              const Text(
                                "Siamo qui per aiutarti",
                                style: TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                "Contattaci per informazioni su prodotti e ordini.",
                                style: TextStyle(
                                  color: Colors.blueGrey.shade700,
                                  fontSize: 14,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(color: Color(0xFFE0ECEA), height: 1),
                    _infoRow(
                      icon: Icons.location_on_outlined,
                      label: "Indirizzo",
                      value: infoList.address,
                    ),
                    _infoRow(
                      icon: Icons.phone_outlined,
                      label: "Telefono",
                      value: infoList.number,
                    ),
                    _infoRow(
                      icon: Icons.email_outlined,
                      label: "Email",
                      value: infoList.email,
                    ),
                    _infoRow(
                      icon: Icons.schedule_rounded,
                      label: "Orario di apertura",
                      value: infoList.openingTime,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
