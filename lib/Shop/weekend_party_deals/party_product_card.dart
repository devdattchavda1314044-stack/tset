import 'package:flutter/material.dart';

import '../product_screen/product_detail.dart';
import '../widgets/add_quantity_button/add_quantity_button.dart';
import '../widgets/product_card_image_slider/product_card_image_slider.dart';
import '../widgets/product_card_image_slider/product_image_gallery.dart';
import 'party_product_data.dart';

class PartyProductCard extends StatelessWidget {
  final PartyProductData data;
  final double scale;

  const PartyProductCard({super.key, required this.data, required this.scale});

  static const double cardWidth = 112;
  static const double cardHeight = 342;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        openProductDetailScreen(context);
      },
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: cardWidth * scale,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPurchaseControl(),
            _buildPriceSection(),
            if (data.savings != null) _buildSavings(),
            _buildProductName(),
            if (data.attributes.isNotEmpty) _buildAttributes(),
            if (data.ratingStars != null) _buildRating(),
            if (data.recentSales != null) _buildRecentSales(),
            if (data.deliveryEstimate != null || data.stock != null)
              _buildAvailability(),
            if (data.relatedLabel != null) _buildRelatedProducts(),
          ],
        ),
      ),
    );
  }

  Widget _buildPurchaseControl() {
    return Container(
      width: cardWidth * scale,
      height: 166 * scale,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FD),
        border: Border.all(color: const Color(0xFFE3E5ED), width: 0.7 * scale),
        borderRadius: BorderRadius.circular(8 * scale),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(8 * scale),
            ),
            child: SizedBox(
              width: 112 * scale,
              height: 129 * scale,
              child: ProductCardImageSlider(
                images: ProductImageGallery.forProduct(
                  primary: data.imageAsset,
                  existing: data.imageAssets,
                ),
                width: 112 * scale,
                height: 129 * scale,
                fit: BoxFit.cover,
                showDots: true,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 8 * scale),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      data.packSize,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 10 * scale,
                        color: const Color(0xFF36363D),
                      ),
                    ),
                  ),
                  AddQuantityButton(
                    productId: data.id,
                    thumbnailAsset: data.imageAsset,
                    productName: data.name,
                    productPrice: data.currentPrice,
                    productMrp: data.originalPrice,
                    productUnit: data.packSize,
                    width: 56 * scale,
                    height: 37 * scale,
                    borderColor: const Color(0xFF27870D),
                    textColor: const Color(0xFF27870D),
                    borderWidth: 1 * scale,
                    borderRadius: 8 * scale,
                    fontFamily: 'Inter',
                    fontSize: 12 * scale,
                    fontWeight: FontWeight.w700,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceSection() {
    return SizedBox(
      height: 28 * scale,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              color: data.hasYellowPriceBadge
                  ? const Color(0xFFFFDA67)
                  : Colors.transparent,
              child: Text(
                data.currentPrice,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 18 * scale,
                  color: const Color(0xFF36363D),
                ),
              ),
            ),
            if (data.originalPrice != null) ...[
              SizedBox(width: 3 * scale),
              Text(
                data.originalPrice!,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 9 * scale,
                  color: const Color(0xFF6C7385),
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSavings() {
    return SizedBox(
      height: 13 * scale,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Text(
          data.savings!,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            fontSize: 10 * scale,
            height: 13 / 10,
            color: const Color(0xFF3478FF),
          ),
        ),
      ),
    );
  }

  Widget _buildProductName() {
    return SizedBox(
      width: cardWidth * scale,
      child: Text(
        data.name,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w500,
          fontSize: 12 * scale,
          height: 15 / 12,
          color: const Color(0xFF36363D),
        ),
      ),
    );
  }

  Widget _buildAttributes() {
    return Padding(
      padding: EdgeInsets.only(top: 5 * scale, bottom: 4 * scale),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          children: data.attributes.map((attr) {
            return Container(
              padding: EdgeInsets.all(3 * scale),
              decoration: BoxDecoration(
                color: const Color(0xFFFBF6E6),
                border: Border.all(
                  color: const Color(0xFFE5DDB9),
                  width: 0.5 * scale,
                ),
                borderRadius: BorderRadius.circular(3 * scale),
              ),
              child: Text(
                attr,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 9 * scale,
                  color: const Color(0xFF685310),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildRating() {
    return SizedBox(
      height: 17 * scale,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              data.ratingStars!,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 14 * scale,
                color: const Color(0xFFF8C537),
              ),
            ),
            SizedBox(width: 2 * scale),
            Text(
              data.reviewCount!,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 8 * scale,
                color: const Color(0xFF6C7385),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentSales() {
    return SizedBox(
      height: 17 * scale,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 7 * scale,
              height: 7 * scale,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF116EDB),
              ),
            ),
            SizedBox(width: 3 * scale),
            Text(
              data.recentSales!,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 10 * scale,
                height: 17 / 10,
                color: const Color(0xFF6C7385),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailability() {
    return SizedBox(
      height: 17 * scale,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (data.deliveryEstimate != null) ...[
              Text(
                data.deliveryEstimate!,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 8 * scale,
                  color: const Color(0xFF6C7385),
                ),
              ),
            ],
            if (data.stock != null) ...[
              SizedBox(width: 5 * scale),
              Text(
                data.stock!,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 8 * scale,
                  color: const Color(0xFF6C7385),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRelatedProducts() {
    return Container(
      height: 19 * scale,
      padding: EdgeInsets.symmetric(horizontal: 3 * scale),
      decoration: BoxDecoration(
        color: const Color(0xFFEFFFF0),
        border: Border.all(color: const Color(0xFF91D69B), width: 0.5 * scale),
        borderRadius: BorderRadius.circular(3 * scale),
      ),
      alignment: Alignment.center,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          data.relatedLabel!,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 8 * scale,
            color: const Color(0xFF384C54),
          ),
        ),
      ),
    );
  }
}
