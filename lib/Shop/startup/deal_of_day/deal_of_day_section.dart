import 'package:flutter/material.dart';

import '../../product_list/navigation_helper.dart';
import '../../weekend_party_deals/browse_party_products_section.dart';
import '../../weekend_party_deals/party_product_carousel.dart';
import 'deal_of_day_banner.dart';
import 'deal_of_day_collections_section.dart';
import 'deal_of_day_data.dart';

/// Startup "Deal of Day" section.
///
/// Uses the exact Home Screen Weekend Party Deals structure: banner,
/// collection tabs, product carousel and browse row — driven by independent
/// Startup data.
class DealOfDaySection extends StatefulWidget {
  const DealOfDaySection({super.key});

  @override
  State<DealOfDaySection> createState() => _DealOfDaySectionState();
}

class _DealOfDaySectionState extends State<DealOfDaySection> {
  int _selectedIndex = 0;
  final ScrollController _carouselController = ScrollController();

  @override
  void dispose() {
    _carouselController.dispose();
    super.dispose();
  }

  void _onTabSelected(int index) {
    if (_selectedIndex == index) return;
    setState(() {
      _selectedIndex = index;
    });
    if (_carouselController.hasClients) {
      _carouselController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const DealOfDayBanner(),
        DealOfDayCollectionsSection(
          initialIndex: _selectedIndex,
          onTabSelected: _onTabSelected,
        ),
        PartyProductCarousel(
          products: DealOfDayProductGroups.forIndex(_selectedIndex),
          scrollController: _carouselController,
        ),
        // The browse row stays transparent: the Startup scaffold is
        // transparent too, so the shell surface shows around the button
        // instead of a cream strip.
        BrowsePartyProductsSection(
          onTap: () => openProductListScreen(context),
        ),
      ],
    );
  }
}
