import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../Shop/product_screen/product_detail.dart';
import '../Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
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

  void _openProduct(OfferProduct product) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ProductDetailScreen()),
    );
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
                        const FilterBarSection(),
                        Expanded(
                          child: SingleChildScrollView(
                            physics: const ClampingScrollPhysics(),
                            child: Column(
                              children: <Widget>[
                                FestiveHeroSection(onShopNow: null),
                                ProductGridSection(onProductTap: _openProduct),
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
    );
  }
}
