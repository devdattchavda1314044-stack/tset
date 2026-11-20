import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Figma: `bottom_nav_bar` → Page 1 → `Bottom navigation` (node 2:2).
///
/// Every dimension below is copied 1:1 from the Figma source frame
/// (`Navigation tabs`, node 2:3, 1080×168 px) and converted at runtime with
/// `scale = MediaQuery.size.width / 1080`, so the bar is resolution
/// independent. On the verified reference device (SM-A736B, DPR 2.7,
/// logical width 400 dp) the tabs row is 62.222 dp and the total white
/// background is 77.407 dp including the 15.185 dp gesture-nav inset
/// (handled by [SafeArea] below).
///
/// The app is edge-to-edge (`android:windowFullscreen=true`), so Scaffold
/// does not pad [Scaffold.bottomNavigationBar] automatically: this widget
/// renders its white background through the system gesture region and keeps
/// the interactive content above it via its own [SafeArea].
class ShopBottomNavBar extends StatefulWidget {
  const ShopBottomNavBar({super.key, this.onTabChanged, this.currentIndex = 0});

  /// Optional hook for wiring destinations later. The project has no
  /// navigation routes for the four tabs yet, so selection is visual-only
  /// until destinations exist.
  final ValueChanged<int>? onTabChanged;

  /// The currently active tab index (0 = Home, 1 = Category, 2 = Shots,
  /// 3 = Offers, 4 = Startup).
  final int currentIndex;

  @override
  State<ShopBottomNavBar> createState() => _ShopBottomNavBarState();
}

class _ShopBottomNavBarState extends State<ShopBottomNavBar> {
  /// The Figma design shows the Home tab as selected (node 2:6).
  late int _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentIndex;
  }

  @override
  void didUpdateWidget(ShopBottomNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_selected != widget.currentIndex) {
      _selected = widget.currentIndex;
    }
  }

  static const String _assetHome =
      'assets/shop/bottom_nav_bar/bottom_nav_home.svg';
  static const String _assetOrderAgain =
      'assets/shop/bottom_nav_bar/bottom_nav_order_again.svg';
  static const String _assetPrinter =
      'assets/shop/bottom_nav_bar/bottom_nav_printer.svg';
  static const String _assetStartup =
      'assets/shop/bottom_nav_bar/bottom_nav_startup.svg';
  static const Color _activeYellow = Color(0xFFF9CA46);

  // Exact Figma colors (section 9).
  static const Color _white = Color(0xFFFFFFFF);
  static const Color _dividerColor = Color(0xFFF5F5F5);
  static const Color _activeLabelColor = Color(0xFF363636);
  static const Color _inactiveLabelColor = Color(0xFF5A6374);
  static const Color _indicatorColor = Color(0xFF363636);
  static const Color _zomatoRed = Color(0xFFE23644);

  // Figma px geometry (nodes 2:3, 2:5, 2:6, 2:35..2:38).
  static const double _figmaTabsWidth = 1080;
  static const double _figmaTabsHeight = 168;
  static const double _figmaDividerY = 3;
  static const double _figmaDividerH = 5;
  static const double _figmaIndicatorY = 8;
  static const double _figmaIndicatorW = 98;
  static const double _figmaIndicatorH = 8;
  static const double _figmaIndicatorRadius = 6; // bottom corners only
  static const double _figmaCellW = 176;
  static const double _figmaCellH = 139;
  static const double _figmaCellY = 18;
  static const double _figmaLabelY = 96;
  static const double _figmaLabelH = 40;
  static const double _figmaFontSize = 31;
  static const double _figmaZomatoX = 884;
  static const double _figmaZomatoY = 40;
  static const double _figmaZomatoW = 196;
  static const double _figmaZomatoH = 103;
  static const double _figmaZomatoRadius = 26; // top-left corner only
  static const double _figmaWordmarkY = 32;
  static const double _figmaWordmarkH = 40;

  /// Per-tab data: icon dimensions inside the cell and label letter spacing.
  /// `iconAsset == null` marks the Category icon, which is drawn with four
  /// circles.
  static const List<
    ({
      String label,
      String? iconAsset,
      double iconY,
      double iconW,
      double iconH,
      double letterSpacing,
    })
  >
  _tabs = [
    (
      label: 'Home',
      iconAsset: _assetHome,
      iconY: 21,
      iconW: 50,
      iconH: 54,
      letterSpacing: 0,
    ),
    (
      label: 'Category',
      iconAsset: null,
      iconY: 22,
      iconW: 52,
      iconH: 52,
      letterSpacing: -0.5,
    ),
    (
      label: 'Shots',
      iconAsset: _assetPrinter,
      iconY: 22,
      iconW: 60,
      iconH: 53,
      letterSpacing: 0,
    ),
    (
      label: 'Offers',
      iconAsset: _assetOrderAgain,
      iconY: 22,
      iconW: 48,
      iconH: 53,
      letterSpacing: 0.3,
    ),
    (
      label: 'Startup',
      iconAsset: _assetStartup,
      iconY: 22,
      iconW: 49,
      iconH: 53,
      letterSpacing: 0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    final double s = mq.size.width / _figmaTabsWidth;

    return MediaQuery(
      // Pixel parity: the Figma labels define exact sizes and positions, so
      // the device text scaler (0.9 on the reference device) is disabled for
      // this bar only. The rest of the app keeps accessibility scaling.
      data: mq.copyWith(textScaler: TextScaler.noScaling),
      child: ColoredBox(
        // White background extends through the bottom gesture region
        // (edge-to-edge window) to the physical screen bottom.
        color: _white,
        child: SafeArea(
          top: false,
          child: SizedBox(
            width: double.infinity,
            height: _figmaTabsHeight * s,
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                _buildDivider(s),
                _buildIndicator(s),
                for (int i = 0; i < _tabs.length; i++) _buildTab(i, s),
                _buildZomatoButton(s),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// `Top divider` (node 2:5): 1080×5 at y3, #F5F5F5.
  Widget _buildDivider(double s) {
    return Positioned(
      left: 0,
      right: 0,
      top: _figmaDividerY * s,
      height: _figmaDividerH * s,
      child: const ColoredBox(color: _dividerColor),
    );
  }

  /// `Home selected indicator` (node 2:6): 122×8 at y8, #363636, bottom
  /// corners rounded 6. Centered under the selected 220 px cell
  /// (cell centers at 110 / 330 / 550 / 770 → left = 49 / 269 / 489 / 709).
  Widget _buildIndicator(double s) {
    final double left =
        (_figmaCellW * _selected + _figmaCellW / 2 - _figmaIndicatorW / 2) * s;
    return Positioned(
      left: left,
      top: _figmaIndicatorY * s,
      width: _figmaIndicatorW * s,
      height: _figmaIndicatorH * s,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: _indicatorColor,
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(_figmaIndicatorRadius * s),
          ),
        ),
      ),
    );
  }

  /// Tab cell: 176×139 at y18, icon horizontally centered in cell,
  /// Poppins 31/40 label at y96, horizontally centered.
  Widget _buildTab(int index, double s) {
    final ({
      String label,
      String? iconAsset,
      double iconY,
      double iconW,
      double iconH,
      double letterSpacing,
    })
    tab = _tabs[index];
    final bool active = index == _selected;
    final double iconLeft = (_figmaCellW - tab.iconW) / 2;
    return Positioned(
      left: (_figmaCellW * index) * s,
      top: _figmaCellY * s,
      width: _figmaCellW * s,
      height: _figmaCellH * s,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (_selected != index) {
            setState(() => _selected = index);
          }
          widget.onTabChanged?.call(index);
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned(
              left: iconLeft * s,
              top: tab.iconY * s,
              width: tab.iconW * s,
              height: tab.iconH * s,
              child: tab.iconAsset != null
                  ? SvgPicture.asset(
                      tab.iconAsset!,
                      fit: BoxFit.contain,
                      colorMapper: _ActiveIconColorMapper(
                        active: active,
                        activeYellow: _activeYellow,
                      ),
                    )
                  : CustomPaint(
                      painter: _CategoriesIconPainter(scale: s, active: active),
                    ),
            ),
            Positioned(
              left: 0,
              top: _figmaLabelY * s,
              width: _figmaCellW * s,
              height: _figmaLabelH * s,
              child: Center(
                child: Text(
                  tab.label,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: _figmaFontSize * s,
                    height: _figmaLabelH / _figmaFontSize,
                    fontWeight: FontWeight.w400,
                    color: active ? _activeLabelColor : _inactiveLabelColor,
                    letterSpacing: tab.letterSpacing * s,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// `Zomato button` (node 2:35): 196×103 at (884,40), #E23644, top-left
  /// radius 26, flush with the right edge of the 1080 px tabs frame.
  /// The wordmark PNG is an opaque crop with the red background baked in —
  /// it must not be tinted and must sit on the exact same red fill.
  Widget _buildZomatoButton(double s) {
    return Positioned(
      left: _figmaZomatoX * s,
      top: _figmaZomatoY * s,
      width: _figmaZomatoW * s,
      height: _figmaZomatoH * s,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        // Visual-only: the Figma file defines no destination URL, so no
        // navigation is triggered here. Wire [onTap] once a URL is confirmed.
        onTap: () {},
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: _zomatoRed,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(_figmaZomatoRadius * s),
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Positioned(
                left: 0,
                right: 0,
                top: _figmaWordmarkY * s,
                height: _figmaWordmarkH * s,
                child: Center(
                  child: Text(
                    'Services',
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Poppins',
                      fontSize: 34 * s,
                      fontWeight: FontWeight.w600,
                    ),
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

/// Node 2:24 `Categories icon`: four circles at (2,2) / (29,2) /
/// (2,29) / (29,29), diameter 21. Top-left and bottom-right are #FFFFFF,
/// top-right and bottom-left are #E9EAE7, stroke #40433F, 3.0 px, centered on
/// the circle path.
class _ActiveIconColorMapper extends ColorMapper {
  const _ActiveIconColorMapper({
    required this.active,
    required this.activeYellow,
  });

  final bool active;
  final Color activeYellow;

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) {
    if (!active) {
      if (color == const Color(0xFFF9CA46)) {
        return const Color(0xFFE9EAE7);
      }
      return color;
    }
    if (color == const Color(0xFFF9CA46) ||
        color == const Color(0xFFE9EAE7) ||
        color == const Color(0xFFDEDFDB) ||
        color == Colors.white) {
      return activeYellow;
    }
    return color;
  }
}

class _CategoriesIconPainter extends CustomPainter {
  const _CategoriesIconPainter({required this.scale, required this.active});

  final double scale;
  final bool active;

  static const double _diameter = 21;
  static const double _strokeWidth = 3.0;
  static const Color _strokeColor = Color(0xFF40433F);
  static const Color _whiteFill = Color(0xFFFFFFFF);
  static const Color _creamFill = Color(0xFFE9EAE7);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint fill = Paint()..style = PaintingStyle.fill;
    final Paint stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _strokeWidth * scale
      ..color = _strokeColor;

    final List<({Offset at, Color color})> circles =
        <({Offset at, Color color})>[
          (
            at: const Offset(2, 2),
            color: active ? const Color(0xFFF9CA46) : _whiteFill,
          ),
          (
            at: const Offset(29, 2),
            color: active ? const Color(0xFFF9CA46) : _creamFill,
          ),
          (
            at: const Offset(2, 29),
            color: active ? const Color(0xFFF9CA46) : _creamFill,
          ),
          (
            at: const Offset(29, 29),
            color: active ? const Color(0xFFF9CA46) : _whiteFill,
          ),
        ];

    for (final ({Offset at, Color color}) circle in circles) {
      final Offset center = Offset(
        (circle.at.dx + _diameter / 2) * scale,
        (circle.at.dy + _diameter / 2) * scale,
      );
      fill.color = circle.color;
      canvas.drawCircle(center, (_diameter / 2) * scale, fill);
      canvas.drawCircle(center, (_diameter / 2) * scale, stroke);
    }
  }

  @override
  bool shouldRepaint(_CategoriesIconPainter oldDelegate) =>
      oldDelegate.scale != scale || oldDelegate.active != active;
}
