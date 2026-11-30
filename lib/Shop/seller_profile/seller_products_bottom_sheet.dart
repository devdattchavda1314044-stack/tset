import 'package:flutter/material.dart';

import '../cart_state/cart_controller.dart';
import '../cart_state/cart_scope.dart';
import '../product_screen/product_detail.dart';
import '../product_screen/similar_product.dart';
import 'seller_profile_common.dart';

Future<void> showSellerProductsBottomSheet(
  BuildContext context, {
  required String title,
  List<SimilarProductData>? products,
  String sellerName = 'Parax',
  String shopName = 'Parax Official Store',
}) {
  final CartController? cartController = CartScope.read(context);
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0x66000000),
    builder: (BuildContext ctx) {
      Widget sheet = SellerProductsBottomSheet(
        title: title,
        products: products,
        sellerName: sellerName,
        shopName: shopName,
      );
      if (cartController != null) {
        sheet = CartScope(controller: cartController, child: sheet);
      }
      return sheet;
    },
  );
}

class SellerProductsBottomSheet extends StatefulWidget {
  const SellerProductsBottomSheet({
    super.key,
    required this.title,
    this.products,
    this.sellerName = 'Parax',
    this.shopName = 'Parax Official Store',
  });

  final String title;
  final List<SimilarProductData>? products;
  final String sellerName;
  final String shopName;

  @override
  State<SellerProductsBottomSheet> createState() =>
      _SellerProductsBottomSheetState();
}

class _SellerProductsBottomSheetState extends State<SellerProductsBottomSheet> {
  final Set<int> _wishlist = <int>{};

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
    final double scale = MediaQuery.sizeOf(context).width / 1080.0;
    final displayProducts = _displayProducts;

    return DraggableScrollableSheet(
      initialChildSize: 0.50,
      minChildSize: 0.25,
      maxChildSize: 0.95,
      expand: false,
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  margin: const EdgeInsets.only(top: 10, bottom: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD0D5DD),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 12, 10),
                child: Row(
                  children: [
                    sellerText(
                      widget.title,
                      18,
                      weight: FontWeight.w700,
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close, size: 22, color: sellerMuted),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, thickness: 1, color: sellerLine),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: EdgeInsets.symmetric(vertical: 20 * scale),
                  child: SimilarProduct(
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
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
