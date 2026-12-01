import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/products_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/order_summary_screen.dart';
import 'screens/order_confirmation_screen.dart';

/// Routing centralizzato per il flusso di acquisto.
/// La schermata Contatti NON è qui: usa la navigazione locale.
class AppRouter {
  static const String home = '/';
  static const String products = '/products';
  static const String productDetail = '/product-detail';
  static const String orderSummary = '/order-summary';
  static const String orderConfirmation = '/order-confirmation';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case products:
        return _page(const ProductsScreen(), settings);
      case productDetail:
        return _page(const ProductDetailScreen(), settings);
      case orderSummary:
        return _page(const OrderSummaryScreen(), settings);
      case orderConfirmation:
        return _page(const OrderConfirmationScreen(), settings);
      case home:
      default:
        return _page(const HomeScreen(), settings);
    }
  }

  static MaterialPageRoute _page(Widget screen, RouteSettings settings) {
    return MaterialPageRoute(builder: (_) => screen, settings: settings);
  }
}
