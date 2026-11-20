import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../product_screen/product_detail.dart';
import 'data/date_bites_products.dart';
import 'data/gift_pack_products.dart';
import 'models/product_brand_item.dart';
import 'models/product_list_item.dart';
import 'widgets/date_bites/date_bites_section.dart';
import 'widgets/filter_carousel.dart';
import 'widgets/gift_pack_product_grid.dart';
import 'widgets/product_list_header.dart';
import 'widgets/shop_by_brands/shop_by_brands_section.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  static const double _figmaWidth = 566.0;
  late List<ProductListItem> _products;
  late List<ProductListItem> _dateBitesProducts;

  @override
  void initState() {
    super.initState();
    _products = List<ProductListItem>.from(giftPackProducts);
    _dateBitesProducts = List<ProductListItem>.from(dateBitesProducts);
  }

  void _handleCardTap(int index) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ProductDetailScreen(),
      ),
    );
  }

  void _handleWishlistTap(int index) {
    setState(() {
      _products[index] = _products[index].copyWith(
        isWishlisted: !_products[index].isWishlisted,
      );
    });
  }

  void _handleAddTap(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${_products[index].name.split('\n').first} to cart'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _handleBrandTap(ProductBrandItem brand) {}

  void _handleDateBitesCardTap(int index) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ProductDetailScreen(),
      ),
    );
  }

  void _handleDateBitesWishlistTap(int index) {
    setState(() {
      _dateBitesProducts[index] = _dateBitesProducts[index].copyWith(
        isWishlisted: !_dateBitesProducts[index].isWishlisted,
      );
    });
  }

  void _handleDateBitesAddTap(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${_dateBitesProducts[index].name.split('\n').first} to cart'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double scale = screenWidth / _figmaWidth;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProductListHeader(),
            const FilterCarousel(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GiftPackProductGrid(
                      products: _products,
                      scale: scale,
                      onCardTap: _handleCardTap,
                      onWishlistTap: _handleWishlistTap,
                      onAddTap: _handleAddTap,
                    ),
                    ShopByBrandsSection(
                      scale: scale,
                      onBrandTap: _handleBrandTap,
                    ),
                    DateBitesSection(
                      products: _dateBitesProducts,
                      scale: scale,
                      onCardTap: _handleDateBitesCardTap,
                      onWishlistTap: _handleDateBitesWishlistTap,
                      onAddTap: _handleDateBitesAddTap,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
