import 'package:flutter/material.dart';

import '../models/offer_product.dart';

class OfferProductCard extends StatelessWidget {
  const OfferProductCard({
    super.key,
    required this.product,
    this.onProductTap,
    this.onAddTap,
    this.onWishlistTap,
    this.scaleOverride,
  });

  final OfferProduct product;
  final VoidCallback? onProductTap;
  final VoidCallback? onAddTap;
  final VoidCallback? onWishlistTap;
  final double? scaleOverride;

  static const double referenceWidth = 1080.0;

  @override
  Widget build(BuildContext context) {
    final double scale =
        scaleOverride ?? MediaQuery.sizeOf(context).width / referenceWidth;
    final double cardWidth = 384.3416 * scale;
    final double photoWidth = 372.81 * scale;
    final double photoHeight = 426.62 * scale;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: SizedBox(
        width: cardWidth,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onProductTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                width: photoWidth,
                height: photoHeight + 90.32 * scale,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: <Widget>[
                    Positioned(
                      left: 0,
                      top: 0,
                      width: photoWidth,
                      height: photoHeight,
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(24.9822 * scale),
                          topRight: Radius.circular(24.9822 * scale),
                        ),
                        child: Image.asset(
                          product.imageAsset,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      width: photoWidth,
                      height: photoHeight,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFE5E7EF),
                            width: 1.9217 * scale,
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(24.9822 * scale),
                            topRight: Radius.circular(24.9822 * scale),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 19.22 * scale,
                      top: 23.06 * scale,
                      width: 46.12 * scale,
                      height: 44.2 * scale,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: onWishlistTap,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0x99FFFFFF),
                            borderRadius: BorderRadius.circular(5.77 * scale),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.favorite_border,
                            color: Colors.white,
                            size: 28 * scale,
                            shadows: const <Shadow>[
                              Shadow(
                                color: Color(0xFFB5BABD),
                                blurRadius: 1,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 19.22 * scale,
                      bottom: 11.53 * scale,
                      child: Row(
                        children: List<Widget>.generate(product.photoCount, (
                          int index,
                        ) {
                          final bool active = index == 0;
                          return Container(
                            margin: EdgeInsets.only(right: 13.45 * scale),
                            width: (active ? 21.14 : 13.45) * scale,
                            height: (active ? 21.14 : 13.45) * scale,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: active
                                  ? const Color(0xFF34434A)
                                  : const Color(0xFFBBC0C6),
                              border: active
                                  ? Border.all(
                                      color: const Color(0xFFC4C4C4),
                                      width: 2.5 * scale,
                                    )
                                  : null,
                            ),
                          );
                        }),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: photoHeight,
                      width: photoWidth,
                      height: 90.32 * scale,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7F8FC),
                          border: Border.all(
                            color: const Color(0xFFE1E4EE),
                            width: 1.9217 * scale,
                          ),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(21.1388 * scale),
                            bottomRight: Radius.circular(21.1388 * scale),
                          ),
                        ),
                        padding: EdgeInsets.only(left: 23.06 * scale),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          product.packSize,
                          style: TextStyle(
                            color: const Color(0xFF303035),
                            fontFamily: 'Nunito Sans',
                            fontSize: 26.9 * scale,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 226.76 * scale,
                      top: photoHeight - 13.45 * scale,
                      width: 153.74 * scale,
                      height: 111.46 * scale,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: onAddTap,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: const Color(0xFF298512),
                              width: 1.9217 * scale,
                            ),
                            borderRadius: BorderRadius.circular(
                              24.9822 * scale,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'ADD',
                            style: TextStyle(
                              color: const Color(0xFF298512),
                              fontFamily: 'Nunito Sans',
                              fontSize: 30.75 * scale,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.35 * scale),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    product.salePrice,
                    style: TextStyle(
                      color: const Color(0xFF343434),
                      fontFamily: 'Nunito Sans',
                      fontSize: 49.96 * scale,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                  SizedBox(width: 10 * scale),
                  Text(
                    product.originalPrice,
                    style: TextStyle(
                      color: const Color(0xFF667085),
                      fontFamily: 'Nunito Sans',
                      fontSize: 26.9 * scale,
                      decoration: TextDecoration.lineThrough,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4 * scale),
              Text(
                product.savings,
                style: TextStyle(
                  color: const Color(0xFF176AFF),
                  fontFamily: 'Nunito Sans',
                  fontSize: 26.9 * scale,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 8 * scale),
              Text(
                product.name,
                style: TextStyle(
                  color: const Color(0xFF303039),
                  fontFamily: 'Nunito Sans',
                  fontSize: 32.67 * scale,
                  fontWeight: FontWeight.w700,
                  height: 42.28 / 32.67,
                ),
              ),
              SizedBox(height: 12 * scale),
              Wrap(
                spacing: 9.61 * scale,
                runSpacing: 10 * scale,
                children: product.tags.map((String tag) {
                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 9.61 * scale,
                      vertical: 1.92 * scale,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFBF6E5),
                      border: Border.all(
                        color: const Color(0xFFE9E4D7),
                        width: 1.9217 * scale,
                      ),
                      borderRadius: BorderRadius.circular(7.69 * scale),
                    ),
                    child: Text(
                      tag,
                      style: TextStyle(
                        color: const Color(0xFF665013),
                        fontFamily: 'Nunito Sans',
                        fontSize: 30.75 * scale,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 14 * scale),
              Row(
                children: <Widget>[
                  Icon(
                    Icons.access_time,
                    size: 23.06 * scale,
                    color: const Color(0xFF758092),
                  ),
                  SizedBox(width: 3.84 * scale),
                  Text(
                    product.deliveryEstimate,
                    style: TextStyle(
                      color: const Color(0xFF637087),
                      fontFamily: 'Nunito Sans',
                      fontSize: 23.06 * scale,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (product.stockRemaining != null) ...<Widget>[
                    SizedBox(width: 20 * scale),
                    Icon(
                      Icons.battery_1_bar,
                      size: 24.98 * scale,
                      color: const Color(0xFF758092),
                    ),
                    SizedBox(width: 3.84 * scale),
                    Text(
                      product.stockRemaining!,
                      style: TextStyle(
                        color: const Color(0xFF637087),
                        fontFamily: 'Nunito Sans',
                        fontSize: 23.06 * scale,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
