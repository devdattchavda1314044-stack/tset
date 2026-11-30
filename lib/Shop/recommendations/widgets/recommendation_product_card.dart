import 'package:flutter/material.dart';

import '../../cart_state/cart_scope.dart';
import '../../product_screen/product_detail.dart';
import '../../widgets/add_quantity_button/add_quantity_button.dart';
import '../data/recommendation_product.dart';
import '../../widgets/product_card_image_slider/product_card_image_slider.dart';
import '../../widgets/product_card_image_slider/product_image_gallery.dart';

/// One product card of the Shop "Ice-cream product recommendations"
/// section — Figma file `bottom_data`, page `Page 2`, root frame `5:2`,
/// card frames `5:4`–`5:9` (326 × 780 in row 1, 326 × 775 in row 2).
///
/// All visible content comes from [RecommendationProduct] (repository
/// data): name, photograph box, quantity, price, MRP, discount, options,
/// badge, price-drop flag, low-stock label, delivery text and visibility.
/// The card chrome — panel, wishlist heart, pagination dots, veg mark,
/// divider, ADD button — is identical on every card and lives here.
///
/// Geometry at the 1080px Figma reference width (design units, multiplied
/// by [scale]):
/// - Background panel: 316 × 449 at (0, 0), #F8F9FD, stroke #E5E8EF 3px
///   INSIDE, radius 29. The ADD button (to y = 460) and the options tray
///   (to y = 456) intentionally overflow its bottom edge exactly as in
///   Figma; the card frames don't clip, so the Stack uses `Clip.none`.
/// - Product photograph: per-card box from the data (e.g. 267 × 175 at
///   (26, 99) for card `5:4`), `BoxFit.fill`, exact exported crop.
/// - Wishlist heart: 36 × 35 at (251, 29) (exported Figma vector).
/// - Pagination dots: active 14px dot at (21, 327) #363B3E, three inactive
///   12px dots at x = 41 / 61 / 81 #969CA9.
/// - Veg mark: 40 × 40 at (252, 299), white, stroke #299C4C 3px INSIDE,
///   radius 8, with a 22 × 22 #2A9D4D dot at (261, 308).
/// - Quantity divider: 316 × 3 at (0, 363), #E5E8EF.
/// - Quantity: Poppins SemiBold 24px / 33px, #363636, at (21, vertically
///   centered in the 87px zone below the divider — top 390 for one line,
///   374 for two).
/// - ADD button: 158 × 97 at (169, 363), white, stroke #328617 3px INSIDE,
///   radius 22. Label Poppins SemiBold 32px / 44px #328617, horizontally
///   centered in the button, at y = 372 with an options tray, y = 390
///   without.
/// - Options tray: 152 × 34 tint #EAFFEE at (172, 422) with 19px bottom
///   corners only; label Poppins Regular 24px / 32px #596477, centered.
/// - Price: Poppins SemiBold 48px / 58px, letter-spacing −1, #363636, at
///   (0, 465) — or (10, 465) when the price-drop highlight is shown.
/// - Price-drop highlight: 127 × 62 at (0, 465) (exported Figma vector).
/// - MRP: Poppins Regular 24px / 36px, strikethrough, #596477, at
///   (price right edge + 6, 480).
/// - Discount: Poppins SemiBold 26px / 36px #276FDF at (0, 528).
/// - Product name: Poppins Medium 30px / 38px #2F3035, at (0, 565) when a
///   price row exists (MRP or discount), else (0, 527).
/// - Badge: 233 × 45 at (0, 689), #FCF6E6, stroke #EBE4CC 3px INSIDE,
///   radius 11; label Poppins Medium 25px / 34px #655318 at (11, 693).
/// - Delivery row: 23 × 23 clock icon at (0, text top + 5); text Poppins
///   SemiBold 22px / 32px #596477 at (28, 745 when a badge is shown, else
///   name bottom + 23 for two-line names / + 15 otherwise).
/// - Low-stock row: 43 × 24 icon at (132, text top + 6); text Poppins
///   SemiBold 22px / 32px #596477 at (179, delivery text top).
class RecommendationProductCard extends StatefulWidget {
  const RecommendationProductCard({
    super.key,
    required this.product,
    required this.scale,
    this.onTap,
    this.onWishlistTap,
  });

  /// Data for this card — every text, flag and the photo box come from the
  /// repository; nothing content-related is hardcoded here.
  final RecommendationProduct product;

  /// Geometry scale factor: rendered width / 1080 (Figma reference width).
  final double scale;
  final VoidCallback? onTap;
  final VoidCallback? onWishlistTap;

  /// Visible test accessors for exact layout geometry:
  double get quantityTop => _RecommendationProductCardState.deriveQuantityTop(product);
  double get addLabelTop => _RecommendationProductCardState.deriveAddLabelTop(product);
  double get priceLeft => _RecommendationProductCardState.derivePriceLeft(product);
  double get mrpLeft => _RecommendationProductCardState.deriveMrpLeft(product);
  double get nameTop => _RecommendationProductCardState.deriveNameTop(product);
  double get deliveryTextTop => _RecommendationProductCardState.deriveDeliveryTextTop(product);

  @override
  State<RecommendationProductCard> createState() =>
      _RecommendationProductCardState();
}

class _RecommendationProductCardState extends State<RecommendationProductCard> {
  int _imageIndex = 0;

  RecommendationProduct get product => widget.product;

  double get scale => widget.scale;

  VoidCallback? get onTap => widget.onTap;

  VoidCallback? get onWishlistTap => widget.onWishlistTap;

  int get _galleryCount => ProductImageGallery.forProduct(
    primary: product.image,
    existing: product.imageAssets,
  ).length;

  static double deriveQuantityTop(RecommendationProduct product) {
    final int lines = _lineCount(product.quantity, _qtyWidth, _qtyStyle);
    final double contentHeight = lines * _qtyLineHeight;
    return _qtyZoneTop + (((_qtyZoneHeight - contentHeight) / 2).ceilToDouble());
  }

  static double deriveAddLabelTop(RecommendationProduct product) {
    return product.optionsCount != null
        ? _addLabelTopWithOptions
        : _addLabelTopWithoutOptions;
  }

  static double derivePriceLeft(RecommendationProduct product) {
    return product.priceDrop ? _priceDropLeft : 0;
  }

  static double deriveMrpLeft(RecommendationProduct product) {
    final double left = derivePriceLeft(product);
    return left + _textWidth(product.price, _priceStyle) + _mrpGapAfterPrice;
  }

  static double deriveNameTop(RecommendationProduct product) {
    final bool hasPriceRow = product.mrp != null || product.discount != null;
    return hasPriceRow ? _nameTopWithPriceRow : _nameTopWithoutPriceRow;
  }

  static double deriveDeliveryTextTop(RecommendationProduct product) {
    if (product.badge != null) {
      return _deliveryTextTopWithBadge;
    }
    final int lines = _lineCount(product.name, _nameWidth, _nameStyle);
    final double nTop = deriveNameTop(product);
    final double nameBottom = nTop + lines * _nameLineHeight;
    return nameBottom + (lines == 2 ? _deliveryGapTwoLineName : _deliveryGapOtherName);
  }

  @override
  void didUpdateWidget(covariant RecommendationProductCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.product.id != widget.product.id ||
        oldWidget.product.image != widget.product.image) {
      _imageIndex = 0;
    }
  }

  // ── Card frame constants (5:4–5:9) ──────────────────────────────────────
  static const double cardWidth = 326;

  // Background panel (5:13 et al.).
  static const double _panelWidth = 316;
  static const double _panelHeight = 449;
  static const double _panelRadius = 29;
  static const double _panelStrokeWidth = 3;
  static const Color _panelFill = Color(0xFFF8F9FD);
  static const Color _panelStroke = Color(0xFFE5E8EF);

  // Wishlist heart (5:15 et al.).
  static const double _heartLeft = 251;
  static const double _heartTop = 29;
  static const double _heartWidth = 36;
  static const double _heartHeight = 35;
  static const String _heartAsset =
      'assets/shop/recommendations/rec_wishlist_heart.png';

  // Pagination dots (5:17–5:20 et al.).
  static const double _activeDotLeft = 21;
  static const double _inactiveDotLeft = 41;
  static const double _inactiveDotGap = 20;
  static const double _dotTop = 327;
  static const double _activeDotSize = 14;
  static const double _inactiveDotSize = 12;
  static const Color _activeDotColor = Color(0xFF363B3E);
  static const Color _inactiveDotColor = Color(0xFF969CA9);

  // Vegetarian mark (5:21/5:22 et al.).
  static const double _vegLeft = 252;
  static const double _vegTop = 299;
  static const double _vegSize = 40;
  static const double _vegRadius = 8;
  static const double _vegStrokeWidth = 3;
  static const Color _vegStroke = Color(0xFF299C4C);
  static const double _vegDotLeft = 261;
  static const double _vegDotTop = 308;
  static const double _vegDotSize = 22;
  static const Color _vegDotColor = Color(0xFF2A9D4D);

  // Quantity divider (5:23 et al.).
  static const double _dividerTop = 363;
  static const double _dividerHeight = 3;

  // Quantity zone (5:24 et al.): between the divider and the panel bottom.
  static const double _qtyZoneTop = 363;
  static const double _qtyZoneHeight = 87;
  static const double _qtyLeft = 21;
  static const double _qtyWidth = 145;
  static const double _qtyFontSize = 24;
  static const double _qtyLineHeight = 33;
  static const Color _qtyColor = Color(0xFF363636);

  // ADD button (5:25 et al.).
  static const double _addButtonLeft = 169;
  static const double _addButtonTop = 363;
  static const double _addButtonWidth = 158;
  static const double _addButtonHeight = 97;
  static const double _addButtonRadius = 22;
  static const double _addButtonStrokeWidth = 3;
  static const Color _addGreen = Color(0xFF328617);

  // ADD label (5:28 et al.).
  static const double _addLabelFontSize = 32;
  static const double _addLabelLineHeight = 44;
  static const double _addLabelTopWithOptions = 372;
  static const double _addLabelTopWithoutOptions = 390;

  // Options tray (5:26/5:27 et al.).
  static const double _optionsLeft = 172;
  static const double _optionsTop = 422;
  static const double _optionsHeight = 34;
  static const double _optionsRadius = 19;
  static const Color _optionsTint = Color(0xFFEAFFEE);
  static const double _optionsFontSize = 24;

  // Price row (5:29/5:109 et al.).
  static const double _priceTop = 465;
  static const double _priceFontSize = 48;
  static const double _priceLineHeight = 58;
  static const double _priceLetterSpacing = -1;
  static const double _priceDropLeft = 10;
  static const double _priceHighlightWidth = 127;
  static const double _priceHighlightHeight = 62;
  static const String _priceHighlightAsset =
      'assets/shop/recommendations/rec_price_drop_highlight.png';

  // MRP (5:30 et al.): top 480, left = price right edge + 6.
  static const double _mrpTop = 480;
  static const double _mrpFontSize = 24;
  static const double _mrpLineHeight = 36;
  static const double _mrpGapAfterPrice = 6;

  // Discount (5:31 et al.).
  static const double _discountTop = 528;
  static const double _discountWidth = 320;
  static const double _discountHeight = 36;
  static const double _discountFontSize = 26;
  static const double _discountLineHeight = 36;
  static const Color _discountColor = Color(0xFF276FDF);

  // Product name (5:32 et al.).
  static const double _nameWidth = 326;
  static const double _nameFontSize = 30;
  static const double _nameLineHeight = 38;
  static const double _nameTopWithPriceRow = 565;
  static const double _nameTopWithoutPriceRow = 527;
  static const Color _nameColor = Color(0xFF2F3035);

  // Badge (5:33/5:34 et al.).
  static const double _badgeTop = 689;
  static const double _badgeWidth = 233;
  static const double _badgeHeight = 45;
  static const double _badgeRadius = 11;
  static const double _badgeStrokeWidth = 3;
  static const Color _badgeFill = Color(0xFFFCF6E6);
  static const Color _badgeStroke = Color(0xFFEBE4CC);
  static const double _badgeLabelLeft = 11;
  static const double _badgeLabelTop = 693;
  static const double _badgeLabelFontSize = 25;
  static const double _badgeLabelLineHeight = 34;
  static const Color _badgeLabelColor = Color(0xFF655318);

  // Delivery row (5:35/5:38 et al.).
  static const double _deliveryIconSize = 23;
  static const double _deliveryIconTopOffset = 5; // icon top = text top + 5
  static const double _deliveryTextLeft = 28;
  static const double _deliveryFontSize = 22;
  static const double _deliveryLineHeight = 32;
  static const double _deliveryTextTopWithBadge = 745;
  static const double _deliveryGapTwoLineName = 23;
  static const double _deliveryGapOtherName = 15;
  static const String _clockAsset =
      'assets/shop/recommendations/rec_delivery_clock.png';

  // Low-stock row (5:163/5:166).
  static const double _lowStockIconLeft = 132;
  static const double _lowStockIconWidth = 43;
  static const double _lowStockIconHeight = 24;
  static const double _lowStockIconTopOffset = 6; // icon top = text top + 6
  static const double _lowStockTextLeft = 179;
  static const String _lowStockAsset =
      'assets/shop/recommendations/rec_low_stock.png';

  // Shared text colors.
  static const Color _headingColor = Color(0xFF363636);
  static const Color _mutedColor = Color(0xFF596477);

  // Reference text styles for line counting (design scale).
  static const TextStyle _qtyStyle = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w600, // Poppins SemiBold
    fontSize: _qtyFontSize,
    height: _qtyLineHeight / _qtyFontSize,
  );
  static const TextStyle _nameStyle = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500, // Poppins Medium
    fontSize: _nameFontSize,
    height: _nameLineHeight / _nameFontSize,
  );
  static const TextStyle _priceStyle = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w600, // Poppins SemiBold
    fontSize: _priceFontSize,
    height: _priceLineHeight / _priceFontSize,
    letterSpacing: _priceLetterSpacing,
  );

  /// Number of lines [text] occupies in a [maxWidth]-wide box with [style]:
  /// explicit line breaks are used directly; plain text (future API data)
  /// is measured against the box width.
  static int _lineCount(String text, double maxWidth, TextStyle style) {
    if (text.contains('\n')) {
      return text.split('\n').length;
    }
    final TextPainter painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);
    final int lines = painter.computeLineMetrics().length;
    painter.dispose();
    return lines;
  }

  /// Measured width of [text] at the design scale with [style].
  static double _textWidth(String text, TextStyle style) {
    final TextPainter painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    final double width = painter.width;
    painter.dispose();
    return width;
  }

  // ── Derived positions (exact for all six Figma cards) ───────────────────

  /// Quantity lines in the 145px-wide quantity box.
  int get quantityLines => _lineCount(product.quantity, _qtyWidth, _qtyStyle);

  /// Quantity top: vertically centered in the 87px zone below the divider
  /// (390 for one line, 374 for two).
  double get quantityTop => deriveQuantityTop(product);

  /// ADD label top: 372 when an options tray is shown, 390 otherwise.
  double get addLabelTop => deriveAddLabelTop(product);

  /// Price left: shifted right onto the price-drop highlight.
  double get priceLeft => derivePriceLeft(product);

  /// MRP left: price right edge + 6.
  double get mrpLeft => deriveMrpLeft(product);

  /// Name lines in the 326px-wide name box.
  int get nameLines => _lineCount(product.name, _nameWidth, _nameStyle);

  /// Name top: 565 when a price row exists, else 527.
  double get nameTop => deriveNameTop(product);

  /// Delivery text top: 745 when a badge is shown, else name bottom + 23
  /// for two-line names / + 15 otherwise.
  double get deliveryTextTop => deriveDeliveryTextTop(product);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (TapUpDetails details) {
        // The ADD button has its own tap handler. With both detectors in the
        // same hit-test path Flutter lets both fire, so ignore card taps that
        // land inside the ADD control to avoid navigating off the screen.
        final double left = _addButtonLeft * scale;
        final double top = _addButtonTop * scale;
        final double right = (_addButtonLeft + _addButtonWidth) * scale;
        final double bottom = (_addButtonTop + _addButtonHeight) * scale;
        final Offset p = details.localPosition;
        if (p.dx >= left &&
            p.dx <= right &&
            p.dy >= top &&
            p.dy <= bottom) {
          return;
        }
        final VoidCallback? navigate = onTap;
        if (navigate != null) {
          navigate();
        } else {
          openProductDetailScreen(context, product: product);
        }
      },
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: cardWidth * scale,
        height: product.cardHeight * scale,
        // The Figma card frames don't clip: the ADD button and options tray
        // overflow the panel bottom, and the ADD button box is 1px wider
        // than the card frame (169 + 158 = 327 > 326).
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            _buildPanel(),
            _buildPhoto(),
            _buildHeart(),
            ..._buildDots(),
            if (product.isVeg) ..._buildVegMark(),
            _buildDivider(),
            _buildQuantity(),
            _buildAddControls(context),
            if (product.priceDrop) ..._buildPriceDrop(),
            _buildPrice(),
            if (product.mrp != null) _buildMrp(),
            if (product.discount != null) _buildDiscount(),
            _buildName(),
            if (product.badge != null) ..._buildBadge(),
            ..._buildDelivery(),
            if (product.lowStock != null) ..._buildLowStock(),
          ],
        ),
      ),
    );
  }

  // ── Chrome ───────────────────────────────────────────────────────────────

  Widget _buildPanel() {
    return _box(
      left: 0,
      top: 0,
      width: _panelWidth,
      height: _panelHeight,
      decoration: BoxDecoration(
        color: _panelFill,
        borderRadius: BorderRadius.circular(_panelRadius * scale),
        border: Border.all(
          color: _panelStroke,
          width: _panelStrokeWidth * scale,
        ),
      ),
    );
  }

  Widget _buildPhoto() {
    return Positioned(
      left: product.photoBox.left * scale,
      top: product.photoBox.top * scale,
      width: product.photoBox.width * scale,
      height: product.photoBox.height * scale,
      child: ProductCardImageSlider(
        images: ProductImageGallery.forProduct(
          primary: product.image,
          existing: product.imageAssets,
        ),
        width: product.photoBox.width * scale,
        height: product.photoBox.height * scale,
        fit: BoxFit.fill,
        showDots: false,
        onIndexChanged: (int index) {
          if (!mounted || index == _imageIndex) return;
          setState(() => _imageIndex = index);
        },
      ),
    );
  }

  Widget _buildHeart() {
    return Positioned(
      left: _heartLeft * scale,
      top: _heartTop * scale,
      width: _heartWidth * scale,
      height: _heartHeight * scale,
      child: GestureDetector(
        onTap: onWishlistTap,
        behavior: HitTestBehavior.opaque,
        child: Image.asset(_heartAsset, fit: BoxFit.fill),
      ),
    );
  }

  List<Widget> _buildDots() {
    return <Widget>[
      for (int i = 0; i < _galleryCount; i++)
        _dot(
          _dotLeft(i),
          i == _imageIndex ? _activeDotSize : _inactiveDotSize,
          i == _imageIndex ? _activeDotColor : _inactiveDotColor,
        ),
    ];
  }

  double _dotLeft(int index) {
    return index == 0
        ? _activeDotLeft
        : _inactiveDotLeft + _inactiveDotGap * (index - 1);
  }

  Widget _dot(double left, double size, Color color) {
    return Positioned(
      left: left * scale,
      top: _dotTop * scale,
      width: size * scale,
      height: size * scale,
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }

  List<Widget> _buildVegMark() {
    return <Widget>[
      _box(
        left: _vegLeft,
        top: _vegTop,
        width: _vegSize,
        height: _vegSize,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(_vegRadius * scale),
          border: Border.all(color: _vegStroke, width: _vegStrokeWidth * scale),
        ),
      ),
      Positioned(
        left: _vegDotLeft * scale,
        top: _vegDotTop * scale,
        width: _vegDotSize * scale,
        height: _vegDotSize * scale,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: _vegDotColor,
            shape: BoxShape.circle,
          ),
        ),
      ),
    ];
  }

  Widget _buildDivider() {
    return Positioned(
      left: 0,
      top: _dividerTop * scale,
      width: _panelWidth * scale,
      height: _dividerHeight * scale,
      child: ColoredBox(color: _panelStroke),
    );
  }

  // ── Quantity + ADD button cluster ────────────────────────────────────────

  Widget _buildQuantity() {
    return Positioned(
      left: _qtyLeft * scale,
      top: quantityTop * scale,
      width: _qtyWidth * scale,
      height: quantityLines * _qtyLineHeight * scale,
      child: Text(
        product.quantity,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: _qtyFontSize * scale,
          fontWeight: FontWeight.w600, // Poppins SemiBold
          height: _qtyLineHeight / _qtyFontSize, // 33 / 24
          color: _qtyColor,
        ),
      ),
    );
  }

  Widget _buildAddControls(BuildContext context) {
    final bool hasOptions = product.optionsCount != null;
    final double labelTop =
        (hasOptions ? _addLabelTopWithOptions : _addLabelTopWithoutOptions) -
        _addButtonTop;
    return Positioned(
      left: _addButtonLeft * scale,
      top: _addButtonTop * scale,
      width: _addButtonWidth * scale,
      height: _addButtonHeight * scale,
      child: AddQuantityButton(
        productId: product.id,
        thumbnailAsset: product.image,
        productName: product.name,
        productPrice: product.price,
        productMrp: product.mrp,
        productUnit: product.quantity,
        controller: CartScope.read(context),
        borderColor: _addGreen,
        textColor: _addGreen,
        borderWidth: _addButtonStrokeWidth * scale,
        borderRadius: _addButtonRadius * scale,
        fontFamily: 'Poppins',
        fontSize: _addLabelFontSize * scale,
        fontWeight: FontWeight.w600,
        lineHeight: _addLabelLineHeight * scale,
        optionsCount: product.optionsCount,
        optionsFontSize: _optionsFontSize * scale,
        addLabelTopInset: labelTop * scale,
        optionsTopInset: (_optionsTop - _addButtonTop) * scale,
        optionsHeight: _optionsHeight * scale,
        optionsHorizontalInset: (_optionsLeft - _addButtonLeft) * scale,
        optionsTint: _optionsTint,
        optionsTextColor: _mutedColor,
        optionsRadius: _optionsRadius * scale,
      ),
    );
  }

  // ── Price row ────────────────────────────────────────────────────────────

  List<Widget> _buildPriceDrop() {
    return <Widget>[
      Positioned(
        left: 0,
        top: _priceTop * scale,
        width: _priceHighlightWidth * scale,
        height: _priceHighlightHeight * scale,
        child: Image.asset(_priceHighlightAsset, fit: BoxFit.fill),
      ),
    ];
  }

  Widget _buildPrice() {
    return Positioned(
      left: priceLeft * scale,
      top: _priceTop * scale,
      child: Text(
        product.price,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: _priceFontSize * scale,
          fontWeight: FontWeight.w600, // Poppins SemiBold
          height: _priceLineHeight / _priceFontSize, // 58 / 48
          letterSpacing: _priceLetterSpacing * scale,
          color: _headingColor,
        ),
      ),
    );
  }

  Widget _buildMrp() {
    return Positioned(
      left: mrpLeft * scale,
      top: _mrpTop * scale,
      child: Text(
        product.mrp!,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: _mrpFontSize * scale,
          fontWeight: FontWeight.w400, // Poppins Regular
          height: _mrpLineHeight / _mrpFontSize, // 36 / 24
          color: _mutedColor,
          decoration: TextDecoration.lineThrough,
        ),
      ),
    );
  }

  Widget _buildDiscount() {
    return Positioned(
      left: 0,
      top: _discountTop * scale,
      width: _discountWidth * scale,
      height: _discountHeight * scale,
      child: Text(
        product.discount!,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: _discountFontSize * scale,
          fontWeight: FontWeight.w600, // Poppins SemiBold
          height: _discountLineHeight / _discountFontSize, // 36 / 26
          color: _discountColor,
        ),
      ),
    );
  }

  Widget _buildName() {
    return Positioned(
      left: 0,
      top: nameTop * scale,
      width: _nameWidth * scale,
      height: nameLines * _nameLineHeight * scale,
      child: Text(
        product.name,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: _nameFontSize * scale,
          fontWeight: FontWeight.w500, // Poppins Medium
          height: _nameLineHeight / _nameFontSize, // 38 / 30
          color: _nameColor,
        ),
      ),
    );
  }

  // ── Badge ────────────────────────────────────────────────────────────────

  List<Widget> _buildBadge() {
    return <Widget>[
      _box(
        left: 0,
        top: _badgeTop,
        width: _badgeWidth,
        height: _badgeHeight,
        decoration: BoxDecoration(
          color: _badgeFill,
          borderRadius: BorderRadius.circular(_badgeRadius * scale),
          border: Border.all(
            color: _badgeStroke,
            width: _badgeStrokeWidth * scale,
          ),
        ),
      ),
      Positioned(
        left: _badgeLabelLeft * scale,
        top: _badgeLabelTop * scale,
        child: Text(
          product.badge!,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: _badgeLabelFontSize * scale,
            fontWeight: FontWeight.w500, // Poppins Medium
            height: _badgeLabelLineHeight / _badgeLabelFontSize, // 34 / 25
            color: _badgeLabelColor,
          ),
        ),
      ),
    ];
  }

  // ── Delivery + low stock rows ────────────────────────────────────────────

  List<Widget> _buildDelivery() {
    return <Widget>[
      Positioned(
        left: 0,
        top: (deliveryTextTop + _deliveryIconTopOffset) * scale,
        width: _deliveryIconSize * scale,
        height: _deliveryIconSize * scale,
        child: Image.asset(_clockAsset, fit: BoxFit.fill),
      ),
      Positioned(
        left: _deliveryTextLeft * scale,
        top: deliveryTextTop * scale,
        child: _mutedSemiBoldText(product.delivery),
      ),
    ];
  }

  List<Widget> _buildLowStock() {
    return <Widget>[
      Positioned(
        left: _lowStockIconLeft * scale,
        top: (deliveryTextTop + _lowStockIconTopOffset) * scale,
        width: _lowStockIconWidth * scale,
        height: _lowStockIconHeight * scale,
        child: Image.asset(_lowStockAsset, fit: BoxFit.fill),
      ),
      Positioned(
        left: _lowStockTextLeft * scale,
        top: deliveryTextTop * scale,
        child: _mutedSemiBoldText(product.lowStock!),
      ),
    ];
  }

  Widget _mutedSemiBoldText(String text) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: _deliveryFontSize * scale,
        fontWeight: FontWeight.w600, // Poppins SemiBold
        height: _deliveryLineHeight / _deliveryFontSize, // 32 / 22
        color: _mutedColor,
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  /// Positioned box with a [BoxDecoration] at design-unit coordinates.
  Widget _box({
    required double left,
    required double top,
    required double width,
    required double height,
    required BoxDecoration decoration,
  }) {
    return Positioned(
      left: left * scale,
      top: top * scale,
      width: width * scale,
      height: height * scale,
      child: DecoratedBox(decoration: decoration),
    );
  }
}
