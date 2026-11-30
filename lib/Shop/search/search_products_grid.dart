import 'package:flutter/material.dart';

import '../recommendations/data/recommendation_product.dart';
import '../recommendations/widgets/recommendation_product_card.dart';

class SearchProductsGrid extends StatelessWidget {
  const SearchProductsGrid({
    super.key,
    required this.products,
    this.title,
  });

  final List<RecommendationProduct> products;
  final String? title;

  static const double referenceWidth = 1080;
  static const List<double> columnX = <double>[33, 382, 731];
  static const double rowGap = 29;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
                ? constraints.maxWidth
                : referenceWidth;
        final double scale = width / referenceWidth;
        final List<Widget> rows = <Widget>[];
        for (int i = 0; i < products.length; i += columnX.length) {
          final int end = i + columnX.length <= products.length
              ? i + columnX.length
              : products.length;
          final List<RecommendationProduct> row = products.sublist(i, end);
          double rowHeight = 0;
          for (final RecommendationProduct product in row) {
            if (product.cardHeight > rowHeight) rowHeight = product.cardHeight;
          }
          if (rows.isNotEmpty) rows.add(SizedBox(height: rowGap * scale));
          rows.add(
            SizedBox(
              height: rowHeight * scale,
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  for (int c = 0; c < row.length; c++)
                    Positioned(
                      left: columnX[c] * scale,
                      top: 0,
                      child: RecommendationProductCard(
                        product: row[c],
                        scale: scale,
                      ),
                    ),
                ],
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if (title != null)
              Padding(
                padding: EdgeInsets.fromLTRB(32 * scale, 19 * scale, 0, 29 * scale),
                child: Text(
                  title!,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 40 * scale,
                    fontWeight: FontWeight.w700,
                    height: 52 / 40,
                    letterSpacing: -0.4 * scale,
                    color: const Color(0xFF363636),
                  ),
                ),
              ),
            ...rows,
          ],
        );
      },
    );
  }
}
