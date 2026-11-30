import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../data/date_bites_products.dart';
import '../../models/product_list_item.dart';
import '../product_card/product_list_card.dart';

class DateBitesSection extends StatelessWidget {
  final List<ProductListItem> products;
  final double scale;
  final void Function(int index)? onCardTap;
  final void Function(int index)? onWishlistTap;
  final void Function(int index)? onAddTap;
  final bool showPreviews;

  const DateBitesSection({
    super.key,
    this.products = dateBitesProducts,
    required this.scale,
    this.onCardTap,
    this.onWishlistTap,
    this.onAddTap,
    this.showPreviews = true,
  });

  static const double _sectionHeight = 628.0;
  static const double _topPadding = 18.0;
  static const double _leftPadding = 18.0;
  static const double _columnGap = 12.0;
  static const double _previewTopY = 524.0;
  static const double _previewWidth = 164.0;
  static const double _previewGap = 19.0;
  static const double _cardWidth = 171.0;

  @override
  Widget build(BuildContext context) {
    if (!showPreviews) {
      return Padding(
        padding: EdgeInsets.only(
          left: _leftPadding * scale,
          top: _topPadding * scale,
          right: 11.0 * scale,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < products.length && i < 3; i++) ...[
              if (i > 0) SizedBox(width: _columnGap * scale),
              ProductListCard(
                product: products[i],
                scale: scale,
                onTap: () => onCardTap?.call(i),
                onWishlistTap: () => onWishlistTap?.call(i),
                onAddTap: () => onAddTap?.call(i),
              ),
            ],
          ],
        ),
      );
    }

    final double visiblePreviewHeight = _sectionHeight - _previewTopY;

    return Container(
      width: double.infinity,
      height: _sectionHeight * scale,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          for (int i = 0; i < products.length && i < 3; i++)
            Positioned(
              left: (_leftPadding + i * (_cardWidth + _columnGap)) * scale,
              top: _topPadding * scale,
              child: ProductListCard(
                product: products[i],
                scale: scale,
                onTap: () => onCardTap?.call(i),
                onWishlistTap: () => onWishlistTap?.call(i),
                onAddTap: () => onAddTap?.call(i),
              ),
            ),
          for (int i = 0; i < 3; i++)
            Positioned(
              left: (_leftPadding + i * (_previewWidth + _previewGap)) * scale,
              top: _previewTopY * scale,
              child: _ProductPreview(
                index: i,
                scale: scale,
                visibleHeight: visiblePreviewHeight,
              ),
            ),
        ],
      ),
    );
  }
}

class _ProductPreview extends StatelessWidget {
  final int index;
  final double scale;
  final double visibleHeight;

  const _ProductPreview({
    required this.index,
    required this.scale,
    required this.visibleHeight,
  });

  static const double _width = 164.0;
  static const double _height = 190.0;
  static const double _cornerRadius = 12.0;
  static const double _photoHeight = 104.0;

  static const List<String> _previewImages = [
    'assets/shop/product_list/date_bites/preview_1.png',
    'assets/shop/product_list/date_bites/preview_2.png',
    'assets/shop/product_list/date_bites/preview_3.png',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _width * scale,
      height: visibleHeight * scale,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(_cornerRadius * scale),
          topRight: Radius.circular(_cornerRadius * scale),
        ),
        child: SizedBox(
          width: _width * scale,
          height: _height * scale,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                width: _width * scale,
                height: _photoHeight * scale,
                child: Image.asset(
                  _previewImages[index],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFFF0EFF4),
                      child: Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 24 * scale,
                          color: const Color(0xFFBFC1CA),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                right: 13 * scale,
                top: 15 * scale,
                child: SvgPicture.asset(
                  'assets/shop/product_list/card/heart.svg',
                  width: 18 * scale,
                  height: 19 * scale,
                ),
              ),
              if (index == 1)
                Positioned(
                  left: 109 * scale,
                  top: 33 * scale,
                  child: Container(
                    width: 42 * scale,
                    height: 42 * scale,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2685FF),
                      borderRadius: BorderRadius.circular(24 * scale),
                    ),
                    child: Center(
                      child: Text(
                        'Pack of\n3',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 10 * scale,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
