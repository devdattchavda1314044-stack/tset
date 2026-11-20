import 'package:flutter/material.dart';

import 'product_list_screen.dart';

/// Navigation helper for opening the existing ProductListScreen.
///
/// Centralizes the navigation logic so all sections can reuse the same
/// push behavior without duplicating [MaterialPageRoute] boilerplate.
void openProductListScreen(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (context) => const ProductListScreen(),
    ),
  );
}