import 'package:flutter/material.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../skeletons/shop_skeletons.dart';
import '../product_list/data/gift_pack_products.dart';
import '../product_screen/similar_product.dart';
import 'cover_identity_section.dart';
import 'quick_actions_section.dart';
import 'seller_profile_bottom_nav_bar.dart';
import 'seller_products_bottom_sheet.dart';
import 'seller_story_view_section.dart';
import 'sticky_header_section.dart';
import 'trending_products_section.dart';

class SellerProfileScreen extends StatefulWidget {
  const SellerProfileScreen({super.key});

  @override
  State<SellerProfileScreen> createState() => _SellerProfileScreenState();
}

class _SellerProfileScreenState extends State<SellerProfileScreen> {
  final ScrollController _controller = ScrollController();
  final ValueNotifier<bool> _showSticky = ValueNotifier<bool>(false);
  bool _isSheetOpening = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  void _onScroll() {
    final show = _controller.offset > 90;
    if (show != _showSticky.value) _showSticky.value = show;
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    _showSticky.dispose();
    super.dispose();
  }

  Future<void> _openViewProductsSheet() async {
    if (_isSheetOpening) return;
    _isSheetOpening = true;
    try {
      await showSellerProductsBottomSheet(
        context,
        title: 'View Products',
        products: SimilarProduct.defaultProducts,
      );
    } finally {
      if (mounted) {
        _isSheetOpening = false;
      }
    }
  }

  Future<void> _openViewOffersSheet() async {
    if (_isSheetOpening) return;
    _isSheetOpening = true;
    try {
      final offerProducts = giftPackProducts
          .where((product) => product.mrp != null && product.discount != null)
          .map(SimilarProductData.fromProductListItem)
          .toList(growable: false);

      await showSellerProductsBottomSheet(
        context,
        title: 'View Offers',
        products: offerProducts,
      );
    } finally {
      if (mounted) {
        _isSheetOpening = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final double scale = MediaQuery.sizeOf(context).width / 1080.0;
    return ScreenSkeletonGate(
      skeleton: SellerProfileSkeleton(scale: scale),
      child: Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: SellerProfileBottomNavBar(
        onViewProducts: _openViewProductsSheet,
        onViewOffers: _openViewOffersSheet,
      ),
      body: Stack(
        children: [
          CustomScrollView(
            controller: _controller,
            slivers: [
              const SliverToBoxAdapter(child: SizedBox(height: 46)),
              const SliverToBoxAdapter(child: CoverIdentitySection()),
              const SliverToBoxAdapter(child: QuickActionsSection()),
              const SliverToBoxAdapter(child: SellerStoryViewSection()),
              const SliverToBoxAdapter(child: TrendingProductsSection()),
              SliverToBoxAdapter(child: SizedBox(height: 40.0 * scale)),
            ],
          ),
          ValueListenableBuilder<bool>(
            valueListenable: _showSticky,
            builder: (context, show, child) {
              if (!show) return const SizedBox.shrink();
              return child!;
            },
            child: const StickyHeaderSection(),
          ),
        ],
      ),
      ),
    );
  }
}
