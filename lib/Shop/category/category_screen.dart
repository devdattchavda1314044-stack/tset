import 'package:flutter/material.dart';

import '../../app_shell.dart';
import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../skeletons/shop_skeletons.dart';
import '../Offer/offer_screen.dart';
import '../category_sections/data/shop_category.dart';
import '../header/header_section.dart';
import '../profile/profile_screen.dart';
import '../search/search_modal_screen.dart';
import '../product_list/navigation_helper.dart';
import '../widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'widgets/category_sections.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key, this.isInShell = false});

  final bool isInShell;

  void _onCategoryTap(BuildContext context, ShopCategory category) {
    openProductListScreen(
      context,
      categoryId: category.id,
      categoryName: category.name.replaceAll('\n', ' '),
    );
  }

  void _openProfile(BuildContext context) {
    final BottomNavVisibility? nav = BottomNavVisibility.maybeOf(context);
    nav?.hide();
    Navigator.of(context, rootNavigator: true)
        .push<void>(
          MaterialPageRoute<void>(
            builder: (BuildContext context) => const ProfileScreen(),
          ),
        )
        .whenComplete(() {
      nav?.show();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenSkeletonGate(
      skeleton: const CategoryScreenSkeleton(),
      child: Scaffold(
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
            HeaderSection(
              hideCategoryNavigation: true,
              onSearchTap: () => SearchModalScreen.open(context),
              onProfileTap: () => _openProfile(context),
            ),
            CategorySections(
              onCategoryTap: (category) => _onCategoryTap(context, category),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
