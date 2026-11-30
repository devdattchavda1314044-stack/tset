import 'package:flutter/material.dart';

import 'product_details_visibility.dart';
import 'Shop/cart_state/cart_controller.dart';
import 'Shop/cart_state/cart_scope.dart';
import 'Shop/cart/cart_screen.dart';
import 'Shop/wishlist/wishlist_controller.dart';
import 'Shop/wishlist/wishlist_scope.dart';
import 'Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'Shop/product_screen/widgets/product_floating_cart.dart';
import 'Shop/screen.dart';
import 'Shop/category/category_screen.dart';
import 'Shop/shots/shots_screen.dart';
import 'Shop/Offer/offer_screen.dart';
import 'Shop/startup/startup_screen.dart';

class BottomNavVisibility extends InheritedWidget {
  const BottomNavVisibility({
    super.key,
    required this.show,
    required this.hide,
    required super.child,
  });

  final VoidCallback show;
  final VoidCallback hide;

  static BottomNavVisibility? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<BottomNavVisibility>();
  }

  @override
  bool updateShouldNotify(BottomNavVisibility oldWidget) => false;
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;

  /// Incremented only by explicit bottom-tab taps. ScreenSkeletonGate uses
  /// this to re-show the 800 ms skeleton on a tab selection while Back
  /// navigation (which never touches it) returns instantly.
  int _tabActivationToken = 0;
  final ValueNotifier<int> _tabIndex = ValueNotifier<int>(0);
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final ValueNotifier<bool> _productDetailsVisible = ValueNotifier<bool>(false);
  final CartController _cartController = CartController();
  final WishlistController _wishlistController = WishlistController();
  bool _openingCart = false;

  /// Hidden tabs are built only after they are first selected. Startup and
  /// Shots stay mounted afterwards so their scroll position and controllers
  /// survive switching away and back, exactly as the IndexedStack did.
  bool _startupMounted = false;
  bool _shotsMounted = false;

  late final AnimationController _bottomNavAnim;
  late final Animation<Offset> _bottomNavSlide;

  static const Duration _animDuration = Duration(milliseconds: 250);
  static const Curve _animCurve = Curves.easeInOutCubic;

  @override
  void initState() {
    super.initState();
    _bottomNavAnim = AnimationController(
      vsync: this,
      duration: _animDuration,
      value: 1.0,
    );
    _bottomNavSlide = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _bottomNavAnim, curve: _animCurve));
  }

  @override
  void dispose() {
    _bottomNavAnim.dispose();
    _tabIndex.dispose();
    _productDetailsVisible.dispose();
    _cartController.dispose();
    _wishlistController.dispose();
    super.dispose();
  }

  void _setSelectedIndex(int index) {
    if (_selectedIndex == index) return;
    setState(() {
      _selectedIndex = index;
      if (index == 4) _startupMounted = true;
      if (index == 2) _shotsMounted = true;
    });
    _tabIndex.value = index;
  }

  void _showBottomNav() {
    if (_bottomNavAnim.status != AnimationStatus.forward &&
        _bottomNavAnim.value != 1.0) {
      _bottomNavAnim.forward();
    }
  }

  void _hideBottomNav() {
    if (_bottomNavAnim.status != AnimationStatus.reverse &&
        _bottomNavAnim.value != 0.0) {
      _bottomNavAnim.reverse();
    }
  }

  void _popToHomeContent() {
    final NavigatorState? navigator = _navigatorKey.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.popUntil((Route<dynamic> route) => route.isFirst);
    }
  }

  void _onTabChanged(int index) {
    if (index != 0 && index != 1 && index != 2 && index != 3 && index != 4) {
      return;
    }
    if (_selectedIndex == index) {
      return;
    }

    // Explicit tab tap: bump the token so retained-tab skeletons re-arm.
    // Back navigation uses _setSelectedIndex directly and leaves it unchanged.
    _tabActivationToken++;
    _setSelectedIndex(index);

    _showBottomNav();

    final NavigatorState? navigator = _navigatorKey.currentState;

    if (index == 0) {
      _popToHomeContent();
    } else if (index == 2) {
      _popToHomeContent();
    } else if (index == 4) {
      _popToHomeContent();
    } else if (index == 1) {
      if (navigator == null) return;
      navigator
          .push(
            MaterialPageRoute<void>(
              builder: (BuildContext context) =>
                  const CategoryScreen(isInShell: true),
            ),
          )
          .then((_) {
            if (mounted && _selectedIndex == 1) {
              _setSelectedIndex(0);
            }
          });
    } else if (index == 3) {
      if (navigator == null) return;
      navigator
          .push(
            MaterialPageRoute<void>(
              builder: (BuildContext context) =>
                  const OfferScreen(isInShell: true),
            ),
          )
          .then((_) {
            if (mounted && _selectedIndex == 3) {
              _setSelectedIndex(0);
            }
          });
    }
    _productDetailsVisible.value = false;
  }

  @override
  Widget build(BuildContext context) {
    final double bottomInset = MediaQuery.paddingOf(context).bottom;
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double navScale = screenWidth / 1080;
    final double navContentHeight = 168 * navScale;
    final double navTotalHeight = navContentHeight + bottomInset;

    final bool isShotsTab = _selectedIndex == 2;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) return;

        if (_selectedIndex == 2) {
          _setSelectedIndex(0);
          _showBottomNav();
          return;
        }

        if (_selectedIndex == 4) {
          _setSelectedIndex(0);
          return;
        }

        final NavigatorState? navigatorState = _navigatorKey.currentState;
        if (navigatorState != null && navigatorState.canPop()) {
          navigatorState.pop();
        }
      },
      child: CartScope(
        controller: _cartController,
        child: WishlistScope(
          controller: _wishlistController,
          child: ProductDetailsVisibility(
            controller: _productDetailsVisible,
          child: BottomNavVisibility(
            show: _showBottomNav,
            hide: _hideBottomNav,
            child: Scaffold(
              backgroundColor: isShotsTab
                  ? const Color(0xFF000000)
                  : Colors.white,
              body: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned.fill(
                    child: IndexedStack(
                      index: _selectedIndex == 4
                          ? 1
                          : (_selectedIndex == 2 ? 2 : 0),
                      children: <Widget>[
                        Navigator(
                          key: _navigatorKey,
                          onGenerateRoute: (RouteSettings settings) {
                            return MaterialPageRoute<void>(
                              builder: (BuildContext context) {
                                return ShopScreen(
                                  isInShell: true,
                                  isActive: true,
                                );
                              },
                              settings: settings,
                            );
                          },
                        ),
                        _startupMounted
                            ? StartupScreen(
                                isInShell: true,
                                isActive: _selectedIndex == 4,
                                activationToken: _tabActivationToken,
                                onBack: () {
                                  _setSelectedIndex(0);
                                },
                              )
                            : const SizedBox.shrink(),
                        _shotsMounted
                            ? ShotsScreen(
                                isInShell: true,
                                isActive: _selectedIndex == 2,
                                activationToken: _tabActivationToken,
                                onStoryTap: (_) {},
                              )
                            : const SizedBox.shrink(),
                      ],
                    ),
                  ),
                  if (!isShotsTab)
                    Positioned.fill(
                      child: ValueListenableBuilder<bool>(
                        valueListenable: _productDetailsVisible,
                        builder:
                            (BuildContext context, bool visible, Widget? child) {
                          if (visible) return const SizedBox.shrink();
                          return Stack(
                            fit: StackFit.expand,
                            children: [
                              // Only the floating cart's vertical position
                              // follows the nav animation. The nav bar itself
                              // is moved by the SlideTransition below, which
                              // does not rebuild its child per frame.
                              AnimatedBuilder(
                                animation: _bottomNavAnim,
                                builder: (context, child) {
                                  final double cartBottom =
                                      bottomInset +
                                      8 +
                                      (navTotalHeight * _bottomNavAnim.value);
                                  return ProductFloatingCart(
                                    bottomOffset: cartBottom,
                                    onTap: () {
                                      if (!mounted || _openingCart) {
                                        return;
                                      }
                                      _openingCart = true;
                                      _productDetailsVisible.value = true;
                                      openCartScreen<void>(
                                        context,
                                      ).whenComplete(() {
                                        if (!mounted) return;
                                        _openingCart = false;
                                        _productDetailsVisible.value = false;
                                      });
                                    },
                                  );
                                },
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: SlideTransition(
                                  position: _bottomNavSlide,
                                  child: ShopBottomNavBar(
                                    currentIndex: _selectedIndex,
                                    onTabChanged: _onTabChanged,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                ],
              ),
             ),
            ),
           ),
          ),
        ),
      );
  }
}

