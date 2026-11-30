import 'package:flutter/material.dart';

import '../product_screen/product_detail.dart';
import '../product_screen/similar_product.dart';

class SellerDropdownSection extends StatefulWidget {
  const SellerDropdownSection({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.products,
    this.sellerName = 'Parax',
    this.shopName = 'Parax Official Store',
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final List<SimilarProductData>? products;
  final String sellerName;
  final String shopName;

  @override
  State<SellerDropdownSection> createState() => _SellerDropdownSectionState();
}

class _SellerDropdownSectionState extends State<SellerDropdownSection> {
  bool _expanded = true;
  final Set<int> _wishlist = <int>{};

  double _scale(BuildContext context) =>
      MediaQuery.sizeOf(context).width / 1080.0;

  List<SimilarProductData> get _displayProducts {
    final raw = widget.products ?? SimilarProduct.defaultProducts;
    if (_wishlist.isEmpty) return raw;
    return List<SimilarProductData>.generate(raw.length, (int i) {
      final p = raw[i];
      if (_wishlist.contains(i)) {
        return SimilarProductData(
          imageAsset: p.imageAsset,
          imageAssets: p.imageAssets,
          packSize: p.packSize,
          price: p.price,
          originalPrice: p.originalPrice,
          offer: p.offer,
          name: p.name,
          attributes: p.attributes,
          rating: p.rating,
          reviewCount: p.reviewCount,
          popularity: p.popularity,
          deliveryTime: p.deliveryTime,
          stockLeft: p.stockLeft,
          isWishlisted: true,
        );
      }
      return p;
    });
  }

  void _openProduct(BuildContext context, SimilarProductData product) {
    openProductDetailScreen(
      context,
      productName: product.name.replaceAll('\n', ' '),
      sellerName: widget.sellerName,
      shopName: widget.shopName,
    );
  }

  void _onAdd(BuildContext context, SimilarProductData product) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${product.name.replaceAll('\n', ' ')} to cart'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _toggleWishlist(int index) {
    setState(() {
      if (_wishlist.contains(index)) {
        _wishlist.remove(index);
      } else {
        _wishlist.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scale = _scale(context);
    final displayProducts = _displayProducts;
    final resolvedIcon = widget.icon ??
        (widget.title.toLowerCase().contains('offer')
            ? Icons.local_offer_outlined
            : Icons.shopping_bag_outlined);
    final defaultCollapsedSubtitle = widget.title.toLowerCase().contains('offer')
        ? 'Special deals & discounts'
        : 'Explore all products';

    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: EdgeInsets.only(
                left: 31.53 * scale,
                top: 25.62 * scale,
                bottom: 31.53 * scale,
              ),
              child: Row(
                children: [
                  Container(
                    width: 100.51 * scale,
                    height: 102.48 * scale,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(23.65 * scale),
                      border: Border.all(
                        color: const Color(0xFFE5E8F0),
                        width: 1.97 * scale,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        resolvedIcon,
                        size: 48.0 * scale,
                        color: const Color(0xFF333333),
                      ),
                    ),
                  ),
                  SizedBox(width: 35.48 * scale),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            fontSize: 36.0 * scale,
                            height: 1.3,
                            color: const Color(0xFF333333),
                          ),
                        ),
                        Text(
                          _expanded
                              ? 'Tap to collapse'
                              : (widget.subtitle ?? defaultCollapsedSubtitle),
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            fontSize: 28.0 * scale,
                            height: 1.3,
                            color: const Color(0xFF566079),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 25.0 * scale),
                    child: AnimatedRotation(
                      turns: _expanded ? 0.25 : 0.0,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      child: CustomPaint(
                        size: Size(13.8 * scale, 27.59 * scale),
                        painter: _SellerChevronPainter(
                          strokeColor: const Color(0xFF566079),
                          strokeWidth: 3.94 * scale,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: _expanded
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 31.53 * scale),
                        child: Container(
                          width: double.infinity,
                          height: 1.97 * scale,
                          color: const Color(0xFFF0F1F5),
                        ),
                      ),
                      SizedBox(height: 25.0 * scale),
                      SimilarProduct(
                        scale: scale,
                        showHeading: false,
                        showContainer: false,
                        products: displayProducts,
                        onProductTap: (index) =>
                            _openProduct(context, displayProducts[index]),
                        onAddTap: (index) =>
                            _onAdd(context, displayProducts[index]),
                        onWishlistTap: (index) => _toggleWishlist(index),
                      ),
                      SizedBox(height: 35.47 * scale),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _SellerChevronPainter extends CustomPainter {
  _SellerChevronPainter({required this.strokeColor, required this.strokeWidth});

  final Color strokeColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(0, size.height);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SellerChevronPainter oldDelegate) => false;
}
