import 'package:flutter/material.dart';

import '../../app_shell.dart';
import '../cart_state/cart_controller.dart';
import '../cart_state/cart_scope.dart';
import '../seller_profile/seller_profile_screen.dart';
import 'tabs/product_policy_tab.dart';
import 'tabs/product_review_tab.dart';
import 'tabs/product_seller_info_tab.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({
    super.key,
    required this.scale,
    this.product,
    this.productName,
    this.description,
    this.specifications,
    this.isTrending,
    this.sellerName,
    this.shopName,
    this.sellerPhone,
    this.sellerWhatsapp,
    this.sellerAddress,
  });

  final double scale;
  final Object? product;
  final String? productName;
  final String? description;
  final Map<String, String>? specifications;
  final bool? isTrending;
  final String? sellerName;
  final String? shopName;
  final String? sellerPhone;
  final String? sellerWhatsapp;
  final String? sellerAddress;

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails>
    with SingleTickerProviderStateMixin {
  bool _isDescriptionExpanded = false;
  bool _openingSellerProfile = false;
  late final TabController _tabController = TabController(
    length: 3,
    vsync: this,
  );
  int _selectedTabIndex = 0;

  static const Color _cardFill = Color(0xFFFFFFFF);
  static const double _cardRadius = 35.47;
  static const Color _bgColor = Color(0xFFF5F5FA);

  static const Color _deliveryTimeColor = Color(0xFF566079);
  static const Color _productNameColor = Color(0xFF333333);
  static const Color _dividerColor = Color(0xFFE8E9EF);
  static const Color _stockStroke = Color(0xFF7A8091);
  static const Color _stockFill = Color(0xFF7A8091);
  static const Color _popularityBadgeFill = Color(0xFF448BFF);
  static const Color _priceDropColor = Color(0xFF1467FF);
  static const Color _sellerDivider = Color(0xFFF0F1F5);
  static const Color _ticketNotchFill = Color(0xFFF5F5FA);
  static const Color _sellerStroke = Color(0xFFE5E8F0);
  static const Color _sellerNameColor = Color(0xFF333333);
  static const Color _mutedColor = Color(0xFF566079);
  static const Color _sellerBrandColor = Color(0xFFE30A1A);
  static const Color _chevronStroke = Color(0xFF566079);

  // Design Number 2 Accent Colors
  static const Color _accentPurple = Color(0xFF6C38CC);
  static const Color _activeTabTextColor = Color(0xFF1E2026);
  static const Color _inactiveTabTextColor = Color(0xFF7A8091);
  static const Color _tabDividerColor = Color(0xFFE8E9EF);

  double s(double v) => v * widget.scale;

  @override
  void initState() {
    super.initState();
    _tabController.addListener(_handleTabChange);
  }

  void _handleTabChange() {
    if (_tabController.indexIsChanging ||
        _tabController.index != _selectedTabIndex) {
      setState(() {
        _selectedTabIndex = _tabController.index;
      });
    }
  }

  Future<void> _openSellerProfile() async {
    if (_openingSellerProfile) return;
    _openingSellerProfile = true;
    final BottomNavVisibility? bottomNav = BottomNavVisibility.maybeOf(context);
    final CartController? cartController = CartScope.read(context);
    bottomNav?.hide();
    try {
      await Navigator.of(context, rootNavigator: true).push<void>(
        MaterialPageRoute<void>(
          fullscreenDialog: true,
          builder: (_) {
            Widget screen = const SellerProfileScreen();
            if (cartController != null) {
              screen = CartScope(controller: cartController, child: screen);
            }
            return screen;
          },
        ),
      );
    } finally {
      if (mounted) {
        bottomNav?.show();
      }
      _openingSellerProfile = false;
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _tabController.dispose();
    super.dispose();
  }

  bool _isProductTrending() {
    if (widget.isTrending != null) {
      return widget.isTrending!;
    }
    if (widget.product != null) {
      try {
        final dynamic dynP = widget.product;
        if (dynP.productBadgeText == 'Trending' || dynP.isTrending == true) {
          return true;
        }
      } catch (_) {}
      return false;
    }
    return true;
  }

  String _getResolvedProductName() {
    if (widget.productName != null && widget.productName!.isNotEmpty) {
      return widget.productName!;
    }
    if (widget.product != null) {
      try {
        final dynamic dynP = widget.product;
        if (dynP.name is String && (dynP.name as String).isNotEmpty) {
          return dynP.name as String;
        }
      } catch (_) {}
    }
    return 'Yellow Halloween Jack-o\'-Lantern LED\nTrick Toy - Parax';
  }

  String _getResolvedDescription() {
    if (widget.description != null) {
      return widget.description!;
    }
    if (widget.product != null) {
      try {
        final dynamic dynP = widget.product;
        if (dynP.description is String &&
            (dynP.description as String).isNotEmpty) {
          return dynP.description as String;
        }
      } catch (_) {}
      return '';
    }
    return 'Spooky and fun LED Jack-o\'-Lantern trick toy by Parax. Perfect for Halloween decoration, trick-or-treating, and themed parties with a warm glowing light effect.';
  }

  Map<String, String> _getResolvedSpecs() {
    if (widget.specifications != null) {
      return widget.specifications!;
    }
    if (widget.product != null) {
      final specs = <String, String>{};
      try {
        final dynamic dynP = widget.product;
        if (dynP.packQuantity is String &&
            (dynP.packQuantity as String).isNotEmpty) {
          specs['Pack Quantity'] = dynP.packQuantity as String;
        } else if (dynP.quantity is String &&
            (dynP.quantity as String).isNotEmpty) {
          specs['Quantity'] = dynP.quantity as String;
        }
        if (dynP.deliveryTime is String &&
            (dynP.deliveryTime as String).isNotEmpty) {
          specs['Delivery Time'] = dynP.deliveryTime as String;
        } else if (dynP.delivery is String &&
            (dynP.delivery as String).isNotEmpty) {
          specs['Delivery'] = dynP.delivery as String;
        }
        if (dynP.stockLeft is String && (dynP.stockLeft as String).isNotEmpty) {
          specs['Stock'] = dynP.stockLeft as String;
        } else if (dynP.lowStock is String &&
            (dynP.lowStock as String).isNotEmpty) {
          specs['Stock'] = dynP.lowStock as String;
        }
        if (dynP.ratingCount is String &&
            (dynP.ratingCount as String).isNotEmpty) {
          specs['Rating'] =
              '${dynP.rating ?? 5.0} (${dynP.ratingCount} reviews)';
        }
        if (dynP.optionsText is String &&
            (dynP.optionsText as String).isNotEmpty) {
          specs['Options'] = dynP.optionsText as String;
        }
      } catch (_) {}
      return specs;
    }
    return {
      'Brand': 'Parax',
      'No. of bulbs': '1',
      'Power Source': 'Button Cell',
      'Base Type': 'PVC',
      'Lighting': 'Warm White LED',
      'Usage': 'Halloween Trick & Treat / Party',
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _bgColor,
      width: s(1080),
      child: Column(
        children: [
          _buildSummaryCard(),
          SizedBox(height: s(31.53)),
          _buildTabsCard(),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      width: s(1012.99),
      decoration: BoxDecoration(
        color: _cardFill,
        borderRadius: BorderRadius.circular(s(_cardRadius)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTrendingHighlight(),
          _buildProductName(),
          _buildPackSizeRow(),
          _buildPriceSection(),
          _buildPriceDropLabel(),
          _buildSellerDivider(),
          _buildSellerSection(),
          _buildSellerDivider(),
          _buildDescriptionSection(),
        ],
      ),
    );
  }

  Widget _buildTabsCard() {
    return Container(
      width: s(1012.99),
      decoration: BoxDecoration(
        color: _cardFill,
        borderRadius: BorderRadius.circular(s(_cardRadius)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTabBar(),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            switchInCurve: Curves.easeInOutCubic,
            switchOutCurve: Curves.easeInOutCubic,
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(opacity: animation, child: child);
            },
            child: Container(
              key: ValueKey<int>(_selectedTabIndex),
              color: Colors.white,
              child: _buildSelectedTabContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        indicatorSize:
            TabBarIndicatorSize.tab, // FULL width of the selected tab
        indicatorWeight: s(9.0), // ~3.5dp thick purple underline
        indicatorColor: _accentPurple,
        labelColor: _activeTabTextColor,
        unselectedLabelColor: _inactiveTabTextColor,
        labelStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: s(46.0), // ~17-18sp
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: s(46.0), // ~17-18sp
          fontWeight: FontWeight.w500,
        ),
        dividerColor: _tabDividerColor,
        dividerHeight: s(2.0),
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        tabs: [
          Tab(
            height: s(116.0),
            child: Center(child: Text('Review')),
          ),
          Tab(
            height: s(116.0),
            child: Center(child: Text('Seller Info')),
          ),
          Tab(
            height: s(116.0),
            child: Center(child: Text('Policy')),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingHighlight() {
    if (!_isProductTrending()) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(left: s(31.53), top: s(28.0), bottom: s(4.0)),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: s(18.0), vertical: s(7.0)),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1F3),
          borderRadius: BorderRadius.circular(s(14.0)),
          border: Border.all(color: const Color(0xFFFFD4DC), width: s(1.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.trending_up_rounded,
              size: s(26.0),
              color: const Color(0xFFE92744),
            ),
            SizedBox(width: s(8.0)),
            Text(
              'Trending',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                fontSize: s(22.0),
                letterSpacing: 0.2,
                color: const Color(0xFFE92744),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductName() {
    final bool hasTrending = _isProductTrending();

    return Padding(
      padding: EdgeInsets.only(
        left: s(31.53),
        right: s(31.53),
        top: hasTrending ? s(12.0) : s(35.47),
      ),
      child: SizedBox(
        width: s(957.81),
        child: Text(
          _getResolvedProductName(),
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            fontSize: s(52.0),
            height: 1.25,
            color: _productNameColor,
          ),
        ),
      ),
    );
  }

  Widget _buildPackSizeRow() {
    return Padding(
      padding: EdgeInsets.only(left: s(31.53), right: s(31.53), top: s(20.0)),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStockIndicator(),
            SizedBox(width: s(9.88)),
            Text(
              '2 left',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                fontSize: s(32.0),
                color: _mutedColor,
              ),
            ),
            SizedBox(width: s(24.0)),
            Container(width: s(1.97), height: s(43.36), color: _dividerColor),
            SizedBox(width: s(24.0)),
            _buildPopularityBadge(),
            SizedBox(width: s(9.88)),
            Text(
              '1k+ sold last week',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                fontSize: s(32.0),
                height: 1.3,
                color: _mutedColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStockIndicator() {
    return Container(
      width: s(45.33),
      height: s(23.65),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(s(5.91)),
        border: Border.all(color: _stockStroke, width: s(1.97)),
      ),
      child: Padding(
        padding: EdgeInsets.only(left: s(3.94), top: s(1.97)),
        child: Container(
          width: s(11.82),
          height: s(15.77),
          decoration: BoxDecoration(
            color: _stockFill,
            borderRadius: BorderRadius.circular(s(1.97)),
          ),
        ),
      ),
    );
  }

  Widget _buildPopularityBadge() {
    return SizedBox(
      width: s(33.5),
      height: s(33.5),
      child: Stack(
        children: [
          Container(
            width: s(33.5),
            height: s(33.5),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: _popularityBadgeFill,
            ),
          ),
          Positioned(
            left: s(7.88),
            top: s(7.88),
            child: SizedBox(
              width: s(17.74),
              height: s(17.74),
              child: CustomPaint(
                painter: _TagPainter(
                  strokeColor: Colors.white,
                  strokeWidth: s(1.48),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceSection() {
    return Padding(
      padding: EdgeInsets.only(left: s(31.53), right: s(31.53), top: s(20.0)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            '₹109',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w800,
              fontSize: s(56.0),
              height: 1.2,
              color: _productNameColor,
            ),
          ),
          SizedBox(width: s(24.82)),
          Text(
            'MRP',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500,
              fontSize: s(30.0),
              height: 1.3,
              color: _mutedColor,
            ),
          ),
          SizedBox(width: s(15.0)),
          Text(
            '₹249',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500,
              fontSize: s(30.0),
              color: _mutedColor,
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceDropLabel() {
    return Padding(
      padding: EdgeInsets.only(left: s(31.53), top: s(12.0)),
      child: Text(
        'Price Drop',
        style: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
          fontSize: s(30.0),
          height: 1.3,
          color: _priceDropColor,
        ),
      ),
    );
  }

  Widget _buildSellerDivider() {
    return Padding(
      padding: EdgeInsets.only(top: s(35.0)),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(width: s(1012.99), height: s(1.97), color: _sellerDivider),
          Positioned(
            left: s(-19.71),
            child: Container(
              width: s(39.42),
              height: s(39.42),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: _ticketNotchFill,
              ),
            ),
          ),
          Positioned(
            right: s(-19.71),
            child: Container(
              width: s(39.42),
              height: s(39.42),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: _ticketNotchFill,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSellerSection() {
    return Padding(
      padding: EdgeInsets.only(left: s(31.53), top: s(25.62), bottom: s(31.53)),
      child: Row(
        children: [
          Container(
            width: s(100.51),
            height: s(102.48),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(s(23.65)),
              border: Border.all(color: _sellerStroke, width: s(1.97)),
            ),
            child: Center(
              child: Text(
                'Parax',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontStyle: FontStyle.italic,
                  fontSize: s(34.0),
                  color: _sellerBrandColor,
                ),
              ),
            ),
          ),
          SizedBox(width: s(35.48)),
          Expanded(
            child: InkWell(
              onTap: _openSellerProfile,
              borderRadius: BorderRadius.circular(s(12)),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: s(8)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Parax',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        fontSize: s(36.0),
                        height: 1.3,
                        color: _sellerNameColor,
                      ),
                    ),
                    Text(
                      'Explore all products',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: s(28.0),
                        height: 1.3,
                        color: _mutedColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: s(25)),
            child: CustomPaint(
              size: Size(s(13.8), s(27.59)),
              painter: _RightChevronPainter(
                strokeColor: _chevronStroke,
                strokeWidth: s(3.94),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection() {
    final String resolvedDescription = _getResolvedDescription();
    final Map<String, String> resolvedSpecs = _getResolvedSpecs();
    final bool hasContent =
        resolvedDescription.isNotEmpty || resolvedSpecs.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isDescriptionExpanded = !_isDescriptionExpanded;
            });
          },
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: EdgeInsets.only(
              left: s(31.53),
              top: s(25.62),
              bottom: s(31.53),
            ),
            child: Row(
              children: [
                Container(
                  width: s(100.51),
                  height: s(102.48),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(s(23.65)),
                    border: Border.all(color: _sellerStroke, width: s(1.97)),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.article_outlined,
                      size: s(48.0),
                      color: _sellerNameColor,
                    ),
                  ),
                ),
                SizedBox(width: s(35.48)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Description',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          fontSize: s(36.0),
                          height: 1.3,
                          color: _sellerNameColor,
                        ),
                      ),
                      Text(
                        _isDescriptionExpanded
                            ? 'Tap to collapse'
                            : 'Product details & specs',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: s(28.0),
                          height: 1.3,
                          color: _mutedColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(right: s(25)),
                  child: AnimatedRotation(
                    turns: _isDescriptionExpanded ? 0.25 : 0.0,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    child: CustomPaint(
                      size: Size(s(13.8), s(27.59)),
                      painter: _RightChevronPainter(
                        strokeColor: _chevronStroke,
                        strokeWidth: s(3.94),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: _isDescriptionExpanded
              ? Padding(
                  padding: EdgeInsets.only(
                    left: s(31.53),
                    right: s(31.53),
                    bottom: s(35.47),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: s(1.97),
                        color: _sellerDivider,
                      ),
                      SizedBox(height: s(25.0)),
                      if (!hasContent)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: s(12.0)),
                          child: Text(
                            'No product details available.',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w400,
                              fontSize: s(28.0),
                              color: _mutedColor,
                            ),
                          ),
                        )
                      else ...[
                        if (resolvedDescription.isNotEmpty) ...[
                          Text(
                            resolvedDescription,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: s(30.0),
                              height: 1.45,
                              color: _productNameColor,
                            ),
                          ),
                          if (resolvedSpecs.isNotEmpty)
                            SizedBox(height: s(25.0)),
                        ],
                        if (resolvedSpecs.isNotEmpty) ...[
                          Text(
                            'Specifications',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w700,
                              fontSize: s(32.0),
                              height: 1.3,
                              color: _productNameColor,
                            ),
                          ),
                          SizedBox(height: s(16.0)),
                          for (final entry in resolvedSpecs.entries) ...[
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: s(10.0)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: s(340),
                                    child: Text(
                                      entry.key,
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w600,
                                        fontSize: s(28.0),
                                        color: _deliveryTimeColor,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      entry.value,
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w400,
                                        fontSize: s(28.0),
                                        color: _productNameColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: s(1.0),
                              color: _sellerDivider.withValues(alpha: 0.6),
                            ),
                          ],
                        ],
                      ],
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildSelectedTabContent() {
    switch (_selectedTabIndex) {
      case 0:
        return ProductReviewTab(scale: widget.scale);
      case 1:
        return ProductSellerInfoTab(
          scale: widget.scale,
          shopName: widget.shopName,
          sellerName: widget.sellerName,
          phone: widget.sellerPhone,
          whatsapp: widget.sellerWhatsapp,
          address: widget.sellerAddress,
        );
      case 2:
        return ProductPolicyTab(scale: widget.scale);
      default:
        return const SizedBox.shrink();
    }
  }
}

class _TagPainter extends CustomPainter {
  _TagPainter({required this.strokeColor, required this.strokeWidth});
  final Color strokeColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    final path = Path();
    path.moveTo(w * 0.55, 0);
    path.lineTo(w, 0);
    path.lineTo(w, h * 0.45);
    path.lineTo(w * 0.48, h);
    path.lineTo(0, h * 0.52);
    path.close();

    canvas.drawPath(path, paint);

    canvas.drawCircle(
      Offset(w * 0.75, h * 0.25),
      w * 0.06,
      paint..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RightChevronPainter extends CustomPainter {
  _RightChevronPainter({required this.strokeColor, required this.strokeWidth});
  final Color strokeColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, size.height / 2);
    path.lineTo(0, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
