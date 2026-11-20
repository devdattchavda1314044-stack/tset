import 'package:flutter/material.dart';

import 'party_product_card.dart';
import 'party_product_data.dart';

class PartyProductCarousel extends StatelessWidget {
  final List<PartyProductData> products;
  final ScrollController? scrollController;

  const PartyProductCarousel({
    super.key,
    required this.products,
    this.scrollController,
  });

  static const double referenceWidth = 400;
  static const double referenceHeight = 355;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = constraints.maxWidth / referenceWidth;

        return Container(
          width: constraints.maxWidth,
          height: referenceHeight * scale,
          color: Colors.white,
          child: SingleChildScrollView(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.only(
              top: 13 * scale,
              left: 8 * scale,
              right: 8 * scale,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = 0; i < products.length; i++) ...[
                  if (i > 0) SizedBox(width: 12 * scale),
                  PartyProductCard(data: products[i], scale: scale),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
