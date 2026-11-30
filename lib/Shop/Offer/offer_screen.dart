import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import 'skeletons/offer_skeletons.dart';
import '../product_list/filter/product_filter_bottom_sheet.dart';
import '../product_screen/product_detail.dart';
import '../widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'models/offer_product.dart';
import 'widgets/categories_section.dart';
import 'widgets/filter_bar_section.dart';
import 'widgets/festive_hero_section.dart';
import 'widgets/product_grid_section.dart';
import 'widgets/status_navigation_section.dart';

/// Offer Screen — Phase 1: Status and navigation, Phase 2: Categories, Phase 3: Filter bar.
class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key, this.isInShell = false});

  /// Whether this screen is rendered inside AppShell's content Navigator.
  /// When true, the bottom navigation bar is omitted (rendered by shell).
  final bool isInShell;

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  int _currentTab = 3;
  final ProductFilterState _filterState = ProductFilterState();
  List<OfferProduct> _products = List<OfferProduct>.from(OfferProduct.catalog);

  void _openProduct(OfferProduct product) {
    openProductDetailScreen(context);
  }

  void _handleFilterTap(FilterType type) {
    if (type != FilterType.filters) return;
    showProductFilterBottomSheet(
      context,
      filterState: _filterState,
      onApply: _applyFilters,
    );
  }

  int _parsePrice(String value) {
    return int.tryParse(value.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
  }

  void _applyFilters() {
    List<OfferProduct> filtered = List<OfferProduct>.from(OfferProduct.catalog);

    for (final MapEntry<String, Set<String>> entry
        in _filterState.selectedCheckboxes.entries) {
      final Set<String> selected = entry.value;
      if (selected.isEmpty) continue;
      filtered = filtered.where((OfferProduct product) {
        if (entry.key == 'Price') {
          return selected.any((String option) {
            final int price = _parsePrice(product.salePrice);
            switch (option) {
              case 'Under ₹200':
                return price < 200;
              case '₹200 - ₹500':
                return price >= 200 && price <= 500;
              case '₹500 - ₹1000':
                return price >= 500 && price <= 1000;
              case 'Above ₹1000':
                return price > 1000;
              default:
                return false;
            }
          });
        }
        final String haystack =
            '${product.name} ${product.tags.join(' ')}'.toLowerCase();
        return selected.any(
          (String option) => haystack.contains(option.toLowerCase()),
        );
      }).toList();
    }

    switch (_filterState.selectedSortIndex) {
      case 1:
        filtered.sort(
          (a, b) =>
              _parsePrice(a.salePrice).compareTo(_parsePrice(b.salePrice)),
        );
        break;
      case 2:
        filtered.sort(
          (a, b) =>
              _parsePrice(b.salePrice).compareTo(_parsePrice(a.salePrice)),
        );
        break;
      case 4:
        filtered.sort((a, b) {
          final int aSaving =
              _parsePrice(a.originalPrice) - _parsePrice(a.salePrice);
          final int bSaving =
              _parsePrice(b.originalPrice) - _parsePrice(b.salePrice);
          return bSaving.compareTo(aSaving);
        });
        break;
      default:
        break;
    }

    setState(() {
      _products = filtered;
    });
  }

  void _onBottomTabChanged(int index) {
    if (index == 0) {
      // Returning to Home works correctly
      Navigator.of(context).pop();
    } else if (index == 3) {
      // Already on Offers, avoid duplicate navigation stacks
      return;
    } else {
      setState(() {
        _currentTab = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: ScreenSkeletonGate(
        skeleton: OfferScreenSkeleton(
          scale: MediaQuery.sizeOf(context).width / 1080.0,
        ),
        child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: widget.isInShell
            ? null
            : ShopBottomNavBar(
                currentIndex: _currentTab,
                onTabChanged: _onBottomTabChanged,
              ),
        body: Column(
          children: <Widget>[
            const StatusNavigationSection(),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const CategoriesSection(),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        FilterBarSection(onFilterTap: _handleFilterTap),
                        Expanded(
                          child: SingleChildScrollView(
                            physics: const ClampingScrollPhysics(),
                            child: Column(
                              children: <Widget>[
                                FestiveHeroSection(onShopNow: null),
                                ProductGridSection(
                                  products: _products,
                                  onProductTap: _openProduct,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
