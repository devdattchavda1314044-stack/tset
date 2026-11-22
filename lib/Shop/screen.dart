import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'header/header_section.dart';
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
import 'sdui/render/section_renderer.dart';
import 'sdui/render/shop_home_sections.dart';
import 'sdui/surface_view.dart';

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

  /// Where a generic block's tap target goes.
  ///
  /// Every catalogue block carries an `action` from the payload — a banner, a
  /// tile, a product card, a CTA strip — and until now nothing passed a
  /// handler in, so **every one of those taps was silently a no-op.** That
  /// went unnoticed while the blocks were decorative; a `cta_strip` exists
  /// only to be tapped, which is what surfaced it.
  ///
  /// What it can honestly do today is limited, and deliberately so:
  ///
  /// * `surface` and `category` both open the product list. That is exactly
  ///   what the two retired CTA bands did — both called
  ///   `openProductListScreen` — so behaviour is preserved rather than
  ///   invented. It is a stand-in: the app has no surface router because
  ///   `shops.home` is the only surface it renders (doc 12 G3, step F). When
  ///   other surfaces land, this is the one place to route them.
  /// * `url` is **not** launched. That needs `url_launcher`, and opening an
  ///   arbitrary payload-supplied address from a merchandising block is a
  ///   decision about external navigation, not a rendering detail. It is
  ///   logged and ignored rather than half-implemented.
  void _onBlockAction(BuildContext context, Map<String, Object?> action) {
    switch (action['kind']) {
      case 'surface':
      case 'category':
        openProductListScreen(context);
      default:
        debugPrint(
          'SDUI: block action ${action['kind']} is not routable yet '
          '(${action['target'] ?? action['url'] ?? action['uid']})',
        );
    }
  }

  /// The "All" body, in the order the payload asks for.
  ///
  /// This is Step D of 12-sdui-generic-catalogue.md. The list used to be
  /// nineteen hardcoded lines here; it is now `_config.sections`, which is
  /// either the published payload's ordered blocks or — with no payload, no
  /// cache, or a payload that does not claim to compose this surface — the
  /// identical compiled-in list in `ShopHomeSections.defaults`.
  ///
  /// Nothing was deleted: every band still exists and still renders. What
  /// changed is who decides the order, and whether a band appears at all.
  ///
  /// The four bands that need this screen's state get it through the renderer
  /// rather than reaching for it, which is why the renderer is rebuilt here
  /// on every build instead of being held as a field — `_partyTabIndex`
  /// changes and the carousel below must follow it.
  List<Widget> _buildBody(BuildContext context) {
    final SectionRenderer renderer = ShopHomeSections.renderer(
      partyTabIndex: _partyTabIndex,
      onPartyTabSelected: _onPartyTabSelected,
      partyCarouselController: _partyCarouselController,
      onBlockAction: (Map<String, Object?> action) =>
          _onBlockAction(context, action),
    );

    return SurfaceView.children(context, _config.sections, renderer);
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
                          if (_selectedCategory == 'All')
                            ..._buildBody(context)
                          else ...[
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
