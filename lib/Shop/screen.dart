import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'recommendations/data/local_product_recommendation_repository.dart';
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
import 'festive_season_essentials/festive_season_essentials_section.dart';
import 'startup/promotional_slider/promotional_slider_section.dart';
import 'gifting/gifting_corner_section.dart';
import 'header/header_section.dart';
import 'recommendations/ice_cream_recommendation_section.dart';
import 'top_rated/top_rated_section.dart';
import 'weekend_party_deals/weekend_party_deals_section.dart';
import 'weekend_party_deals/party_collections_section.dart';
import 'weekend_party_deals/party_product_carousel.dart';
import 'weekend_party_deals/party_product_groups.dart';
import 'weekend_party_deals/browse_party_products_section.dart';
import 'widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'search/search_modal_screen.dart';
import 'widgets/sticky_search_bar/sticky_search_category_bar.dart';
import 'upcoming_events/upcoming_events_section.dart';
import 'curated_gift_boxes/curated_gift_boxes_section.dart';
import 'cart_state/cart_controller.dart';
import 'cart_state/cart_scope.dart';
import 'top_buys/top_buys.dart';
import 'Offer/offer_screen.dart';
import '../app_shell.dart';
import 'category_sections/data/shop_category.dart';
import 'product_list/navigation_helper.dart';
import 'profile/profile_screen.dart';
import 'shots/models/story_model.dart';
import 'shots/stories/stories_section.dart';
import 'shots/story_viewer/story_viewer_screen.dart';
import 'skeletons/shop_skeletons.dart';
import '../shared/widgets/skeleton_loading/skeleton_loading.dart';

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
  const ShopScreen({
    super.key,
    this.isInShell = false,
    this.isActive = true,
  });

  /// Whether this screen is rendered inside AppShell's content Navigator.
  /// When true, the bottom navigation bar is omitted (rendered by shell).
  final bool isInShell;

  /// IndexedStack / tab visibility. Reactivation re-arms the skeleton gate.
  final bool isActive;

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  /// Drives the outer vertical scroll so a sticky category switch can reset
  /// the offset to the new category's content start (see [_switchCategory]).
  final ScrollController _scrollController = ScrollController();

  /// Whether the pinned search + category bar is currently shown. Toggled
  /// only when the scroll crosses the activation threshold, so scrolling
  /// inside the sticky region never rebuilds the tree. A [ValueNotifier]
  /// keeps the toggle scoped to the header and pinned bar instead of
  /// rebuilding all ~20 home sections.
  final ValueNotifier<bool> _stickyActive = ValueNotifier<bool>(false);

  /// Currently selected category. "All" shows the full home screen.
  String _selectedCategory = 'All';

  /// Selected index for Weekend Party Deals tabs (0 = Starting ₹39).
  int _partyTabIndex = 0;

  /// Scroll controller for the party product carousel so it resets to the
  /// first item when the selected tab changes.
  final ScrollController _partyCarouselController = ScrollController();

  /// Guards against stacking multiple Profile routes on rapid taps.
  bool _openingProfile = false;

  /// Guards against overlapping pull-to-refresh operations.
  bool _isRefreshing = false;

  /// Reloads home content through the existing local data source.
  Future<void> _onRefresh() async {
    if (_isRefreshing) return;
    _isRefreshing = true;
    if (mounted) setState(() {});
    try {
      await const LocalProductRecommendationRepository().loadRecommendations();
      if (mounted) setState(() {});
    } catch (error) {
      debugPrint('Home refresh failed: $error');
    } finally {
      _isRefreshing = false;
      if (mounted) setState(() {});
    }
  }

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
    if (active != _stickyActive.value) {
      _stickyActive.value = active;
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

  /// Opens the account screen on the content navigator and hides the shell
  /// bottom bar while it is visible.
  void _openProfile() {
    if (_openingProfile) return;
    _openingProfile = true;
    final BottomNavVisibility? nav = BottomNavVisibility.maybeOf(context);
    nav?.hide();
    Navigator.of(context)
        .push<void>(
          MaterialPageRoute<void>(
            builder: (BuildContext context) => const ProfileScreen(),
          ),
        )
        .whenComplete(() {
      _openingProfile = false;
      nav?.show();
    });
  }

  /// Selects [categoryLabel] and, while the pinned bar is showing, resets
  /// the scroll so the new category's first section begins directly below
  /// the bar.
  void _switchCategory(String categoryLabel) {
    if (_stickyActive.value && _scrollController.hasClients) {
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

  void _onCategoryCardTap(ShopCategory category) {
    openProductListScreen(
      context,
      categoryId: category.id,
      categoryName: category.name.replaceAll('\n', ' '),
    );
  }

  void _openStoryViewer(StoryModel story) {
    final BottomNavVisibility? nav = BottomNavVisibility.maybeOf(context);
    nav?.hide();
    Navigator.of(context, rootNavigator: true)
        .push<void>(
          MaterialPageRoute<void>(
            builder: (BuildContext context) => StoryViewerScreen(
              initialStoryUsername: story.username,
              initialSlideIndex: 0,
            ),
          ),
        )
        .whenComplete(() {
      nav?.show();
    });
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
    _stickyActive.dispose();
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
        body: ScreenSkeletonGate(
          skeleton: const ShopHomeSkeleton(),
          isActive: widget.isActive,
          extraLoading: _isRefreshing,
          child: NotificationListener<ScrollNotification>(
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
                    child: RefreshIndicator(
                      color: const Color(0xFF00A651),
                      backgroundColor: Colors.white,
                      onRefresh: _onRefresh,
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                          RepaintBoundary(
                            child: ValueListenableBuilder<bool>(
                              valueListenable: _stickyActive,
                              builder: (
                                BuildContext context,
                                bool stickyActive,
                                Widget? child,
                              ) {
                                return HeaderSection(
                                  hideSearchAndCategories: stickyActive,
                                  selectedCategory: _selectedCategory,
                                  onCategoryTap: _onCategoryTap,
                                  onSearchTap: () =>
                                      SearchModalScreen.open(context),
                                  onProfileTap: _openProfile,
                                );
                              },
                            ),
                          ),
                          if (_selectedCategory == 'All') ...[
                            const RepaintBoundary(
                              child: AdvertisementSection(),
                            ),
                            const RepaintBoundary(
                              child: FestiveProductsSection(),
                            ),
                            const RepaintBoundary(
                              child: GiftingCornerSection(),
                            ),
                            const RepaintBoundary(
                              child: WeekendPartyDealsBanner(),
                            ),
                            RepaintBoundary(
                              child: PartyCollectionsSection(
                                initialIndex: _partyTabIndex,
                                onTabSelected: _onPartyTabSelected,
                              ),
                            ),
                            RepaintBoundary(
                              child: PartyProductCarousel(
                                products:
                                    PartyProductGroups.forIndex(_partyTabIndex),
                                scrollController: _partyCarouselController,
                              ),
                            ),
                            RepaintBoundary(
                              child: BrowsePartyProductsSection(
                                onTap: () => openProductListScreen(context),
                              ),
                            ),
                            RepaintBoundary(
                              child: StoriesSection(
                                showFilter: false,
                                textColor: const Color(0xFF333333),
                                onStoryTap: _openStoryViewer,
                              ),
                            ),
                            const FeaturedThisWeekSection(),
                            const FestiveSeasonEssentialsSection(),
                            const SizedBox(height: 12.0),
                            const RepaintBoundary(
                              child: PromotionalSliderSection(),
                            ),
                            const SizedBox(height: 12.0),
                            GroceryKitchenSection(
                              onCategoryTap: _onCategoryCardTap,
                            ),
                            SnacksDrinksSection(
                              onCategoryTap: _onCategoryCardTap,
                            ),
                            BeautyPersonalCareSection(
                              onCategoryTap: _onCategoryCardTap,
                            ),
                            const IceCreamRecommendationSection(),
                            const RepaintBoundary(
                              child: TopRatedSection(),
                            ),
                            DuplicateGroceryKitchenSection(
                              onCategoryTap: _onCategoryCardTap,
                            ),
                            DuplicateSnacksDrinksSection(
                              onCategoryTap: _onCategoryCardTap,
                            ),
                            DuplicateBeautyPersonalCareSection(
                              onCategoryTap: _onCategoryCardTap,
                            ),
                            const DuplicateIceCreamRecommendationSection(),
                            // ── Bottom clearance ────────────────────────
                            // 24 logical px of additional space below the
                            // "See all products" button, accounting for the
                            // bottom navigation bar, safe-area inset, and
                            // floating View Cart button clearance.
                            Builder(
                              builder: (BuildContext context) {
                                final CartController? cart =
                                    CartScope.read(context);
                                final double screenWidth =
                                    MediaQuery.sizeOf(context).width;
                                final double bottomInset =
                                    MediaQuery.paddingOf(context).bottom;
                                final double navHeight =
                                    (168.0 * screenWidth / 1080.0) + bottomInset;
                                if (cart == null) {
                                  return SizedBox(height: navHeight + 24.0);
                                }
                                return AnimatedBuilder(
                                  animation: cart,
                                  builder: (context, _) {
                                    final bool hasCart = !cart.isCartEmpty;
                                    final double clearance =
                                        navHeight + 24.0 + (hasCart ? 64.0 : 0.0);
                                    return SizedBox(height: clearance);
                                  },
                                );
                              },
                            ),
                          ] else ...[
                            RepaintBoundary(
                              child: StoriesSection(
                                showFilter: false,
                                textColor: const Color(0xFF333333),
                                onStoryTap: _openStoryViewer,
                              ),
                            ),
                            const RepaintBoundary(
                              child: TopBuysSection(),
                            ),
                            const RepaintBoundary(
                              child: UpcomingEventsSection(),
                            ),
                            const RepaintBoundary(
                              child: CuratedGiftBoxesSection(),
                            ),
                            // ── Bottom clearance ────────────────────────
                            // 250 logical px of actual scrollable empty space
                            // immediately after the final "Gift them a curated
                            // box of indulgence" section (whose last product
                            // card is the ₹119 Baker's Dozen card).
                            SizedBox(
                              height: 250.0 +
                                  MediaQuery.paddingOf(context).bottom,
                            ),
                          ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: ValueListenableBuilder<bool>(
                      valueListenable: _stickyActive,
                      builder: (
                        BuildContext context,
                        bool stickyActive,
                        Widget? child,
                      ) {
                        return Offstage(
                          offstage: !stickyActive,
                          child: StickySearchCategoryBar(
                            selectedCategory: _selectedCategory,
                            onCategoryTap: _onCategoryTap,
                            onSearchTap: () => SearchModalScreen.open(context),
                            animatePlaceholder: stickyActive,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      ),
    );
  }
}
