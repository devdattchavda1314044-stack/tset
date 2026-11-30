import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../models/product_list_item.dart';
import '../../../widgets/add_quantity_button/add_quantity_button.dart';
import '../../../widgets/product_card_image_slider/product_card_image_slider.dart';
import '../../../widgets/product_card_image_slider/product_image_gallery.dart';

class ProductCardMedia extends StatelessWidget {
  final ProductListItem product;
  final double scale;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onAddTap;

  const ProductCardMedia({
    super.key,
    required this.product,
    required this.scale,
    this.onWishlistTap,
    this.onAddTap,
  });

  static const double _mediaWidth = 164.0;
  static const double _mediaHeight = 242.0;
  static const double _photoHeight = 190.0;
  static const double _cornerRadius = 12.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 171.0 * scale,
      height: _mediaHeight * scale,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background container with photo & pack quantity
          Container(
            width: _mediaWidth * scale,
            height: _mediaHeight * scale,
            decoration: BoxDecoration(
              color: const Color(0xFFF8F7FB),
              borderRadius: BorderRadius.circular(_cornerRadius * scale),
              border: Border.all(color: const Color(0xFFE4E4EB), width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular((_cornerRadius - 1) * scale),
              child: Stack(
                children: [
                  // Product Photography with slider
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: _photoHeight * scale,
                    child: ProductCardImageSlider(
                      images: ProductImageGallery.forProduct(
                        primary: product.imageAsset,
                        existing: product.imageAssets,
                      ),
                      width: _mediaWidth * scale,
                      height: _photoHeight * scale,
                      fit: BoxFit.contain,
                      dotBottomOffset: 21 * scale,
                    ),
                  ),

                  // Pack quantity at bottom-left
                  Positioned(
                    left: 11 * scale,
                    bottom: 12 * scale,
                    child: Text(
                      product.packQuantity,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13.5 * scale,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF303036),
                        height: 1.35,
                      ),
                      maxLines: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Ad tag (if present)
          if (product.isAd)
            Positioned(
              left: 12 * scale,
              top: 140 * scale,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 5 * scale,
                  vertical: 1 * scale,
                ),
                decoration: BoxDecoration(
                  color: const Color(0x8C000000),
                  borderRadius: BorderRadius.circular(3 * scale),
                ),
                child: Text(
                  'Ad',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11 * scale,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
              ),
            ),

          // Multipack badge (if present)
          if (product.multipackText != null)
            Positioned(
              left: 0,
              top: 7 * scale,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 6 * scale,
                  vertical: 3 * scale,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C47FF),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(6 * scale),
                    bottomRight: Radius.circular(6 * scale),
                  ),
                ),
                child: Text(
                  product.multipackText!,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 10 * scale,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.1,
                  ),
                ),
              ),
            ),

          // Product badge (e.g. Trending, Top Rated)
          if (product.productBadgeText != null)
            Positioned(
              left: 0,
              top: 0,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8 * scale,
                  vertical: 5 * scale,
                ),
                decoration: BoxDecoration(
                  color: product.productBadgeBgColor ?? const Color(0xFFFFF3F1),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(_cornerRadius * scale),
                    bottomRight: Radius.circular(8 * scale),
                  ),
                ),
                child: Text(
                  product.productBadgeText!,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11 * scale,
                    fontWeight: FontWeight.w600,
                    color: product.productBadgeColor ?? const Color(0xFFE92744),
                  ),
                ),
              ),
            ),

          // Wishlist heart button (top-right)
          Positioned(
            right: 12 * scale,
            top: 15 * scale,
            child: GestureDetector(
              onTap: onWishlistTap,
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 24 * scale,
                height: 24 * scale,
                child: Center(
                  child: SvgPicture.asset(
                    product.isWishlisted
                        ? 'assets/shop/product_list/card/heart_filled.svg'
                        : 'assets/shop/product_list/card/heart.svg',
                    width: 18 * scale,
                    height: 19 * scale,
                  ),
                ),
              ),
            ),
          ),

          // Vegetarian indicator (bottom-right above ADD button)
          if (product.isVegetarian)
            Positioned(
              left: 130 * scale,
              top: 151 * scale,
              child: Container(
                width: 22 * scale,
                height: 22 * scale,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5 * scale),
                  border: Border.all(
                    color: const Color(0xFF289A45),
                    width: 1.4,
                  ),
                ),
                child: Center(
                  child: Container(
                    width: 12 * scale,
                    height: 12 * scale,
                    decoration: const BoxDecoration(
                      color: Color(0xFF219941),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),

          // ADD button (aligned bottom-right)
          Positioned(
            left: 93 * scale,
            top: 182 * scale,
            child: AddQuantityButton(
              productId: product.id,
              thumbnailAsset: product.imageAsset,
              productName: product.name,
              productPrice: product.salePrice,
              productMrp: product.mrp,
              productUnit: product.packQuantity,
              width: 77 * scale,
              height: 58 * scale,
              borderColor: const Color(0xFF28821E),
              textColor: const Color(0xFF28821E),
              backgroundColor: const Color(0xFFF1FFF0),
              borderWidth: 1,
              borderRadius: 13 * scale,
              fontFamily: 'Inter',
              fontSize: 15 * scale,
              fontWeight: FontWeight.w700,
              optionsText: product.optionsText,
              optionsFontSize: 11 * scale,
              optionsTopInset: (58.0 - 18.0) * scale,
              optionsHeight: 18 * scale,
              optionsHorizontalInset: 0,
              optionsTint: const Color(0xFFECFAEB),
              optionsTextColor: const Color(0xFF566176),
              optionsRadius: 12 * scale,
              onAddTap: onAddTap,
            ),
          ),
        ],
      ),
    );
  }
}
