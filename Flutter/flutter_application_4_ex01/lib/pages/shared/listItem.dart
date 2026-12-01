import 'package:flutter/material.dart';
import 'package:flutter_application_4_ex01/pages/infoDestionation.dart';
import 'package:flutter_application_4_ex01/pages/model/listModel.dart';
import 'package:flutter_application_4_ex01/pages/shared/navigation.dart';

class DestinationArgs {
  String cityName;
  String nationName;
  double price;
  String caption;
  String longInfoCaption;
  String suggestedTime;
  List<String> suggestedAttractions;
  String photo;

  DestinationArgs({
    required this.cityName,
    required this.nationName,
    required this.caption,
    required this.price,
    required this.longInfoCaption,
    required this.suggestedAttractions,
    required this.suggestedTime,
    required this.photo,
  });
}

class MyListItem extends StatelessWidget {
  final Listmodel destination;

  const MyListItem({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    const accentColor = Color(0xFF318B83);

    return Card(
      color: Colors.white,
      elevation: 1,
      shadowColor: const Color(0x1F164B49),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFFE4F5F3),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.location_city_rounded,
                color: accentColor,
                size: 27,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destination.cityName,
                    style: TextStyle(
                      color: accentColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    destination.nationName,
                    style: TextStyle(color: Colors.black),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    destination.caption,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: const Color(0xFF536967)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              children: [
                IconButton(
                  onPressed: () {
                    NavigateToAPage(
                      context,
                      MyInfoDestinationPage.route,
                      argumentsPassed: DestinationArgs(
                        cityName: destination.cityName,
                        nationName: destination.nationName,
                        caption: destination.caption,
                        price: destination.tripPrice,
                        longInfoCaption: destination.longInfoCaption,
                        suggestedAttractions: destination.suggestedAttractions,
                        suggestedTime: destination.suggestedTime,
                        photo: destination.photo,
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: accentColor,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE4F5F3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "€${destination.tripPrice.toStringAsFixed(0)}",
                    style: const TextStyle(
                      color: accentColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
