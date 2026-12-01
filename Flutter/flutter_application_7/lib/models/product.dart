class Product {
  final String name;
  final String brand;
  final double price;
  final bool available;
  final String category; // deve coincidere con Category.name
  final String description;
  final List<String> specs;

  const Product({
    required this.name,
    required this.brand,
    required this.price,
    required this.available,
    required this.category,
    required this.description,
    required this.specs,
  });
}

/// Formatta un importo in stile italiano: 5,99 €
String formatPrice(double value) {
  return '${value.toStringAsFixed(2).replaceAll('.', ',')} €';
}
