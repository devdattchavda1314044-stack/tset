import 'package:flutter/material.dart';

import 'product_details_visibility.dart';
import 'Shop/cart/cart_controller.dart';
import 'Shop/cart/cart_scope.dart';
import 'Shop/cart/cart_screen.dart';
import 'Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'Shop/widgets/floating_view_cart/floating_view_cart.dart';
import 'Shop/screen.dart';
import 'Shop/category/category_screen.dart';
import 'Shop/shots/shots_screen.dart';
import 'Offer/offer_screen.dart';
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
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final ValueNotifier<bool> _productDetailsVisible = ValueNotifier<bool>(false);
  final CartController _cartController = CartController();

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
    _productDetailsVisible.dispose();
    _cartController.dispose();
    super.dispose();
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

    setState(() {
      _selectedIndex = index;
    });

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
              setState(() {
                _selectedIndex = 0;
              });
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
              setState(() {
                _selectedIndex = 0;
              });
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
          setState(() {
            _selectedIndex = 0;
          });
          _showBottomNav();
          return;
        }

        if (_selectedIndex == 4) {
          setState(() {
            _selectedIndex = 0;
          });
          return;
        }

        // `maybePop`, not `canPop` then `pop`: a screen that is the first route
        // cannot be popped, but still has to hear Back (the Shop screen leaves
        // a category tab on it), and a pushed route may refuse.
        await _navigatorKey.currentState?.maybePop();
      },
      child: CartScope(
        controller: _cartController,
        child: ProductDetailsVisibility(
          controller: _productDetailsVisible,
          child: BottomNavVisibility(
            show: _showBottomNav,
            hide: _hideBottomNav,
            child: Scaffold(
            backgroundColor:
                isShotsTab ? const Color(0xFF000000) : Colors.white,
            body: Stack(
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
                            builder: (BuildContext context) =>
                                const ShopScreen(isInShell: true),
                            settings: settings,
                          );
                        },
                      ),
                      StartupScreen(
                        isInShell: true,
                        onBack: () {
                          setState(() {
                            _selectedIndex = 0;
                          });
                        },
                      ),
                      ShotsScreen(
                        isInShell: true,
                        isActive: _selectedIndex == 2,
                        onStoryTap: (_) {},
                      ),
                    ],
                  ),
                ),
                if (!isShotsTab)
                  ValueListenableBuilder<bool>(
                    valueListenable: _productDetailsVisible,
                    builder:
                        (BuildContext context, bool visible, Widget? child) {
                      if (visible) return const SizedBox.shrink();
                      return AnimatedBuilder(
                        animation: Listenable.merge(<Listenable>[
                          _bottomNavAnim,
                          _cartController,
                        ]),
                        builder: (context, child) {
                          final double progress = _bottomNavAnim.value;
                          final double cartBottom =
                              bottomInset + 8 + (navTotalHeight * progress);
                          final bool showCart = !_cartController.isCartEmpty;
                          return Stack(
                            children: [
                              if (showCart)
                                Positioned(
                                  bottom: cartBottom,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: FloatingViewCart(
                                      subtitle: _cartController.itemCountLabel,
                                      thumbnailAsset: _cartController
                                              .latestThumbnailAsset ??
                                          'assets/shop/product_list/products/product_1.png',
                                      onTap: () {
                                        final NavigatorState? nav =
                                            _navigatorKey.currentState;
                                        if (nav != null) {
                                          _productDetailsVisible.value = true;
                                          nav
                                              .push(
                                                MaterialPageRoute<void>(
                                                  builder: (_) => CartScreen(
                                                    controller: _cartController,
                                                  ),
                                                ),
                                              )
                                              .then((_) {
                                                _productDetailsVisible.value =
                                                    false;
                                              });
                                        }
                                      },
                                    ),
                                  ),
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
                      );
                    },
                  ),
              ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
