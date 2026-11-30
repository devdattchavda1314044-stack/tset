import 'package:flutter/material.dart';

import 'models/product_list_item.dart';
import 'product_list_screen.dart';

/// Navigation helper for opening the existing ProductListScreen.
///
/// Centralizes the navigation logic so all sections can reuse the same
/// push behavior without duplicating [MaterialPageRoute] boilerplate.
void openProductListScreen(
  BuildContext context, {
  String? categoryId,
  String? categoryName,
  List<ProductListItem>? products,
}) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (context) => ProductListScreen(
        categoryId: categoryId,
        categoryName: categoryName,
        products: products,
      ),
    ),
  );
}