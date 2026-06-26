import 'package:flutter/material.dart';

import '../../data/models/product.dart';

/// Shows a brief floating confirmation that [product] was added to the cart.
/// Shared by the catalogue and product-detail screens.
void showAddedToCartSnackBar(BuildContext context, Product product) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text('${product.name} added to cart'),
        duration: const Duration(milliseconds: 900),
        behavior: SnackBarBehavior.floating,
      ),
    );
}
