import 'package:flutter/material.dart';
import 'package:flutter_application_4_ex01/pages/shared/appBar.dart';
import 'package:flutter_application_4_ex01/pages/shared/listItem.dart';

class MyInfoDestinationPage extends StatelessWidget {
  const MyInfoDestinationPage({super.key});

  static const route = "/infoDestination";

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments! as DestinationArgs;

    const accentColor = Color(0xFF318B83);
    const softTealBg = Color(0xFFE4F5F3);
    const textMuted = Color(0xFF536967);

    return Scaffold(
      backgroundColor: const Color(0xFFF4FAF9),
      appBar: MyAppBar(
        title: args.cityName,
        showLeading: true,
        showActions: false,
        leadingRoute: "",
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: Card(
              color: Colors.white,
              elevation: 2,
              shadowColor: const Color(0x1F164B49),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 20,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 280,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: softTealBg,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Image.asset(args.photo, fit: BoxFit.cover),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          args.nationName,
                          style: const TextStyle(
                            color: accentColor,
                            fontWeight: FontWeight.w900,
                            fontSize: 25,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: softTealBg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            "€${args.price.toStringAsFixed(0)}",
                            style: const TextStyle(
                              color: accentColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Divider(color: Color(0xFFE0ECEA), height: 1),

                    Text(
                      args.longInfoCaption,
                      style: const TextStyle(
                        color: textMuted,
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4FAF9),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFD5ECE9)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 14,
                        children: [
                          Row(
                            spacing: 10,
                            children: [
                              const Icon(
                                Icons.schedule_rounded,
                                color: accentColor,
                                size: 22,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Durata consigliata",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: textMuted,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      args.suggestedTime,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.black87,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 10,
                            children: [
                              const Icon(
                                Icons.attractions_rounded,
                                color: accentColor,
                                size: 22,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Principali attrazioni",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: textMuted,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      args.suggestedAttractions.join(", "),
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.black87,
                                        height: 1.4,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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
