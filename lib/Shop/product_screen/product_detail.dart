import 'package:flutter/material.dart';

import '../../product_details_visibility.dart';
import 'add_card.dart';
import 'image_slider.dart';
import 'product_details.dart';
import 'similar_product.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  static const double referenceWidth = 1080.0;
  static const Color backgroundColor = Color(0xFFF5F5FA);

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool>? chromeVisibility =
        ProductDetailsVisibility.maybeOf(context);
    chromeVisibility?.value = true;
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) chromeVisibility?.value = false;
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scale = constraints.maxWidth / referenceWidth;
          final bottomPadding = MediaQuery.paddingOf(context).bottom;

          return Scaffold(
            backgroundColor: backgroundColor,
            body: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ImageSlider(scale: scale),
                      SizedBox(height: 31.53 * scale),
                      ProductDetails(scale: scale),
                      SizedBox(height: 31.53 * scale),
                      SimilarProduct(scale: scale),
                      SizedBox(height: (187.59 + 40.0) * scale + bottomPadding),
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: AddCard(scale: scale),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
