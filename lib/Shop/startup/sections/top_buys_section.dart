import 'package:flutter/material.dart';

import '../data/top_buys_data.dart';
import '../models/top_buys_product_model.dart';
import '../widgets/top_buys/top_buys_product_card.dart';
import '../widgets/top_buys/top_buys_see_all_button.dart';

/// Phase 2: Figma frame `3:13408` — Top buys (1080×1350).
///
/// Position within root frame: X = 0, Y = 1396 (immediately follows Phase 1).
class TopBuysSection extends StatelessWidget {
  const TopBuysSection({
    super.key,
    required this.scale,
    this.onSeeAllTap,
  });

  final double scale;
  final VoidCallback? onSeeAllTap;

  static const double figmaWidth = 1080.0;
  static const double figmaHeight = 1350.0;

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
          // Section title at x=34, y=44
          Positioned(
            left: 34 * s,
            top: 44 * s,
            child: Text(
              'Top buys',
              style: TextStyle(
                fontFamily: 'Nunito Sans',
                fontWeight: FontWeight.w900,
                fontSize: 44 * s,
                height: 58 / 44,
                color: const Color(0xFF343434),
              ),
            ),
          ),

          // Horizontal carousel of products at y=132, height=1030
          Positioned(
            left: 0,
            top: 132 * s,
            width: figmaWidth * s,
            height: 1030 * s,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 34 * s),
              itemCount: TopBuysData.products.length,
              separatorBuilder: (BuildContext context, int index) =>
                  SizedBox(width: 34 * s),
              itemBuilder: (BuildContext context, int index) {
                final TopBuysProductModel product = TopBuysData.products[index];
                return TopBuysProductCard(
                  product: product,
                  scale: s,
                );
              },
            ),
          ),

          // "See all products" button at x=33, y=1190, w=1014, h=118
          Positioned(
            left: 33 * s,
            top: 1190 * s,
            child: TopBuysSeeAllButton(
              scale: s,
              onTap: onSeeAllTap,
            ),
          ),
        ],
      ),
    );
  }
}
