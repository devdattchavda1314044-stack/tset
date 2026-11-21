import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'festive/advertisement/advertisement_section.dart';
import 'festive/products/festive_products_section.dart';
import 'category_sections/beauty_personal_care_section.dart';
import 'category_sections/grocery_kitchen_section.dart';
import 'category_sections/snacks_drinks_section.dart';
import 'category_section_duplicates/duplicate_beauty_personal_care_section.dart';
import 'category_section_duplicates/duplicate_grocery_kitchen_section.dart';
import 'category_section_duplicates/duplicate_snacks_drinks_section.dart';
import 'recommendation_duplicates/duplicate_ice_cream_recommendation_section.dart';
import 'featured_this_week/featured_this_week_section.dart';
import 'frequently_bought/browse_frequent_purchases.dart';
import 'festive_season_essentials/festive_season_essentials_section.dart';
import 'gifting/gifting_corner_section.dart';
import 'header/header_section.dart';
import 'recommendations/ice_cream_recommendation_section.dart';
import 'vouchers/zomato_vouchers_section.dart';
import 'weekend_party_deals/weekend_party_deals_section.dart';
import 'weekend_party_deals/party_collections_section.dart';
import 'weekend_party_deals/party_product_carousel.dart';
import 'weekend_party_deals/party_product_groups.dart';
import 'weekend_party_deals/browse_party_products_section.dart';
import 'widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'widgets/sticky_search_bar/sticky_search_category_bar.dart';
import 'upcoming_events/upcoming_events_section.dart';
import 'curated_gift_boxes/curated_gift_boxes_section.dart';
import 'top_buys/top_buys.dart';
import '../Offer/offer_screen.dart';
import '../app_shell.dart';
import 'product_list/navigation_helper.dart';
import 'sdui/home_config.dart';
import 'sdui/home_config_defaults.dart';
import 'sdui/home_config_repository.dart';

/// Shop home screen.
///
/// Scroll structure is unchanged (see sticky inspection report): one outer
/// `SingleChildScrollView` → `Column` of all sections, `HeaderSection` first,
/// `ShopBottomNavBar` fixed below via `Scaffold.bottomNavigationBar`.
///
/// Sticky search + category row (Option A+): while the outer scroll moves,
/// a [NotificationListener] watches only the outermost vertical scroll
/// (`notification.depth == 0` — nested horizontal scrollables report depth
/// ≥ 1 and are ignored). Once the offset reaches the point where the
/// original SearchField top (103 design units, scaled by
/// [HeaderSection.scaleForWidth]) coincides with the pinned bar's top
/// (status-bar inset + 8 px gap), the pinned [StickySearchCategoryBar] —
/// the same widgets — becomes visible at
/// the viewport top and the originals stop painting
/// (`HeaderSection.hideSearchAndCategories`), so exactly one pair is ever
/// visible and the at-rest layout is pixel-identical to before.
///
/// Sticky category switch: selecting a category while the pinned bar is
/// showing keeps the bar pinned (the reset offset exceeds the activation
/// threshold by design — see [_ShopScreenState._stickyResetOffset]) and
/// resets the scroll to the offset where the new category's first section
/// sits exactly at the bar's bottom edge, so the content start is never
/// left behind the bar (see [_ShopScreenState._switchCategory]). Scrolling
/// back up restores the full at-rest header seamlessly — the header never
/// leaves the tree.
class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key, this.isInShell = false});

  /// Whether this screen is rendered inside AppShell's content Navigator.
  /// When true, the bottom navigation bar is omitted (rendered by shell).
  final bool isInShell;

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  /// Server-driven content for this screen (Step 3 of 11-home-sdui-build.md).
  ///
  /// Starts as the app's compiled-in defaults so the first frame is correct
  /// and complete, then the cached payload and the network refresh swap in as
  /// they arrive. The screen is never gated on a request.
  final HomeConfigRepository _configRepository = HomeConfigRepository();
  HomeConfig _config = HomeConfigDefaults.config;

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  /// Tier 2 then tier 1 (§8). The disk read is awaited because it is fast and
  /// avoids a visible swap; the network refresh is not, so a slow connection
  /// costs nothing on screen.
  Future<void> _loadConfig() async {
    final HomeConfig cached = await _configRepository.load();
    if (!mounted) return;
    setState(() => _config = cached);

    final HomeConfig? fresh = await _configRepository.refresh();
    if (!mounted || fresh == null) return;
    setState(() => _config = fresh);
  }

  /// Drives the outer vertical scroll so a sticky category switch can reset
  /// the offset to the new category's content start (see [_switchCategory]).
  final ScrollController _scrollController = ScrollController();

  /// Whether the pinned search + category bar is currently shown. Toggled
  /// only when the scroll crosses the activation threshold, so scrolling
  /// inside the sticky region never rebuilds the tree.
  bool _stickyActive = false;

  /// Currently selected category. "All" shows the full home screen.
  String _selectedCategory = 'All';

  /// Selected index for Weekend Party Deals tabs (0 = Starting ₹39).
  int _partyTabIndex = 0;

  /// Scroll controller for the party product carousel so it resets to the
  /// first item when the selected tab changes.
  final ScrollController _partyCarouselController = ScrollController();

  /// Scroll offset (logical px) at which the pinned bar takes over: the
  /// offset where the original [SearchField] top (103 design units, scaled)
  /// coincides exactly with the pinned bar's top (status-bar inset + 8 px
  /// gap) — so the field and its background swap seamlessly at that instant.
  /// Assigned by the [LayoutBuilder] in [build] every layout pass.
  double _stickyThreshold = HeaderSection.searchFieldTop;

  /// Scroll offset (logical px) a sticky category switch resets to: the
  /// offset where the scrolled [HeaderSection] (reference height 224) is
  /// exactly fully hidden behind the pinned bar — the header's bottom edge
  /// coincides with the bar's bottom edge — so the new category's first
  /// section starts directly below the bar with no gap and no overlap.
  ///
  /// Because the reset target exceeds the activation threshold by exactly
  /// `7 × scale` (header height 224 minus search top 103 minus categories
  /// height 114, in design units — always positive), the bar stays pinned
  /// right after the reset, and scrolling up from it crosses the threshold
  /// and restores the full at-rest header seamlessly: the header always
  /// stays in the tree, only its search/category children stop painting.
  /// Assigned by the [LayoutBuilder] in [build] every layout pass.
  double _stickyResetOffset = HeaderSection.referenceHeight -
      StickySearchCategoryBar.heightForWidth(width: 400, topInset: 0);

  /// Tracks the outermost vertical scroll. Nested scrollables — the
  /// horizontal category row, the featured carousel, the party carousel —
  /// dispatch notifications with `depth >= 1` and are filtered out, so
  /// horizontal scrolling can never activate the sticky bar.
  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification.depth != 0) {
      return false;
    }
    final bool active = notification.metrics.pixels >= _stickyThreshold;
    if (active != _stickyActive) {
      setState(() {
        _stickyActive = active;
      });
    }

    if (widget.isInShell && notification is UserScrollNotification) {
      final navVis = BottomNavVisibility.maybeOf(context);
      if (navVis != null) {
        if (notification.direction == ScrollDirection.reverse) {
          navVis.hide();
        } else if (notification.direction == ScrollDirection.forward) {
          navVis.show();
        }
      }
    }

    return false;
  }

  /// Selects [categoryLabel] and, while the pinned bar is showing, resets
  /// the scroll so the new category's first section begins directly below
  /// the bar.
  void _switchCategory(String categoryLabel) {
    if (_stickyActive && _scrollController.hasClients) {
      _scrollController.jumpTo(_stickyResetOffset);
    }
    setState(() {
      _selectedCategory = categoryLabel;
    });
  }

  void _onCategoryTap(String categoryLabel) {
    if (_selectedCategory != categoryLabel) {
      _switchCategory(categoryLabel);
    }
  }

  void _onPartyTabSelected(int index) {
    if (_partyTabIndex == index) return;
    setState(() {
      _partyTabIndex = index;
    });
    if (_partyCarouselController.hasClients) {
      _partyCarouselController.jumpTo(0);
    }
  }

  int _bottomNavIndex = 0;

  void _onBottomNavTabChanged(int index) {
    if (index == 3) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => const OfferScreen(),
        ),
      ).then((_) {
        if (mounted) {
          setState(() {
            _bottomNavIndex = 0;
          });
        }
      });
    } else {
      setState(() {
        _bottomNavIndex = index;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _partyCarouselController.dispose();
    _configRepository.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _selectedCategory == 'All',
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;
        if (_selectedCategory != 'All') {
          _switchCategory('All');
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: widget.isInShell
            ? null
            : ShopBottomNavBar(
                currentIndex: _bottomNavIndex,
                onTabChanged: _onBottomNavTabChanged,
              ),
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
              _stickyResetOffset = HeaderSection.referenceHeight * scale -
                  StickySearchCategoryBar.heightForWidth(
                    width: constraints.maxWidth,
                    topInset: MediaQuery.paddingOf(context).top,
                  );
              return Stack(
                children: [
                  Positioned.fill(
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          HeaderSection(
                            config: _config.header,
                            hideSearchAndCategories: _stickyActive,
                            selectedCategory: _selectedCategory,
                            onCategoryTap: _onCategoryTap,
                          ),
                          if (_selectedCategory == 'All') ...[
                            const AdvertisementSection(),
                            const FestiveProductsSection(),
                            const GiftingCornerSection(),
                            const ZomatoVouchersSection(),
                            const WeekendPartyDealsBanner(),
                            PartyCollectionsSection(
                              initialIndex: _partyTabIndex,
                              onTabSelected: _onPartyTabSelected,
                            ),
                            PartyProductCarousel(
                              products: PartyProductGroups.forIndex(_partyTabIndex),
                              scrollController: _partyCarouselController,
                            ),
                            BrowsePartyProductsSection(
                              onTap: () => openProductListScreen(context),
                            ),
                            BrowseFrequentPurchases(
                              onTap: () => openProductListScreen(context),
                            ),
                            const FeaturedThisWeekSection(),
                            const FestiveSeasonEssentialsSection(),
                            const GroceryKitchenSection(),
                            const SnacksDrinksSection(),
                            const BeautyPersonalCareSection(),
                            const IceCreamRecommendationSection(),
                            const DuplicateGroceryKitchenSection(),
                            const DuplicateSnacksDrinksSection(),
                            const DuplicateBeautyPersonalCareSection(),
                            const DuplicateIceCreamRecommendationSection(),
                          ] else ...[
                            const TopBuysSection(),
                            const UpcomingEventsSection(),
                            const CuratedGiftBoxesSection(),
                          ],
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
                        config: _config.header,
                        selectedCategory: _selectedCategory,
                        onCategoryTap: _onCategoryTap,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
