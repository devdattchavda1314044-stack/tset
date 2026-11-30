import 'package:flutter/material.dart';

import '../cart_state/cart_scope.dart';
import '../product_screen/product_detail.dart';
import '../widgets/add_quantity_button/add_quantity_button.dart';
import '../widgets/product_card_image_slider/product_card_image_slider.dart';
import '../widgets/product_card_image_slider/product_image_gallery.dart';

/// "Curated gift boxes" section — exact implementation of Figma layer
/// `Curated gift boxes` (node `10:5750`) from file `home screen`.
///
/// Figma source: the layer lives on **Page 2** under `Shopping app — Gifting`
/// at y = 760, directly after `Upcoming events` (626 + 134 = 760). The task
/// brief referenced Page 1, but no layer with this name exists there; this is
/// the unique matching section in the file.
///
/// Figma geometry (400 × 616 at the 400px reference width):
/// - Section frame `10:5750`: 400 × 616, fill `#FFFFFF`, clips content.
/// - Section title `10:5751`: 375 × 21 at (13, 29), Inter Extra Bold 17.5px,
///   line height 21, letter-spacing 0, `#303333`.
/// - `Gift selection` row `10:5752`: 374 × 309 at (13, 60), horizontal,
///   gap 13, clips content.
/// - `More gift boxes` row `10:5826`: 374 × 262 at (13, 389), horizontal,
///   gap 13, clips content. The section clips this row at y = 616 (the row
///   would end at 651), exactly as Figma does.
/// - Cards (`10:5753`, `10:5777`, `10:5801`, `10:5827`, `10:5849`,
///   `10:5871`): 116 wide, vertical auto-layout, gap 0, clips content.
///   - `Product media` (`10:5754` …): 116 × 169, fill `#F8F8FC`, stroke
///     `#E7E8EE` 1px inside, radius 12, clips content:
///     - `Product photograph` (`10:5755` …): 116 × 133, Figma sprite crop.
///     - `Quantity and purchase` (`10:5757` …): 116 × 36, row,
///       space-between, cross-axis centered, left padding 6:
///       - `Pack size` (`10:5758` …): quantity 9px Bold / 11px line,
///         optional volume 9px Regular / 11px line, `#303333`.
///       - `Add to cart` (`10:5761` …): 57 × 36, white fill, `#579C42`
///         1px inside stroke, radius 8, column gap 1, centered:
///         `ADD` 12px Bold / 15px line; optional `3 options` 8px
///         Regular / 10px line; both `#579C42`.
///   - `Price` (`10:5763` …): 116 × 29, row gap 3, cross-axis centered.
///     Current price 19px Bold / 23px line `#303333`, with a `#F8D961`
///     highlight and 2px horizontal padding only where Figma has it
///     (`10:5838` ₹177, `10:5860` ₹249). Original price 9px Regular /
///     11px line `#78808B`.
///   - `Offer` (`10:5767` …): 116 × 14, 9px Bold / 14px line `#438CE8`.
///   - `Product name` (`10:5768` …): 116 wide, 13px Regular / 15px line
///     `#303333`; line breaks mirror Figma's rendered wrapping.
///   - `Rating` (`10:5769` …): 20 high, row gap 3, centered. Stars
///     `★★★★◐` 13px Regular / 16px line, letter-spacing −1, `#F7CB49`;
///     review count 7px Regular / 8px line `#78808B` (empty in the second
///     row and omitted there).
///   - `Delivery and stock` (`10:5772` …): 14 high, row gap 3, centered.
///     Timer icon 8 × 8, `8 mins` 8px Bold / 10px line `#78808B`;
///     optional battery icon 14 × 14 and `3 left` 8px Regular / 10px line.
///   - `Explore category` (`10:5775` …): 18 high, 2px radius, fill
///     `#E9FDEF`, stroke `#A3E6B5` 1px inside, 4px horizontal padding;
///     label 7px Bold / 8px line `#607B71`, top-aligned like Figma.
///
/// The hearts, tags, image dots and gallery badges are baked into the Figma
/// sprite crops (`Reference photography`), so they are part of the exported
/// product photographs rather than separate widgets. Text, ADD buttons,
/// prices, ratings, delivery rows and category chips are all Flutter widgets.
///
/// Rendered only in the non-"All" category content, immediately after
/// [UpcomingEventsSection] (see `lib/Shop/screen.dart`). Every measurement
/// scales linearly with the section width (rendered width / 400).
class CuratedGiftBoxesSection extends StatelessWidget {
  const CuratedGiftBoxesSection({
    super.key,
    this.giftSelection = kGiftSelection,
    this.moreGiftBoxes = kMoreGiftBoxes,
  });

  /// Figma reference width of the section frame.
  static const double referenceWidth = 400.0;

  /// Figma reference height of the section frame.
  static const double referenceHeight = 616.0;

  /// First row — Figma `Gift selection` (`10:5752`).
  final List<CuratedGiftBox> giftSelection;

  /// Second row — Figma `More gift boxes` (`10:5826`).
  final List<CuratedGiftBox> moreGiftBoxes;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double scale = width / referenceWidth;

        return SizedBox(
          width: width,
          height: referenceHeight * scale,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: <Widget>[
              const Positioned.fill(
                child: ColoredBox(color: Color(0xFFFFFFFF)),
              ),
              Positioned(
                left: 13 * scale,
                top: 29 * scale,
                child: Text(
                  'Gift them a curated box of indulgence',
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.clip,
                  style: _interStyle(
                    scale: scale,
                    size: 17.5,
                    weight: FontWeight.w800, // Inter Extra Bold
                    lineHeight: 21,
                    color: _titleColor,
                  ),
                ),
              ),
              Positioned(
                left: 13 * scale,
                top: 60 * scale,
                width: 374 * scale,
                height: 309 * scale,
                child: _CardRow(items: giftSelection, scale: scale),
              ),
              Positioned(
                left: 13 * scale,
                top: 389 * scale,
                width: 374 * scale,
                height: 262 * scale,
                child: _CardRow(items: moreGiftBoxes, scale: scale),
              ),
            ],
          ),
        );
      },
    );
  }

  static const Color _titleColor = Color(0xFF303333);
}

/// A row of three 116-wide cards with the Figma 13px gap.
class _CardRow extends StatelessWidget {
  const _CardRow({required this.items, required this.scale});

  final List<CuratedGiftBox> items;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (int i = 0; i < items.length; i++) ...<Widget>[
          if (i > 0) SizedBox(width: 13 * scale),
          CuratedGiftBoxCard(box: items[i], scale: scale),
        ],
      ],
    );
  }
}

/// One gift-box product card (`10:5753` / `10:5777` / `10:5801` /
/// `10:5827` / `10:5849` / `10:5871`).
class CuratedGiftBoxCard extends StatelessWidget {
  const CuratedGiftBoxCard({super.key, required this.box, required this.scale});

  final CuratedGiftBox box;

  /// Geometry scale factor: rendered width / 400 (Figma reference width).
  final double scale;

  static const double cardWidth = 116;
  static const double mediaHeight = 169;
  static const double photoHeight = 133;
  static const double quantityHeight = 36;
  static const double priceHeight = 29;
  static const double offerHeight = 14;
  static const double ratingHeight = 20;
  static const double deliveryHeight = 14;
  static const double exploreHeight = 18;
  static const double nameLineHeight = 15;

  @override
  Widget build(BuildContext context) {
    final int nameLines = box.name.split('\n').length;

    return GestureDetector(
      onTapUp: (TapUpDetails details) {
        // The ADD button has its own tap handler; ignore card taps inside it
        // so adding a product does not also navigate to Product Detail.
        final double left = (cardWidth - 57) * scale;
        final double top = photoHeight * scale;
        final double right = cardWidth * scale;
        final double bottom = (photoHeight + quantityHeight) * scale;
        final Offset p = details.localPosition;
        if (p.dx >= left && p.dx <= right && p.dy >= top && p.dy <= bottom) {
          return;
        }
        openProductDetailScreen(context);
      },
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: cardWidth * scale,
        height: box.cardHeight * scale,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _ProductMedia(box: box, scale: scale),
            _PriceRow(box: box, scale: scale),
            if (box.offer != null)
              SizedBox(
                width: cardWidth * scale,
                height: offerHeight * scale,
                child: Text(
                  box.offer!,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.clip,
                  style: _interStyle(
                    scale: scale,
                    size: 9,
                    weight: FontWeight.w700,
                    lineHeight: offerHeight,
                    color: _offerColor,
                  ),
                ),
              ),
            SizedBox(
              width: cardWidth * scale,
              height: nameLines * nameLineHeight * scale,
              child: Text(
                box.name,
                maxLines: nameLines,
                softWrap: false,
                overflow: TextOverflow.clip,
                style: _interStyle(
                  scale: scale,
                  size: 13,
                  weight: FontWeight.w400,
                  lineHeight: nameLineHeight,
                  color: _textColor,
                ),
              ),
            ),
            _RatingRow(box: box, scale: scale),
            _DeliveryRow(box: box, scale: scale),
            if (box.exploreLabel != null) _ExploreChip(box: box, scale: scale),
          ],
        ),
      ),
    );
  }

  static const Color _textColor = Color(0xFF303333);
  static const Color _offerColor = Color(0xFF438CE8);
}

/// `Product media` (`10:5754` …): photograph + quantity/ADD area.
class _ProductMedia extends StatelessWidget {
  const _ProductMedia({required this.box, required this.scale});

  final CuratedGiftBox box;
  final double scale;

  static const Color _mediaFill = Color(0xFFF8F8FC);
  static const Color _mediaBorder = Color(0xFFE7E8EE);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: CuratedGiftBoxCard.cardWidth * scale,
      height: CuratedGiftBoxCard.mediaHeight * scale,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12 * scale),
              child: ColoredBox(
                color: _mediaFill,
                child: Column(
                  children: <Widget>[
                    SizedBox(
                      width: CuratedGiftBoxCard.cardWidth * scale,
                      height: CuratedGiftBoxCard.photoHeight * scale,
                      child: ProductCardImageSlider(
                        images: ProductImageGallery.forProduct(
                          primary: box.photo,
                          existing: box.imageAssets,
                        ),
                        width: CuratedGiftBoxCard.cardWidth * scale,
                        height: CuratedGiftBoxCard.photoHeight * scale,
                        fit: BoxFit.fill,
                        showDots: true,
                      ),
                    ),
                    SizedBox(
                      height: CuratedGiftBoxCard.quantityHeight * scale,
                      child: Padding(
                        padding: EdgeInsets.only(left: 6 * scale),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Flexible(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    box.quantity,
                                    maxLines: 1,
                                    softWrap: false,
                                    overflow: TextOverflow.clip,
                                    style: _interStyle(
                                      scale: scale,
                                      size: 9,
                                      weight: FontWeight.w700,
                                      lineHeight: 11,
                                      color: _textColor,
                                    ),
                                  ),
                                  if (box.volume != null)
                                    Text(
                                      box.volume!,
                                      maxLines: 1,
                                      softWrap: false,
                                      overflow: TextOverflow.clip,
                                      style: _interStyle(
                                        scale: scale,
                                        size: 9,
                                        weight: FontWeight.w400,
                                        lineHeight: 11,
                                        color: _textColor,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            _AddButton(box: box, scale: scale),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: _mediaBorder, width: 1 * scale),
                  borderRadius: BorderRadius.circular(12 * scale),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static const Color _textColor = Color(0xFF303333);
}

/// `Add to cart` (`10:5761` …): 57 × 36 green-outlined button.
class _AddButton extends StatelessWidget {
  const _AddButton({required this.box, required this.scale});

  final CuratedGiftBox box;
  final double scale;

  static const Color _green = Color(0xFF579C42);

  @override
  Widget build(BuildContext context) {
    return AddQuantityButton(
      productId: box.id,
      thumbnailAsset: box.photo,
      productName: box.name,
      productPrice: box.price,
      productMrp: box.originalPrice,
      productUnit: box.quantity,
      controller: CartScope.read(context),
      width: 57 * scale,
      height: 36 * scale,
      borderColor: _green,
      textColor: _green,
      borderWidth: 1 * scale,
      borderRadius: 8 * scale,
      fontFamily: 'Inter',
      fontSize: 12 * scale,
      fontWeight: FontWeight.w700,
      lineHeight: 15 * scale,
      optionsCount: box.hasOptions ? 3 : null,
      optionsFontSize: 8 * scale,
      optionsLineHeight: 10 * scale,
    );
  }
}

/// `Price` (`10:5763` …): current price (optionally highlighted) + MRP.
class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.box, required this.scale});

  final CuratedGiftBox box;
  final double scale;

  static const Color _textColor = Color(0xFF303333);
  static const Color _mrpColor = Color(0xFF78808B);
  static const Color _highlight = Color(0xFFF8D961);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: CuratedGiftBoxCard.cardWidth * scale,
      height: CuratedGiftBoxCard.priceHeight * scale,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Container(
            height: 23 * scale,
            padding: EdgeInsets.symmetric(
              horizontal: box.highlightPrice ? 2 * scale : 0,
            ),
            color: box.highlightPrice ? _highlight : const Color(0x00000000),
            child: Text(
              box.price,
              maxLines: 1,
              softWrap: false,
              style: _interStyle(
                scale: scale,
                size: 19,
                weight: FontWeight.w700,
                lineHeight: 23,
                color: _textColor,
              ),
            ),
          ),
          SizedBox(width: 3 * scale),
          if (box.originalPrice != null)
            Flexible(
              child: Text(
                box.originalPrice!,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.clip,
                style: _interStyle(
                  scale: scale,
                  size: 9,
                  weight: FontWeight.w400,
                  lineHeight: 11,
                  color: _mrpColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// `Rating` (`10:5769` …): star string + review count.
class _RatingRow extends StatelessWidget {
  const _RatingRow({required this.box, required this.scale});

  final CuratedGiftBox box;
  final double scale;

  static const Color _starColor = Color(0xFFF7CB49);
  static const Color _reviewColor = Color(0xFF78808B);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: CuratedGiftBoxCard.ratingHeight * scale,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          ConstrainedBox(
            // Figma `Stars` text box is 63 wide; pin the minimum so the
            // review count starts at x66 even if glyph metrics differ.
            constraints: BoxConstraints(minWidth: 63 * scale),
            child: Text(
              box.stars,
              maxLines: 1,
              softWrap: false,
              style: _interStyle(
                scale: scale,
                size: 13,
                weight: FontWeight.w400,
                lineHeight: 16,
                color: _starColor,
                letterSpacing: -1,
              ),
            ),
          ),
          SizedBox(width: 3 * scale),
          if (box.reviewCount.isNotEmpty)
            Text(
              box.reviewCount,
              maxLines: 1,
              softWrap: false,
              style: _interStyle(
                scale: scale,
                size: 7,
                weight: FontWeight.w400,
                lineHeight: 8,
                color: _reviewColor,
              ),
            ),
        ],
      ),
    );
  }
}

/// `Delivery and stock` (`10:5772` …): timer + delivery time (+ stock).
class _DeliveryRow extends StatelessWidget {
  const _DeliveryRow({required this.box, required this.scale});

  final CuratedGiftBox box;
  final double scale;

  static const Color _color = Color(0xFF78808B);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: CuratedGiftBoxCard.deliveryHeight * scale,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          SizedBox(
            width: 8 * scale,
            height: 8 * scale,
            child: Image.asset(
              'assets/shop/curated_gift_boxes/icon_timer.png',
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(width: 3 * scale),
          Flexible(
            child: ConstrainedBox(
              // Figma `Delivery time` text box is 27 wide; pin the minimum so
              // the battery/stock icons keep their exact x offsets.
              constraints: BoxConstraints(minWidth: 27 * scale),
              child: Text(
                box.deliveryTime,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.clip,
                style: _interStyle(
                  scale: scale,
                  size: 8,
                  weight: FontWeight.w700,
                  lineHeight: 10,
                  color: _color,
                ),
              ),
            ),
          ),
          if (box.stock != null) ...<Widget>[
            SizedBox(width: 3 * scale),
            SizedBox(
              width: 14 * scale,
              height: 14 * scale,
              child: Image.asset(
                'assets/shop/curated_gift_boxes/icon_battery_low.png',
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(width: 3 * scale),
            Text(
              box.stock!,
              maxLines: 1,
              softWrap: false,
              style: _interStyle(
                scale: scale,
                size: 8,
                weight: FontWeight.w400,
                lineHeight: 10,
                color: _color,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// `Explore category` (`10:5775` …): small green chip, top-aligned label.
class _ExploreChip extends StatelessWidget {
  const _ExploreChip({required this.box, required this.scale});

  final CuratedGiftBox box;
  final double scale;

  static const Color _fill = Color(0xFFE9FDEF);
  static const Color _border = Color(0xFFA3E6B5);
  static const Color _label = Color(0xFF607B71);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: CuratedGiftBoxCard.exploreHeight * scale,
      padding: EdgeInsets.symmetric(horizontal: 4 * scale),
      decoration: BoxDecoration(
        color: _fill,
        borderRadius: BorderRadius.circular(2 * scale),
      ),
      // Figma draws the 1px stroke inside without affecting the 4px padding,
      // so paint it as a foreground overlay instead of a layout border.
      foregroundDecoration: BoxDecoration(
        border: Border.all(color: _border, width: 1 * scale),
        borderRadius: BorderRadius.circular(2 * scale),
      ),
      child: Text(
        box.exploreLabel!,
        maxLines: 1,
        softWrap: false,
        style: _interStyle(
          scale: scale,
          size: 7,
          weight: FontWeight.w700,
          lineHeight: 8,
          color: _label,
        ),
      ),
    );
  }
}

/// Shared Inter text style helper. Figma line heights are expressed in
/// design pixels and converted to Flutter's fontSize multiplier.
TextStyle _interStyle({
  required double scale,
  required double size,
  required FontWeight weight,
  required double lineHeight,
  required Color color,
  double letterSpacing = 0,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontWeight: weight,
    fontSize: size * scale,
    height: lineHeight / size,
    letterSpacing: letterSpacing * scale,
    color: color,
  );
}

/// One product card's exact Figma data. No invented values: every string,
/// price, count and label comes from the corresponding text node.
class CuratedGiftBox {
  const CuratedGiftBox({
    required this.id,
    required this.photo,
    this.imageAssets = const <String>[],
    required this.quantity,
    required this.price,
    required this.name,
    required this.stars,
    required this.deliveryTime,
    required this.cardHeight,
    this.volume,
    this.originalPrice,
    this.offer,
    this.reviewCount = '',
    this.stock,
    this.exploreLabel,
    this.highlightPrice = false,
    this.hasOptions = false,
  });

  /// Figma card node id (stable identifier for tests/data sources).
  final String id;

  /// Exported `Product photograph` sprite crop.
  final String photo;

  final List<String> imageAssets;

  /// `Quantity` text (`150 g`, `181.5 g`, …).
  final String quantity;

  /// Optional second `Pack size` line (`15 pcs`).
  final String? volume;

  /// `Price amount` text (with the ₹ glyph as in Figma).
  final String price;

  /// Optional `Original price` text.
  final String? originalPrice;

  /// Optional `Offer` text.
  final String? offer;

  /// `Product name`, with Figma's rendered line breaks made explicit.
  final String name;

  /// `Stars` text (`★★★★◐`).
  final String stars;

  /// `Review count`; empty when the Figma text node is empty.
  final String reviewCount;

  /// `Delivery time` text.
  final String deliveryTime;

  /// Optional `Stock remaining` text.
  final String? stock;

  /// Optional `Explore category` label.
  final String? exploreLabel;

  /// Whether the `Current price` frame has the `#F8D961` highlight.
  final bool highlightPrice;

  /// Whether the ADD button shows the `3 options` line.
  final bool hasOptions;

  /// Exact Figma card height (hug height), in design units.
  final double cardHeight;
}

/// Figma `Gift selection` row (`10:5752`), in layer order.
const List<CuratedGiftBox> kGiftSelection = <CuratedGiftBox>[
  CuratedGiftBox(
    id: '10:5753',
    photo: 'assets/shop/curated_gift_boxes/product_kitkat_gift_pack.png',
    quantity: '181.5 g',
    volume: '15 pcs',
    price: '₹149',
    originalPrice: '₹200',
    offer: '25% OFF on MRP',
    name: 'Nestlé KitKat 2F\nMini Chocolate\nGift Pack',
    stars: '★★★★◐',
    reviewCount: '17,725',
    deliveryTime: '8 mins',
    exploreLabel: 'See more like this ▸',
    cardHeight: 309,
  ),
  CuratedGiftBox(
    id: '10:5777',
    photo: 'assets/shop/curated_gift_boxes/product_farmley_date_bites.png',
    quantity: '200 g',
    price: '₹331',
    originalPrice: '₹425',
    offer: '22% OFF on MRP',
    name: 'Farmley Classic\nDelight Date Bites',
    stars: '★★★★◐',
    reviewCount: '22,432',
    deliveryTime: '8 mins',
    exploreLabel: 'All Dates ▸',
    hasOptions: true,
    cardHeight: 294,
  ),
  CuratedGiftBox(
    id: '10:5801',
    photo:
        'assets/shop/curated_gift_boxes/product_beyond_snack_banana_chips.png',
    quantity: '100 g',
    price: '₹72',
    originalPrice: '₹80',
    offer: '10% OFF on MRP',
    name: 'Beyond Snack\nNendran Banana\nChips Party Pack',
    stars: '★★★★◐',
    reviewCount: '10,803',
    deliveryTime: '8 mins',
    stock: '3 left',
    exploreLabel: 'See more like this ▸',
    cardHeight: 309,
  ),
];

/// Figma `More gift boxes` row (`10:5826`), in layer order.
///
/// The third Figma card (`10:5871`) contains an absolutely-positioned
/// `Explore category` frame at y = 291, outside the card's 262px clip, so it
/// is invisible and intentionally not rendered.
const List<CuratedGiftBox> kMoreGiftBoxes = <CuratedGiftBox>[
  CuratedGiftBox(
    id: '10:5827',
    photo: 'assets/shop/curated_gift_boxes/product_4700bc_nutty.png',
    quantity: '150 g',
    price: '₹177',
    originalPrice: '₹250',
    offer: 'Lowest in 30 days',
    name: '4700BC Nutty',
    stars: '★★★★◐',
    deliveryTime: '8 mins',
    highlightPrice: true,
    hasOptions: true,
    cardHeight: 261,
  ),
  CuratedGiftBox(
    id: '10:5849',
    photo: 'assets/shop/curated_gift_boxes/product_open_secret.png',
    quantity: '121 g',
    price: '₹249',
    originalPrice: '₹350',
    offer: 'Lowest in 30 days',
    name: 'Open Secret',
    stars: '★★★★◐',
    deliveryTime: '8 mins',
    highlightPrice: true,
    hasOptions: true,
    cardHeight: 261,
  ),
  CuratedGiftBox(
    id: '10:5871',
    photo: 'assets/shop/curated_gift_boxes/product_bakers_dozen_dark_chocolate.png',
    quantity: '100 g',
    price: '₹119',
    name: 'The Baker’s Dozen\nDark Chocolate',
    stars: '★★★★◐',
    deliveryTime: '8 mins',
    hasOptions: true,
    cardHeight: 262,
  ),
];
