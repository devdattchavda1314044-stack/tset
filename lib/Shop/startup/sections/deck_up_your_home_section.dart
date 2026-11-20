import 'package:flutter/material.dart';

import '../data/deck_up_data.dart';
import '../models/deck_up_product_model.dart';
import '../widgets/deck_up_your_home/deck_up_product_card.dart';

/// Phase 3: Figma frame `3:13689` — Deck up your home for Diwali (1080×1194).
///
/// Position within root frame: X = 0, Y = 2746 (immediately follows Phase 2).
class DeckUpYourHomeSection extends StatelessWidget {
  const DeckUpYourHomeSection({
    super.key,
    required this.scale,
  });

  final double scale;

  static const double figmaWidth = 1080.0;
  static const double figmaHeight = 1194.0;

  @override
  Widget build(BuildContext context) {
    final double s = scale;

    return Container(
      width: figmaWidth * s,
      height: figmaHeight * s,
      color: Colors.white,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: <Widget>[
          // Section title at x=34, y=38
          Positioned(
            left: 34 * s,
            top: 38 * s,
            child: Text(
              'Deck up your home for Diwali',
              style: TextStyle(
                fontFamily: 'Nunito Sans',
                fontWeight: FontWeight.w900,
                fontSize: 44 * s,
                height: 58 / 44,
                color: const Color(0xFF343434),
              ),
            ),
          ),

          // Section description at x=34, y=93
          Positioned(
            left: 34 * s,
            top: 93 * s,
            child: Text(
              'Get diyas & candles for your home',
              style: TextStyle(
                fontFamily: 'Nunito Sans',
                fontWeight: FontWeight.w400,
                fontSize: 30 * s,
                height: 40 / 30,
                color: const Color(0xFF626C7E),
              ),
            ),
          ),

          // Horizontal carousel of Diwali products at y=166, height=1028
          Positioned(
            left: 0,
            top: 166 * s,
            width: figmaWidth * s,
            height: 1028 * s,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 34 * s),
              itemCount: DeckUpData.products.length,
              separatorBuilder: (BuildContext context, int index) =>
                  SizedBox(width: 34 * s),
              itemBuilder: (BuildContext context, int index) {
                final DeckUpProductModel product = DeckUpData.products[index];
                return DeckUpProductCard(
                  product: product,
                  scale: s,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
