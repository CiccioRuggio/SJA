class Destination {
  final String city;
  final String country;
  final int price; // in euro
  final String shortDescription;
  final String longDescription;
  final String duration;
  final List<String> attractions;

  const Destination({
    required this.city,
    required this.country,
    required this.price,
    required this.shortDescription,
    required this.longDescription,
    required this.duration,
    required this.attractions,
  });
}

/// Classe usata per passare la destinazione scelta alla schermata di dettaglio.
class DestinationArgs {
  final Destination destination;

  const DestinationArgs(this.destination);
}
