import 'category.dart';
import 'product.dart';

/// Passata dalla Home alla schermata dei prodotti.
class CategoryArgs {
  final Category category;

  const CategoryArgs(this.category);
}

/// Passata dalla lista prodotti al dettaglio e dal dettaglio al riepilogo.
class ProductArgs {
  final Product product;

  const ProductArgs(this.product);
}

/// Passata dal riepilogo alla conferma.
class OrderArgs {
  final Product product;
  final double total;

  const OrderArgs(this.product, this.total);
}
