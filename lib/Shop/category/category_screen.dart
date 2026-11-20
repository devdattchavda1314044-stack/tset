import 'package:flutter/material.dart';

import '../../Offer/offer_screen.dart';
import '../category_sections/data/shop_category.dart';
import '../header/header_section.dart';
import '../product_list/product_list_screen.dart';
import '../widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'widgets/category_sections.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key, this.isInShell = false});

  final bool isInShell;

  void _onCategoryTap(BuildContext context, ShopCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ProductListScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: isInShell
          ? null
          : ShopBottomNavBar(
              currentIndex: 1,
              onTabChanged: (index) {
                if (index == 0) {
                  Navigator.of(context).pop();
                } else if (index == 3) {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const OfferScreen(),
                    ),
                  );
                }
              },
            ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const HeaderSection(hideCategoryNavigation: true),
            CategorySections(
              onCategoryTap: (category) => _onCategoryTap(context, category),
            ),
          ],
        ),
      ),
    );
  }
}
