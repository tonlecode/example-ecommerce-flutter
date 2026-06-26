import 'package:flutter/material.dart';

import '../../data/models/product.dart';
import '../../features/cart/screens/cart_screen.dart';
import '../../features/catalog/screens/product_detail_screen.dart';
import 'app_routes.dart';

/// Resolves named routes for pushed screens.
///
/// The login/home swap is handled by `AuthGate` (the app's `home`); this
/// router only builds screens that are pushed onto the stack.
class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.productDetail:
        final product = settings.arguments as Product;
        return MaterialPageRoute(
          builder: (_) => ProductDetailScreen(product: product),
          settings: settings,
        );
      case AppRoutes.cart:
        return MaterialPageRoute(
          builder: (_) => const CartScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
