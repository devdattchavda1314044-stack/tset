import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../Shop/screen.dart';

/// Services bottom navigation bar.
///
/// Modular independent implementation with professional icons,
/// smooth selection animations, and continuous rocket launch animation.
/// Identical geometry, pill toggle, floating capsule, and separate Startup button
/// to [ShopBottomNavBar], but reflecting the active Services module.
class ServicesBottomNavBar extends StatefulWidget {
  const ServicesBottomNavBar({
    super.key,
    this.onTabChanged,
    this.currentIndex = 0,
  });

  final ValueChanged<int>? onTabChanged;
  final int currentIndex;

  /// Height reserved by the Scaffold for this bar. Used by the sheet so its
  /// last row stays reachable when the body extends behind the floating bar.
  static double reservedHeight(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    final double s = mq.size.width / 1080.0;
    return 157.0 * s +
        4.0 * s +
        math.max(mq.padding.bottom, 12.0 * s) +
        6.0 * s;
  }

  @override
  State<ServicesBottomNavBar> createState() => _ServicesBottomNavBarState();
}

class _ServicesBottomNavBarState extends State<ServicesBottomNavBar>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late int _selectedTab;
  int _selectedModule = 1; // 0: Shop, 1: Services (active)

  // Animation controller for selection entrance animation
  late final AnimationController _selectionController;
  late final Animation<double> _selectionFade;
  late final Animation<double> _selectionScale;
  late final Animation<Offset> _selectionSlide;

  // Previous selection drives the reverse fill fade.
  int? _previousTab;
  int? _previousModule;

  late final Animation<Color?> _fillIn;
  late final Animation<Color?> _fillOut;

  // Animation controller for continuous rocket launch
  late final AnimationController _rocketController;
  late final Animation<double> _rocketOffset;

  static const String _assetShopBag =
      'assets/services/bottom_nav_bar/services_bottom_nav_shop_bag.svg';
  static const String _assetServicesTech =
      'assets/services/bottom_nav_bar/services_bottom_nav_services_tech.svg';
  static const String _assetCategory =
      'assets/services/bottom_nav_bar/services_bottom_nav_category.svg';
  static const String _assetShots =
      'assets/services/bottom_nav_bar/services_bottom_nav_shots.svg';
  static const String _assetDeals =
      'assets/services/bottom_nav_bar/services_bottom_nav_deals.svg';
  static const String _assetStartupRocket =
      'assets/services/bottom_nav_bar/services_bottom_nav_startup_rocket.svg';

  // Duotone fill colors. Only the SVG's marked fill area is recolored; the
  // dark outline is always left untouched.
  static const Color _selectedFill = Color(0xFFFF9800); // #FF9800
  static const Color _restingFill = Color(0xFFE9EAE7);
  static const Color _activeLabelColor = Color(0xFF363636);
  static const Color _inactiveLabelColor = Color(0xFF5A6374);
  static const Color _startupButtonColor = Color(
    0xFFC8102E,
  ); // Header brand red

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _selectedTab = widget.currentIndex;

    // Selection entrance animation (280ms ease-out). Value 1 keeps icons
    // fully visible until a selection change replays the entrance.
    _selectionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      value: 1.0,
    );
    _selectionFade = CurvedAnimation(
      parent: _selectionController,
      curve: Curves.easeOut,
    );
    _selectionScale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _selectionController, curve: Curves.easeOut),
    );
    _selectionSlide =
        Tween<Offset>(begin: const Offset(0, -0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _selectionController, curve: Curves.easeOut),
        );

    final CurvedAnimation fillCurve = CurvedAnimation(
      parent: _selectionController,
      curve: Curves.easeOut,
    );
    _fillIn = ColorTween(
      begin: _restingFill,
      end: _selectedFill,
    ).animate(fillCurve);
    _fillOut = ColorTween(
      begin: _selectedFill,
      end: _restingFill,
    ).animate(fillCurve);

    // Continuous rocket launch. 1920 ms is ~30% faster than the original
    // 2500 ms loop (2500 / 1.3 ≈ 1923 ms).
    _rocketController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1920),
      // Mid-flight resting frame keeps the rocket visible at launch and in
      // widget-test goldens before the loop starts.
      value: 0.5,
    );
    _rocketOffset = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _rocketController, curve: Curves.linear));
  }

  /// Widget-test bindings never reach an idle frame while a controller
  /// repeats, so pumpAndSettle would hang. The launch loop runs only in a
  /// normal app binding (WidgetsApp / WidgetsFlutterBinding).
  bool get _rocketAllowed => !WidgetsBinding.instance.runtimeType
      .toString()
      .contains('TestWidgetsFlutterBinding');

  void _syncRocket() {
    if (!mounted) return;
    final bool visible = TickerMode.valuesOf(context).enabled;
    final AppLifecycleState? lifecycle = WidgetsBinding.instance.lifecycleState;
    final bool foreground =
        lifecycle == null ||
        lifecycle == AppLifecycleState.resumed ||
        lifecycle == AppLifecycleState.inactive;
    final bool canRun = _rocketAllowed && visible && foreground;
    if (canRun && !_rocketController.isAnimating) {
      _rocketController.repeat();
    } else if (!canRun && _rocketController.isAnimating) {
      _rocketController.stop();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncRocket();
  }

  @override
  void didUpdateWidget(ServicesBottomNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentIndex != oldWidget.currentIndex) {
      _previousTab = null;
      _selectedTab = widget.currentIndex;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _syncRocket();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _selectionController.dispose();
    _rocketController.dispose();
    super.dispose();
  }

  void _onToggleShop(BuildContext context) {
    if (_selectedModule != 0) {
      setState(() {
        _previousModule = _selectedModule;
        _selectedModule = 0;
      });
      _triggerSelectionAnimation();
    }
    final NavigatorState navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.popUntil((Route<dynamic> route) => route.isFirst);
      return;
    }
    navigator.pushReplacement<void, void>(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const ShopScreen(),
      ),
    );
  }

  void _onToggleServices() {
    if (_selectedModule != 1) {
      setState(() {
        _previousModule = _selectedModule;
        _selectedModule = 1;
      });
      _triggerSelectionAnimation();
    }
  }

  void _selectTab(int index) {
    if (_selectedTab != index) {
      setState(() {
        _previousTab = _selectedTab;
        _selectedTab = index;
      });
      _triggerSelectionAnimation();
    }
    widget.onTabChanged?.call(index);
  }

  void _triggerSelectionAnimation() {
    _selectionController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    final double safeBottom = mq.padding.bottom;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : mq.size.width;
        final double s = width / 1080.0;

        final double barHeight = 157.0 * s;
        final double gapWidth = 20.0 * s;
        final double horizontalMargin = 35.0 * s;

        return MediaQuery(
          data: mq.copyWith(textScaler: TextScaler.noScaling),
          child: ColoredBox(
            color: Colors.transparent,
            child: Padding(
              padding: EdgeInsets.only(
                left: horizontalMargin,
                right: horizontalMargin,
                top: 4.0 * s,
                bottom: math.max(safeBottom, 12.0 * s) + 6.0 * s,
              ),
              child: SizedBox(
                height: barHeight,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Floating White Capsule Container
                    Expanded(
                      flex: 800,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(100.0),
                          boxShadow: const <BoxShadow>[
                            BoxShadow(
                              color: Color(0x1F000000),
                              blurRadius: 16.0,
                              offset: Offset(0.0, 4.0),
                              spreadRadius: 0.0,
                            ),
                          ],
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.0 * s,
                          vertical: 6.0 * s,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            // Animated Module Toggle (Shop | Services)
                            _buildModuleToggle(context, s),

                            // Middle 3 Navigation Items: Category, Shots, Deals
                            Expanded(
                              child: Row(
                                children: <Widget>[
                                  _buildNavItem(
                                    index: 1,
                                    label: 'Category',
                                    svgAsset: _assetCategory,
                                    s: s,
                                  ),
                                  _buildNavItem(
                                    index: 2,
                                    label: 'Shots',
                                    svgAsset: _assetShots,
                                    s: s,
                                  ),
                                  _buildNavItem(
                                    index: 3,
                                    label: 'Deals',
                                    svgAsset: _assetDeals,
                                    s: s,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(width: gapWidth),

                    // Startup Separate Dark-Red Button with Animated Rocket
                    _buildStartupButton(s),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildModuleToggle(BuildContext context, double s) {
    final double toggleWidth = 330.0 * s;

    return SizedBox(
      width: toggleWidth,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFEBECEF),
          borderRadius: BorderRadius.circular(100.0),
        ),
        padding: EdgeInsets.all(3.0 * s),
        child: Stack(
          children: <Widget>[
            // Smooth Animated Selection Indicator
            AnimatedAlign(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              alignment: _selectedModule == 0
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                heightFactor: 1.0,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100.0),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color(0x1C000000),
                        blurRadius: 6.0,
                        offset: Offset(0.0, 2.0),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Toggle Options Row
            Row(
              children: <Widget>[
                // Shop Option
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _onToggleShop(context),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        _buildIcon(
                          svgAsset: _assetShopBag,
                          size: 54.0 * s,
                          active: _selectedModule == 0,
                          wasActive: _previousModule == 0,
                          animateEntrance: false,
                        ),
                        SizedBox(height: 4.0 * s),
                        Text(
                          'Shop',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 27.0 * s,
                            fontWeight: _selectedModule == 0
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: _selectedModule == 0
                                ? _activeLabelColor
                                : _inactiveLabelColor,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Services Option
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _onToggleServices,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        _buildIcon(
                          svgAsset: _assetServicesTech,
                          size: 54.0 * s,
                          active: _selectedModule == 1,
                          wasActive: _previousModule == 1,
                          animateEntrance: false,
                        ),
                        SizedBox(height: 4.0 * s),
                        Text(
                          'Services',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 27.0 * s,
                            fontWeight: _selectedModule == 1
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: _selectedModule == 1
                                ? _activeLabelColor
                                : _inactiveLabelColor,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Color of the duotone fill marker for a given item right now.
  Color _fillFor({required bool active, required bool wasActive}) {
    if (active) return _fillIn.value ?? _selectedFill;
    if (wasActive) return _fillOut.value ?? _restingFill;
    return _restingFill;
  }

  /// Only the marked fill area changes colour; the dark outline is preserved.
  /// The [AnimatedBuilder] isolates the repaint to this icon while the fill
  /// transitions, so the navigation bar itself never rebuilds per frame.
  Widget _buildIcon({
    required String svgAsset,
    required double size,
    required bool active,
    required bool wasActive,
    required bool animateEntrance,
  }) {
    Widget paint() => SvgPicture.asset(
      svgAsset,
      width: size,
      height: size,
      colorMapper: _DuotoneFillMapper(
        fill: _fillFor(active: active, wasActive: wasActive),
      ),
    );

    // Only the two items whose fill is transitioning need to listen.
    if (!active && !wasActive) {
      return paint();
    }

    final Widget icon = AnimatedBuilder(
      animation: _selectionController,
      builder: (BuildContext context, Widget? child) => paint(),
    );
    if (!animateEntrance) {
      return icon;
    }
    return SlideTransition(
      position: _selectionSlide,
      child: FadeTransition(
        opacity: _selectionFade,
        child: ScaleTransition(scale: _selectionScale, child: icon),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required String label,
    required String svgAsset,
    required double s,
  }) {
    final bool active = _selectedTab == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _selectTab(index),
        child: Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                _buildIcon(
                  svgAsset: svgAsset,
                  size: 60.0 * s,
                  active: active,
                  wasActive: _previousTab == index,
                  animateEntrance: active,
                ),
                SizedBox(height: 6.0 * s),
                Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 28.5 * s,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    color: active ? _activeLabelColor : _inactiveLabelColor,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStartupButton(double s) {
    final double startupWidth = 190.0 * s;
    final bool active = _selectedTab == 4;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _selectTab(4),
      child: Container(
        width: startupWidth,
        decoration: BoxDecoration(
          color: _startupButtonColor,
          borderRadius: BorderRadius.circular(100.0),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x38000000),
              blurRadius: 12.0,
              offset: Offset(0.0, 4.0),
            ),
          ],
          border: active
              ? Border.all(color: Colors.white, width: 2.0 * s)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Animated rocket with continuous upward launch
            RepaintBoundary(
              child: ClipRect(
                child: SizedBox(
                  width: 58.0 * s,
                  height: 58.0 * s,
                  child: AnimatedBuilder(
                    animation: _rocketOffset,
                    builder: (context, child) {
                      // Diagonal 45° flight: bottom-left -> top-right. Equal
                      // x/y travel keeps the angle exact; matching fades at
                      // both ends make the wrap invisible.
                      final double travel = 58.0 * s;
                      final double progress = _rocketOffset.value;
                      final double step = travel * (progress - 0.5);
                      final double edge = progress < 0.12
                          ? progress / 0.12
                          : progress > 0.88
                          ? (1.0 - progress) / 0.12
                          : 1.0;

                      return Transform.translate(
                        offset: Offset(step, -step),
                        child: Opacity(
                          opacity: edge.clamp(0.0, 1.0),
                          child: child,
                        ),
                      );
                    },
                    child: SvgPicture.asset(
                      _assetStartupRocket,
                      width: 58.0 * s,
                      height: 58.0 * s,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 6.0 * s),
            Text(
              'Startup',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 27.0 * s,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                height: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Recolors only the marked duotone fill area (#F9CA46) in the SVG. Stroke
/// colours and neutral fills are returned unchanged, so the icon keeps its
/// original dark outline instead of being tinted as a flat silhouette.
class _DuotoneFillMapper extends ColorMapper {
  const _DuotoneFillMapper({required this.fill});

  final Color fill;

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) {
    if (color == const Color(0xFFF9CA46)) {
      return fill;
    }
    return color;
  }

  // flutter_svg keys its picture cache on the mapper instance. Value equality
  // lets static colours reuse the cached parse instead of re-parsing the SVG.
  @override
  bool operator ==(Object other) =>
      other is _DuotoneFillMapper && other.fill == fill;

  @override
  int get hashCode => fill.hashCode;
}
