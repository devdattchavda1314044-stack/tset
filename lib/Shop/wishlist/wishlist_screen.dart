import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../skeletons/shop_skeletons.dart';
import '../product_list/data/date_bites_products.dart';
import '../product_list/data/gift_pack_products.dart';
import '../product_list/filter/product_filter_bottom_sheet.dart';
import '../product_list/models/product_brand_item.dart';
import '../product_list/models/product_list_item.dart';
import '../product_list/widgets/date_bites/date_bites_section.dart';
import '../product_list/widgets/filter_carousel.dart';
import '../product_list/widgets/gift_pack_product_grid.dart';
import '../product_list/widgets/product_list_header.dart';
import '../product_list/widgets/shop_by_brands/shop_by_brands_section.dart';
import '../product_screen/product_detail.dart';
import 'wishlist_controller.dart';
import 'wishlist_filter.dart';
import 'wishlist_scope.dart';
import 'widgets/wishlist_empty_state.dart';

/// Wishlist screen. Visually identical to [ProductListScreen] — it reuses the
/// exact same header, filters, grids and product cards; only the title and the
/// product data source (shared wishlist ids) differ.
class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  static const double _figmaWidth = 566.0;

  WishlistController? _wishlistController;
  late List<ProductListItem> _products;
  late List<ProductListItem> _dateBitesProducts;
  final ProductFilterState _filterState = ProductFilterState();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final WishlistController controller = WishlistScope.of(context);
    if (identical(_wishlistController, controller)) return;

    _wishlistController?.removeListener(_onWishlistChanged);
    _wishlistController = controller;
    controller.addListener(_onWishlistChanged);

    _products = applyWishlistFilters(
      _filterState,
      _wishlistSubset(giftPackProducts, controller),
    );
    _dateBitesProducts = applyWishlistFilters(
      _filterState,
      _wishlistSubset(dateBitesProducts, controller),
    );
  }

  @override
  void dispose() {
    _wishlistController?.removeListener(_onWishlistChanged);
    super.dispose();
  }

  List<ProductListItem> _wishlistSubset(
    List<ProductListItem> source,
    WishlistController controller,
  ) {
    final Set<String> ids = controller.ids;
    return source
        .where((product) => ids.contains(product.id))
        .map((product) => product.copyWith(isWishlisted: true))
        .toList(growable: false);
  }

  void _onWishlistChanged() {
    final WishlistController? controller = _wishlistController;
    if (!mounted || controller == null) return;
    setState(() {
      _products = applyWishlistFilters(
        _filterState,
        _wishlistSubset(giftPackProducts, controller),
      );
      _dateBitesProducts = applyWishlistFilters(
        _filterState,
        _wishlistSubset(dateBitesProducts, controller),
      );
    });
  }

  void _handleCardTap(int index) {
    openProductDetailScreen(context, product: _products[index]);
  }

  void _handleDateBitesCardTap(int index) {
    openProductDetailScreen(context, product: _dateBitesProducts[index]);
  }

  void _handleWishlistTap(int index) {
    _wishlistController?.remove(_products[index].id);
  }

  void _handleDateBitesWishlistTap(int index) {
    _wishlistController?.remove(_dateBitesProducts[index].id);
  }

  void _handleAddTap(int index) {}

  void _handleDateBitesAddTap(int index) {}

  void _handleBrandTap(ProductBrandItem brand) {}

  void _handleFilterChipTap(int index, String label) {
    if (label == 'Filters') {
      showProductFilterBottomSheet(
        context,
        filterState: _filterState,
        onApply: _onWishlistChanged,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double scale = screenWidth / _figmaWidth;
    final bool isEmpty = _products.isEmpty && _dateBitesProducts.isEmpty;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: ScreenSkeletonGate(
        skeleton: ProductListSkeleton(scale: MediaQuery.sizeOf(context).width / 566.0),
        child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProductListHeader(title: 'Wishlist'),
            FilterCarousel(onChipTap: _handleFilterChipTap),
            Expanded(
              child: isEmpty
                  ? const WishlistEmptyState()
                  : SingleChildScrollView(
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
                              onCardTap: _handleDateBitesCardTap,
                              onWishlistTap: _handleDateBitesWishlistTap,
                              onAddTap: _handleDateBitesAddTap,
                            ),
                          ),
                        ],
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
