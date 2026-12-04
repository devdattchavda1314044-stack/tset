import 'package:flutter/material.dart';

import 'header/header_section.dart';
import 'top_buys/top_buys.dart';
import 'widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'widgets/sticky_search_bar/sticky_search_category_bar.dart';

/// Sub Home Screen for category-specific views (Party, Electronics, Beauty, Gifting, Decor).
///
/// Displays the existing HeaderSection with category navigation and the Top buys section.
/// Maintains the same sticky search + category behavior as the main Shop screen.
class SubHomeScreen extends StatefulWidget {
  const SubHomeScreen({
    super.key,
    required this.category,
  });

  /// The category's key.
  final String category;

  @override
  State<SubHomeScreen> createState() => _SubHomeScreenState();
}

class _SubHomeScreenState extends State<SubHomeScreen> {
  bool _stickyActive = false;
  double _stickyThreshold = HeaderSection.searchFieldTop;

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification.depth != 0) {
      return false;
    }
    final bool active = notification.metrics.pixels >= _stickyThreshold;
    if (active != _stickyActive) {
      setState(() => _stickyActive = active);
    }
    return false;
  }

  void _onCategoryTap(String categoryKey) {
    if (categoryKey == 'all') {
      Navigator.of(context).pop();
    } else if (categoryKey != widget.category) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => SubHomeScreen(category: categoryKey),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const ShopBottomNavBar(),
      body: NotificationListener<ScrollNotification>(
        onNotification: _handleScrollNotification,
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (!constraints.maxWidth.isFinite || constraints.maxWidth <= 0) {
              return const SizedBox.shrink();
            }
            final double scale =
                HeaderSection.scaleForWidth(constraints.maxWidth);
            _stickyThreshold = HeaderSection.searchFieldTop * scale -
                (MediaQuery.paddingOf(context).top +
                    StickySearchCategoryBar.statusBarGap);
            return Stack(
              children: [
                Positioned.fill(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        HeaderSection(
                          hideSearchAndCategories: _stickyActive,
                          selectedCategory: widget.category,
                          onCategoryTap: _onCategoryTap,
                        ),
                        const TopBuysSection(),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Offstage(
                    offstage: !_stickyActive,
                    child: StickySearchCategoryBar(
                      selectedCategory: widget.category,
                      onCategoryTap: _onCategoryTap,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
