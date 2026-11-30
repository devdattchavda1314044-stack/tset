import 'package:flutter/material.dart';

import '../../product_details_visibility.dart';
import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../skeletons/shop_skeletons.dart';
import '../cart_state/cart_controller.dart';
import '../cart_state/cart_scope.dart';
import '../wishlist/wishlist_controller.dart';
import '../wishlist/wishlist_scope.dart';
import 'add_card.dart';
import 'image_slider.dart';
import 'product_details.dart';
import 'similar_product.dart';
import 'widgets/product_floating_cart.dart';
import 'widgets/product_sticky_header.dart';

/// Opens the single, reusable [ProductDetailScreen] from any product entry point.
///
/// Pushes on the root Navigator so it opens outside the main bottom navigation
/// bar layout, ensuring the original Product Detail bottom cart action bar and
/// floating cart are displayed, and Back returns to the exact previous screen.
Future<T?> openProductDetailScreen<T extends Object?>(
  BuildContext context, {
  Object? product,
  String? productName,
  String? description,
  Map<String, String>? specifications,
  bool? isTrending,
  String? sellerName,
  String? shopName,
  String? sellerPhone,
  String? sellerWhatsapp,
  String? sellerAddress,
}) {
  final CartController? cartController = CartScope.read(context);
  final WishlistController? wishlistController = WishlistScope.read(context);
  final ValueNotifier<bool>? chromeVisibility =
      ProductDetailsVisibility.maybeOf(context);
  chromeVisibility?.value = true;

  return Navigator.of(context, rootNavigator: true).push<T>(
    MaterialPageRoute<T>(
      builder: (BuildContext _) {
        Widget screen = ProductDetailScreen(
          product: product,
          productName: productName,
          description: description,
          specifications: specifications,
          isTrending: isTrending,
          sellerName: sellerName,
          shopName: shopName,
          sellerPhone: sellerPhone,
          sellerWhatsapp: sellerWhatsapp,
          sellerAddress: sellerAddress,
        );
        if (wishlistController != null) {
          screen = WishlistScope(controller: wishlistController, child: screen);
        }
        if (cartController != null) {
          screen = CartScope(controller: cartController, child: screen);
        }
        return screen;
      },
    ),
  ).whenComplete(() {
    chromeVisibility?.value = false;
  });
}

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({
    super.key,
    this.product,
    this.productName,
    this.description,
    this.specifications,
    this.isTrending,
    this.sellerName,
    this.shopName,
    this.sellerPhone,
    this.sellerWhatsapp,
    this.sellerAddress,
  });

  final Object? product;
  final String? productName;
  final String? description;
  final Map<String, String>? specifications;
  final bool? isTrending;
  final String? sellerName;
  final String? shopName;
  final String? sellerPhone;
  final String? sellerWhatsapp;
  final String? sellerAddress;

  static const double referenceWidth = 1080.0;
  static const Color backgroundColor = Color(0xFFF5F5FA);
  static const double _floatingCartGap = 12.0;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<bool> _showStickyHeader = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final double offset = _scrollController.hasClients
        ? _scrollController.offset
        : 0.0;
    // Show sticky header after scrolling past image slider (around 320 logical pixels)
    final bool shouldShow = offset > 320.0;
    if (shouldShow != _showStickyHeader.value) {
      _showStickyHeader.value = shouldShow;
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _showStickyHeader.dispose();
    super.dispose();
  }

  String get _resolvedProductName {
    if (widget.productName != null && widget.productName!.isNotEmpty) {
      return widget.productName!;
    }
    if (widget.product != null) {
      try {
        final dynamic dynP = widget.product;
        if (dynP.name is String && (dynP.name as String).isNotEmpty) {
          return dynP.name as String;
        }
      } catch (_) {}
    }
    return 'Yellow Halloween Jack-o\'-Lantern LED Trick Toy - Parax';
  }

  String? get _resolvedProductId {
    if (widget.product != null) {
      try {
        final dynamic dynP = widget.product;
        if (dynP.id is String && (dynP.id as String).isNotEmpty) {
          return dynP.id as String;
        }
      } catch (_) {}
    }
    return null;
  }

  String? get _resolvedPrice {
    if (widget.product != null) {
      try {
        final dynamic dynP = widget.product;
        if (dynP.salePrice is String && (dynP.salePrice as String).isNotEmpty) {
          return dynP.salePrice as String;
        }
        if (dynP.price is String && (dynP.price as String).isNotEmpty) {
          return dynP.price as String;
        }
      } catch (_) {}
    }
    return null;
  }

  String? get _resolvedMrp {
    if (widget.product != null) {
      try {
        final dynamic dynP = widget.product;
        if (dynP.mrp is String && (dynP.mrp as String).isNotEmpty) {
          return dynP.mrp as String;
        }
      } catch (_) {}
    }
    return null;
  }

  String? get _resolvedThumbnail {
    if (widget.product != null) {
      try {
        final dynamic dynP = widget.product;
        if (dynP.imageAsset is String && (dynP.imageAsset as String).isNotEmpty) {
          return dynP.imageAsset as String;
        }
        if (dynP.image is String && (dynP.image as String).isNotEmpty) {
          return dynP.image as String;
        }
      } catch (_) {}
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return ScreenSkeletonGate(
      skeleton: ProductDetailSkeleton(
        scale: MediaQuery.sizeOf(context).width /
            ProductDetailScreen.referenceWidth,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scale =
              constraints.maxWidth / ProductDetailScreen.referenceWidth;
          final bottomPadding = MediaQuery.paddingOf(context).bottom;
          final double floatingCartBottom =
              (AddCard.barHeight * scale) +
              bottomPadding +
              ProductDetailScreen._floatingCartGap;

          return Scaffold(
            backgroundColor: ProductDetailScreen.backgroundColor,
            body: Stack(
              children: [
                SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ImageSlider(scale: scale, product: widget.product),
                      SizedBox(height: 31.53 * scale),
                      ProductDetails(
                        scale: scale,
                        product: widget.product,
                        productName: widget.productName,
                        description: widget.description,
                        specifications: widget.specifications,
                        isTrending: widget.isTrending,
                        sellerName: widget.sellerName,
                        shopName: widget.shopName,
                        sellerPhone: widget.sellerPhone,
                        sellerWhatsapp: widget.sellerWhatsapp,
                        sellerAddress: widget.sellerAddress,
                      ),
                      SizedBox(height: 31.53 * scale),
                      SimilarProduct(scale: scale),
                      SizedBox(height: (187.59 + 40.0) * scale + bottomPadding),
                    ],
                  ),
                ),

                // Animated Sticky Product Header (scrolled state)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _showStickyHeader,
                    builder: (context, visible, child) {
                      return ProductStickyHeader(
                        visible: visible,
                        productName: _resolvedProductName,
                        scale: scale,
                        onBack: () {
                          if (Navigator.canPop(context)) {
                            Navigator.pop(context);
                          }
                        },
                      );
                    },
                  ),
                ),

                // Bottom Add to Cart action bar
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: AddCard(
                    scale: scale,
                    productId: _resolvedProductId,
                    productName: _resolvedProductName,
                    price: _resolvedPrice,
                    mrp: _resolvedMrp,
                    thumbnailAsset: _resolvedThumbnail,
                  ),
                ),

                // Floating cart sits above the action bar while the shared
                // cart has at least one item.
                ProductFloatingCart(bottomOffset: floatingCartBottom),
              ],
            ),
          );
        },
      ),
    );
  }
}
