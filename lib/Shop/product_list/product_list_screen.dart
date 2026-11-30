import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../product_details_visibility.dart';
import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../skeletons/shop_skeletons.dart';
import '../startup/promotional_slider/promotional_slider_section.dart';
import '../cart_state/cart_controller.dart';
import '../cart_state/cart_scope.dart';
import '../product_screen/product_detail.dart';
import '../product_screen/widgets/product_floating_cart.dart';
import '../wishlist/wishlist_scope.dart';
import 'data/date_bites_products.dart';
import 'data/gift_pack_products.dart';
import 'data/recommended_gift_pack_products.dart';
import 'filter/product_filter_bottom_sheet.dart';
import 'models/product_brand_item.dart';
import 'models/product_list_item.dart';
import 'widgets/date_bites/date_bites_section.dart';
import 'widgets/filter_carousel.dart';
import 'widgets/gift_pack_product_grid.dart';
import 'widgets/product_list_header.dart';
import 'widgets/shop_by_brands/shop_by_brands_section.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({
    super.key,
    this.categoryId,
    this.categoryName,
    this.products,
  });

  final String? categoryId;
  final String? categoryName;
  final List<ProductListItem>? products;

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  static const double _figmaWidth = 566.0;
  late List<ProductListItem> _products;
  late List<ProductListItem> _dateBitesProducts;
  late List<ProductListItem> _recommendedProducts;
  final ProductFilterState _filterState = ProductFilterState();

  @override
  void initState() {
    super.initState();
    _products = widget.products != null && widget.products!.isNotEmpty
        ? List<ProductListItem>.from(widget.products!)
        : List<ProductListItem>.from(giftPackProducts);
    _dateBitesProducts = List<ProductListItem>.from(dateBitesProducts);
    _recommendedProducts =
        List<ProductListItem>.from(recommendedGiftPackProducts);
  }

  void _handleCardTap(int index) {
    openProductDetailScreen(context, product: _products[index]);
  }

  void _handleWishlistTap(int index) {
    final ProductListItem product = _products[index];
    final bool next = !product.isWishlisted;
    setState(() {
      _products[index] = product.copyWith(isWishlisted: next);
    });
    WishlistScope.maybeOf(context)?.toggle(product.id, wishlisted: next);
  }

  void _handleAddTap(int index) {}

  void _handleBrandTap(ProductBrandItem brand) {}

  void _handleFilterChipTap(int index, String label) {
    if (label == 'Filters') {
      showProductFilterBottomSheet(
        context,
        filterState: _filterState,
        onApply: _applyFilters,
      );
    }
  }

  int _parsePrice(String priceStr) {
    final cleaned = priceStr.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(cleaned) ?? 0;
  }

  void _applyFilters() {
    final List<ProductListItem> baseProducts =
        widget.products != null && widget.products!.isNotEmpty
            ? widget.products!
            : giftPackProducts;
    List<ProductListItem> filtered = List<ProductListItem>.from(baseProducts);
    List<ProductListItem> filteredDateBites = List<ProductListItem>.from(
      dateBitesProducts,
    );

    final selectedBrands = _filterState.selectedCheckboxes['Brand'];
    if (selectedBrands != null && selectedBrands.isNotEmpty) {
      filtered = filtered.where((p) {
        return selectedBrands.any(
          (b) => p.name.toLowerCase().contains(b.toLowerCase()),
        );
      }).toList();
      filteredDateBites = filteredDateBites.where((p) {
        return selectedBrands.any(
          (b) => p.name.toLowerCase().contains(b.toLowerCase()),
        );
      }).toList();
    }

    switch (_filterState.selectedSortIndex) {
      case 1:
        filtered.sort(
          (a, b) =>
              _parsePrice(a.salePrice).compareTo(_parsePrice(b.salePrice)),
        );
        filteredDateBites.sort(
          (a, b) =>
              _parsePrice(a.salePrice).compareTo(_parsePrice(b.salePrice)),
        );
        break;
      case 2:
        filtered.sort(
          (a, b) =>
              _parsePrice(b.salePrice).compareTo(_parsePrice(a.salePrice)),
        );
        filteredDateBites.sort(
          (a, b) =>
              _parsePrice(b.salePrice).compareTo(_parsePrice(a.salePrice)),
        );
        break;
      case 3:
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
        filteredDateBites.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 4:
        filtered.sort(
          (a, b) =>
              _parsePrice(b.discount ?? '0')
                  .compareTo(_parsePrice(a.discount ?? '0')),
        );
        filteredDateBites.sort(
          (a, b) =>
              _parsePrice(b.discount ?? '0')
                  .compareTo(_parsePrice(a.discount ?? '0')),
        );
        break;
      case 5:
        filtered.sort(
          (a, b) =>
              _parsePrice(a.unitPrice ?? '9999')
                  .compareTo(_parsePrice(b.unitPrice ?? '9999')),
        );
        filteredDateBites.sort(
          (a, b) =>
              _parsePrice(a.unitPrice ?? '9999')
                  .compareTo(_parsePrice(b.unitPrice ?? '9999')),
        );
        break;
      default:
        break;
    }

    setState(() {
      _products = filtered;
      _dateBitesProducts = filteredDateBites;
    });
  }

  void _handleDateBitesCardTap(int index) {
    openProductDetailScreen(context, product: _dateBitesProducts[index]);
  }

  void _handleDateBitesWishlistTap(int index) {
    final ProductListItem product = _dateBitesProducts[index];
    final bool next = !product.isWishlisted;
    setState(() {
      _dateBitesProducts[index] = product.copyWith(isWishlisted: next);
    });
    WishlistScope.maybeOf(context)?.toggle(product.id, wishlisted: next);
  }

  void _handleDateBitesAddTap(int index) {}

  void _handleRecommendedCardTap(int index) {
    openProductDetailScreen(context, product: _recommendedProducts[index]);
  }

  void _handleRecommendedWishlistTap(int index) {
    final ProductListItem product = _recommendedProducts[index];
    final bool next = !product.isWishlisted;
    setState(() {
      _recommendedProducts[index] = product.copyWith(isWishlisted: next);
    });
    WishlistScope.maybeOf(context)?.toggle(product.id, wishlisted: next);
  }

  void _handleRecommendedAddTap(int index) {}

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double scale = screenWidth / _figmaWidth;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: ScreenSkeletonGate(
        skeleton: ProductListSkeleton(
          scale: MediaQuery.sizeOf(context).width / 566.0,
          showSliderAndBottomGrid: true,
        ),
        child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductListHeader(
                  title: widget.categoryName != null &&
                          widget.categoryName!.isNotEmpty
                      ? widget.categoryName!
                      : 'Dry fruits gift packs',
                ),
                FilterCarousel(onChipTap: _handleFilterChipTap),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RepaintBoundary(
                          child: GiftPackProductGrid(
                            products: _products,
                            scale: scale,
                            onCardTap: _handleCardTap,
                            onWishlistTap: _handleWishlistTap,
                            onAddTap: _handleAddTap,
                          ),
                        ),
                        RepaintBoundary(
                          child: ShopByBrandsSection(
                            scale: scale,
                            onBrandTap: _handleBrandTap,
                          ),
                        ),
                        RepaintBoundary(
                          child: DateBitesSection(
                            products: _dateBitesProducts,
                            scale: scale,
                            showPreviews: false,
                            onCardTap: _handleDateBitesCardTap,
                            onWishlistTap: _handleDateBitesWishlistTap,
                            onAddTap: _handleDateBitesAddTap,
                          ),
                        ),
                        const SizedBox(height: 12.0),
                        const RepaintBoundary(
                          child: PromotionalSliderSection(),
                        ),
                        const SizedBox(height: 12.0),
                        RepaintBoundary(
                          child: GiftPackProductGrid(
                            products: _recommendedProducts,
                            scale: scale,
                            onCardTap: _handleRecommendedCardTap,
                            onWishlistTap: _handleRecommendedWishlistTap,
                            onAddTap: _handleRecommendedAddTap,
                          ),
                        ),
                        // ── Bottom clearance ────────────────────────
                        // Approximately 12 logical px of normal visual spacing after
                        // the final product grid, plus required obstruction clearance
                        // for the bottom navigation bar, safe-area inset, and floating
                        // View Cart button (when visible).
                        Builder(
                          builder: (BuildContext context) {
                            final CartController? cart = CartScope.read(context);
                            final double screenWidth =
                                MediaQuery.sizeOf(context).width;
                            final double bottomInset =
                                MediaQuery.paddingOf(context).bottom;
                            final double navHeight =
                                (168.0 * screenWidth / 1080.0) + bottomInset;
                            if (cart == null) {
                              return SizedBox(height: navHeight + 12.0);
                            }
                            return AnimatedBuilder(
                              animation: cart,
                              builder: (context, _) {
                                final bool hasCart = !cart.isCartEmpty;
                                final double clearance =
                                    navHeight + 12.0 + (hasCart ? 64.0 : 0.0);
                                return SizedBox(height: clearance);
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Floating View Cart fallback when not running inside AppShell's chrome overlay
            Builder(
              builder: (BuildContext context) {
                if (ProductDetailsVisibility.maybeOf(context) != null) {
                  return const SizedBox.shrink();
                }
                return ProductFloatingCart(
                  bottomOffset: MediaQuery.paddingOf(context).bottom + 8.0,
                );
              },
            ),
          ],
        ),
      ),
      ),
    );
  }
}
