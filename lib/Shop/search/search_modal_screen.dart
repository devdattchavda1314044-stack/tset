import 'package:flutter/material.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../skeletons/shop_skeletons.dart';
import '../cart_state/cart_controller.dart';
import '../cart_state/cart_scope.dart';
import '../product_list/models/product_brand_item.dart';
import '../product_screen/product_detail.dart';
import '../recommendations/data/recommendation_product.dart';
import 'recent_searches_section.dart';
import 'search_controller.dart';
import 'search_header.dart';
import 'search_models.dart';
import 'search_products_grid.dart';
import 'search_results.dart';
import 'search_wishlist_section.dart';

/// Full-Screen Search Modal for UDUR Shop.
///
/// Refined with:
/// - Slide-up opening and slide-down closing animations.
/// - Safe natural swipe-down dismissal (from header or top boundary of scroll).
/// - Header containing ONLY the search textbox.
/// - Recent Searches section positioned above Wishlist with local persistence.
/// - Compact and internally scrollable suggestions list.
/// - Typography and colors matching UDUR Shop Home Screen.
class SearchModalScreen extends StatefulWidget {
  const SearchModalScreen({super.key});

  static bool _opening = false;

  /// Opens the reusable full-screen search modal with a premium
  /// slide-up and fade transition.
  static Future<void> open(BuildContext context) {
    if (_opening) return Future<void>.value();
    _opening = true;

    final CartController? cartController = CartScope.read(context);

    return Navigator.of(context, rootNavigator: true)
        .push<void>(
          PageRouteBuilder<void>(
            fullscreenDialog: true,
            opaque: true,
            barrierDismissible: false,
            transitionDuration: const Duration(milliseconds: 300),
            reverseTransitionDuration: const Duration(milliseconds: 260),
            pageBuilder: (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              Widget screen = const SearchModalScreen();
              if (cartController != null) {
                screen = CartScope(controller: cartController, child: screen);
              }
              return screen;
            },
            transitionsBuilder: (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              final Animation<Offset> slideAnim = Tween<Offset>(
                begin: const Offset(0.0, 1.0),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                  reverseCurve: Curves.easeInCubic,
                ),
              );

              final Animation<double> fadeAnim = Tween<double>(
                begin: 0.0,
                end: 1.0,
              ).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
                  reverseCurve: const Interval(0.3, 1.0, curve: Curves.easeIn),
                ),
              );

              return SlideTransition(
                position: slideAnim,
                child: FadeTransition(
                  opacity: fadeAnim,
                  child: child,
                ),
              );
            },
          ),
        )
        .whenComplete(() => _opening = false);
  }

  @override
  State<SearchModalScreen> createState() => _SearchModalScreenState();
}

class _SearchModalScreenState extends State<SearchModalScreen> {
  late final ShopSearchController _controller;
  late final FocusNode _focusNode;

  double _headerDragOffset = 0.0;
  bool _canDismissFromScroll = false;
  double _scrollDragOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = ShopSearchController()..addListener(_onSearch);
    _focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusNode.requestFocus();
      }
    });
  }

  void _onSearch() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onSearch);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _dismissModal() {
    FocusScope.of(context).unfocus();
    Navigator.of(context).maybePop();
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification is ScrollStartNotification) {
      // Must already be at top boundary when drag begins to count as dismiss gesture.
      _canDismissFromScroll = notification.metrics.pixels <= 0.0;
      _scrollDragOffset = 0.0;
    } else if (notification is ScrollUpdateNotification) {
      if (_canDismissFromScroll &&
          notification.metrics.pixels <= 0.0 &&
          notification.scrollDelta != null &&
          notification.scrollDelta! < 0) {
        _scrollDragOffset += -notification.scrollDelta!;
        if (_scrollDragOffset > 80.0) {
          _canDismissFromScroll = false;
          _dismissModal();
        }
      }
    } else if (notification is OverscrollNotification) {
      if (_canDismissFromScroll && notification.overscroll < 0) {
        _scrollDragOffset += -notification.overscroll;
        if (_scrollDragOffset > 80.0) {
          _canDismissFromScroll = false;
          _dismissModal();
        }
      }
    } else if (notification is ScrollEndNotification) {
      final double velocity =
          notification.dragDetails?.primaryVelocity ?? 0.0;
      if (_canDismissFromScroll && velocity > 400.0) {
        _canDismissFromScroll = false;
        _dismissModal();
      } else {
        _canDismissFromScroll = false;
        _scrollDragOffset = 0.0;
      }
    }
    return false;
  }

  void _onSuggestion(SearchSuggestion suggestion) {
    _controller.recordSearch(suggestion.name);
    if (suggestion.kind == SearchSuggestionKind.product) {
      openProductDetailScreen(context);
      return;
    }
    _showMissingDestination(suggestion.typeLabel);
  }

  void _onShop(ProductBrandItem shop) {
    _controller.recordSearch(shop.name);
    _showMissingDestination('Shop');
  }

  void _showMissingDestination(String label) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label detail screen is not implemented in this project'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final SearchSnapshot snapshot = _controller.snapshot;
    final List<RecommendationProduct> products = _controller.catalog.products;

    return PopScope(
      canPop: true,
      child: ScreenSkeletonGate(
        skeleton: SearchSkeleton(
          scale: MediaQuery.sizeOf(context).width / 566.0,
        ),
        child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: Column(
          children: <Widget>[
            // ── Swipe-Down Dismissible Header ────────────────────────────
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onVerticalDragStart: (_) {
                _headerDragOffset = 0.0;
              },
              onVerticalDragUpdate: (DragUpdateDetails details) {
                if (details.primaryDelta != null && details.primaryDelta! > 0) {
                  _headerDragOffset += details.primaryDelta!;
                }
              },
              onVerticalDragEnd: (DragEndDetails details) {
                final double velocity = details.primaryVelocity ?? 0.0;
                if (_headerDragOffset > 60.0 || velocity > 300.0) {
                  _dismissModal();
                }
                _headerDragOffset = 0.0;
              },
              child: SearchModalHeader(
                controller: _controller,
                focusNode: _focusNode,
              ),
            ),
            // ── Content Area with Top-Boundary Swipe Dismiss ──────────────
            Expanded(
              child: NotificationListener<ScrollNotification>(
                onNotification: _handleScrollNotification,
                child: ListView(
                  padding: EdgeInsets.zero,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  children: <Widget>[
                    if (snapshot.isEmptyQuery) ...<Widget>[
                      // 1. Recent Searches (above Wishlist)
                      RecentSearchesSection(
                        searches: _controller.recentSearches,
                        onSearchTap: (String query) =>
                            _controller.executeImmediateSearch(query),
                        onRemoveTap: (String query) =>
                            _controller.removeRecentSearch(query),
                        onClearAllTap: () =>
                            _controller.clearAllRecentSearches(),
                      ),
                      // 2. Wishlist
                      SearchWishlistSection(products: products),
                      const SizedBox(height: 12),
                      // 3. Products Grid
                      SearchProductsGrid(
                        products: products,
                        title: 'Products',
                      ),
                    ] else
                      SearchResults(
                        snapshot: snapshot,
                        onSuggestionTap: _onSuggestion,
                        onShopTap: _onShop,
                      ),
                    SizedBox(
                      height: MediaQuery.paddingOf(context).bottom + 24,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
