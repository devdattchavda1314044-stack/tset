import 'dart:async';
import 'dart:math' as math;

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
import 'sdui/home_config.dart';
import 'sdui/home_config_defaults.dart';
import 'sdui/home_config_repository.dart';
import 'sdui/surface_client.dart';
import 'sdui/surface_route.dart';
import 'sdui/tab_pages.dart';
import 'sdui/render/section_model.dart';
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
  const ShopScreen({super.key, this.isInShell = false, this.surfaceClient});

  /// Whether this screen is rendered inside AppShell's content Navigator.
  /// When true, the bottom navigation bar is omitted (rendered by shell).
  final bool isInShell;

  /// How this screen reads the panel. Null uses the app's own client; a test
  /// passes one it can answer.
  final SurfaceClient? surfaceClient;

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  /// Server-driven content for this screen (Step 3 of 11-home-sdui-build.md).
  ///
  /// Starts as the app's compiled-in defaults so the first frame is correct
  /// and complete, then the cached payload and the network refresh swap in as
  /// they arrive. The screen is never gated on a request.
  late final SurfaceClient _surfaceClient =
      widget.surfaceClient ?? SurfaceClient();
  late final HomeConfigRepository _configRepository = HomeConfigRepository(
    client: _surfaceClient,
  );
  HomeConfig _config = HomeConfigDefaults.config;

  /// The header tabs' own pages, each read when its tab is opened.
  late final TabPages _tabPages = TabPages(client: _surfaceClient);

  @override
  void initState() {
    super.initState();
    _tabPages.addListener(_onTabPageChanged);
    _loadConfig();
  }

  void _onTabPageChanged() {
    if (mounted) setState(() {});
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

  /// The category tab the user chose, by key; null is the home tab.
  String? _chosenTab;

  /// The category tab being shown, or null for the home page. A chosen tab
  /// that is no longer in the header counts as home.
  String? get _tab {
    final HeaderConfig header = _config.header;
    final bool listed = header.categories.any(
      (HeaderCategory category) => category.key == _chosenTab,
    );
    return listed && _chosenTab != header.homeKey ? _chosenTab : null;
  }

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
  double _stickyResetOffset =
      HeaderSection.referenceHeight -
      StickySearchCategoryBar.heightForWidth(width: 400, topInset: 0);

  /// Whether [metrics] belong to the screen's own vertical scroll. Scrollables
  /// nested in it report `depth >= 1`; the pinned bar's category row sits
  /// beside it, reports depth 0 too, and is told apart by its axis.
  bool _isPageScroll(ScrollMetrics metrics, int depth) =>
      depth == 0 && metrics.axis == Axis.vertical;

  void _updateSticky(double offset) {
    final bool active = offset >= _stickyThreshold;
    if (active != _stickyActive) {
      setState(() {
        _stickyActive = active;
      });
    }
  }

  /// The page changed size under the user: shorter content, or a turned phone.
  /// No scroll notification is sent for that, though the offset or the
  /// threshold may have moved.
  bool _handleMetricsNotification(ScrollMetricsNotification notification) {
    final ScrollMetrics metrics = notification.metrics;
    if (!_isPageScroll(metrics, notification.depth)) {
      return false;
    }
    _updateSticky(metrics.pixels);

    // A page that cannot scroll can never bring a hidden bottom bar back.
    if (widget.isInShell && metrics.maxScrollExtent <= 0) {
      BottomNavVisibility.maybeOf(context)?.show();
    }

    return false;
  }

  /// Tracks the outermost vertical scroll, so that horizontal scrolling can
  /// never activate or dismiss the sticky bar.
  bool _handleScrollNotification(ScrollNotification notification) {
    if (!_isPageScroll(notification.metrics, notification.depth)) {
      return false;
    }
    _updateSticky(notification.metrics.pixels);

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

  /// Selects [tab] (null for home) and, while the pinned bar is showing,
  /// resets the scroll so the new category's first section begins directly
  /// below the bar.
  void _switchCategory(String? tab) {
    if (_stickyActive && _scrollController.hasClients) {
      _scrollController.jumpTo(_stickyResetOffset);
    }
    setState(() {
      _chosenTab = tab;
    });
  }

  void _onCategoryTap(String categoryKey) {
    final String? tab = categoryKey == _config.header.homeKey
        ? null
        : categoryKey;
    if (tab != _tab) {
      _switchCategory(tab);
      if (tab != null) unawaited(_tabPages.open(tab));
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
  /// **`surface` is a real route now.** It used to open the product list
  /// alongside `category`, with a comment saying that was a stand-in because
  /// `shops.home` was the only surface the app rendered. `shops.offers` landed
  /// (doc 12 §8 step F), so a `cta_strip` here whose action targets
  /// `shops.offers` opens the offers surface — the first time one
  /// server-driven page links to another.
  ///
  /// The map lives in [SurfaceRoute] rather than here, because the offers
  /// screen needs the same routing for its own blocks, and two copies of a
  /// navigation table is how a link starts going to the wrong page.
  void _onBlockAction(BuildContext context, Map<String, Object?> action) {
    SurfaceRoute.follow(context, action);
  }

  /// The home body, in the order the payload asks for.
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
  List<Widget> _buildBody(BuildContext context) =>
      SurfaceView.children(context, _config.sections, _renderer(context));

  SectionRenderer _renderer(BuildContext context) {
    return ShopHomeSections.renderer(
      partyTabIndex: _partyTabIndex,
      onPartyTabSelected: _onPartyTabSelected,
      partyCarouselController: _partyCarouselController,
      onBlockAction: (Map<String, Object?> action) =>
          _onBlockAction(context, action),
    );
  }

  /// A category tab's content: the panel's page for it, or the app's own while
  /// none is published.
  ///
  /// A panel page may be short, so it is at least [minHeight] tall. That keeps
  /// [_stickyResetOffset] reachable: a switch under the pinned bar still lands
  /// the page's first block at the bar's bottom edge.
  List<Widget> _buildTab(
    BuildContext context,
    String tab, {
    required double minHeight,
  }) {
    final List<SectionModel>? sections = _tabPages.of(tab).sections;

    if (sections == null) {
      return const <Widget>[
        TopBuysSection(),
        UpcomingEventsSection(),
        CuratedGiftBoxesSection(),
      ];
    }

    return <Widget>[
      ConstrainedBox(
        // Keyed by tab, so one page's block state never passes to another's.
        key: ValueKey<String>('tab-$tab'),
        constraints: BoxConstraints(minHeight: minHeight),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: SurfaceView.children(context, sections, _renderer(context)),
        ),
      ),
    ];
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
    _tabPages.dispose();
    // Closes [_surfaceClient], which every repository here shares.
    _configRepository.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String? tab = _tab;
    final String selectedKey = tab ?? _config.header.homeKey;
    // One object for the header and the pinned bar, so a tab with its own
    // colour hands over between them as seamlessly as the shared header does.
    final HeaderConfig header = _config.header.forTab(selectedKey);

    return PopScope(
      canPop: tab == null,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;
        if (_tab != null) {
          _switchCategory(null);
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
          child: NotificationListener<ScrollMetricsNotification>(
            onNotification: _handleMetricsNotification,
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (!constraints.maxWidth.isFinite ||
                    constraints.maxWidth <= 0) {
                  return const SizedBox.shrink();
                }
                final double scale = HeaderSection.scaleForWidth(
                  constraints.maxWidth,
                );
                _stickyThreshold =
                    HeaderSection.searchFieldTop * scale -
                    (MediaQuery.paddingOf(context).top +
                        StickySearchCategoryBar.statusBarGap);
                _stickyResetOffset =
                    HeaderSection.referenceHeight * scale -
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
                              config: header,
                              hideSearchAndCategories: _stickyActive,
                              selectedCategory: selectedKey,
                              onCategoryTap: _onCategoryTap,
                            ),
                            if (tab == null)
                              ..._buildBody(context)
                            else
                              ..._buildTab(
                                context,
                                tab,
                                minHeight: math.max(
                                  0,
                                  constraints.maxHeight -
                                      StickySearchCategoryBar.heightForWidth(
                                        width: constraints.maxWidth,
                                        topInset: MediaQuery.paddingOf(context)
                                            .top,
                                      ),
                                ),
                              ),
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
                          config: header,
                          selectedCategory: selectedKey,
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
      ),
    );
  }
}
