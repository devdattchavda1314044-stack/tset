import 'package:flutter/material.dart';

import '../../models/product_brand_item.dart';

class BrandTile extends StatelessWidget {
  final ProductBrandItem brand;
  final double scale;
  final VoidCallback? onTap;

  const BrandTile({
    super.key,
    required this.brand,
    required this.scale,
    this.onTap,
  });

  static const double _tileWidth = 113.0;
  static const double _tileHeight = 151.0;
  static const double _imageWidth = 113.0;
  static const double _imageHeight = 112.0;
  static const double _spacingBelowImage = 14.0;
  static const double _fontSize = 13.5;
  static const Color _textColor = Color(0xFF35425B);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: _tileWidth * scale,
        height: _tileHeight * scale,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              brand.imageAsset,
              width: _imageWidth * scale,
              height: _imageHeight * scale,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
            ),
            SizedBox(height: _spacingBelowImage * scale),
            Text(
              brand.name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: _fontSize * scale,
                fontWeight: FontWeight.w500,
                color: _textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
