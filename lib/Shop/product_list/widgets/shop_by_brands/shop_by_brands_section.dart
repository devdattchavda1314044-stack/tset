import 'package:flutter/material.dart';

import '../../data/product_brands.dart';
import '../../models/product_brand_item.dart';
import 'brand_tile.dart';

class ShopByBrandsSection extends StatelessWidget {
  final List<ProductBrandItem> brands;
  final double? scale;
  final void Function(ProductBrandItem brand)? onBrandTap;
  final ScrollController? scrollController;

  const ShopByBrandsSection({
    super.key,
    this.brands = productBrands,
    this.scale,
    this.onBrandTap,
    this.scrollController,
  });

  static const double _figmaWidth = 566.0;
  static const double _paddingTop = 27.0;
  static const double _headingHeight = 28.0;
  static const double _gapBelowHeading = 18.0;
  static const double _paddingBottom = 28.0;
  static const double _carouselPaddingLeft = 18.0;
  static const double _carouselPaddingRight = 18.0;
  static const double _tileGap = 19.0;
  static const double _headingFontSize = 23.0;

  static const Color _backgroundColor = Color(0xFFFAF8ED);
  static const Color _headingColor = Color(0xFF343434);

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double s = scale ?? (screenWidth / _figmaWidth);

    return Container(
      width: double.infinity,
      color: _backgroundColor,
      padding: EdgeInsets.only(
        top: _paddingTop * s,
        bottom: _paddingBottom * s,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(left: _carouselPaddingLeft * s),
            child: SizedBox(
              height: _headingHeight * s,
              child: Text(
                'Shop by brands',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: _headingFontSize * s,
                  fontWeight: FontWeight.w700,
                  color: _headingColor,
                  height: 1.0,
                ),
              ),
            ),
          ),
          SizedBox(height: _gapBelowHeading * s),
          ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
            child: SingleChildScrollView(
              controller: scrollController,
              scrollDirection: Axis.horizontal,
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.only(
                left: _carouselPaddingLeft * s,
                right: _carouselPaddingRight * s,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (int i = 0; i < brands.length; i++) ...[
                    if (i > 0) SizedBox(width: _tileGap * s),
                    BrandTile(
                      brand: brands[i],
                      scale: s,
                      onTap: () => onBrandTap?.call(brands[i]),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
