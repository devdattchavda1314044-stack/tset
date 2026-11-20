import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../models/deck_up_product_model.dart';
import 'deck_up_ticket.dart';

class DeckUpProductCard extends StatefulWidget {
  const DeckUpProductCard({
    super.key,
    required this.product,
    required this.scale,
    this.onAdd,
    this.onWishlistToggle,
    this.onTap,
  });

  final DeckUpProductModel product;
  final double scale;
  final VoidCallback? onAdd;
  final ValueChanged<bool>? onWishlistToggle;
  final VoidCallback? onTap;

  static const double cardWidth = 296.0;
  static const double cardHeight = 1118.0;

  @override
  State<DeckUpProductCard> createState() => _DeckUpProductCardState();
}

class _DeckUpProductCardState extends State<DeckUpProductCard> {
  bool _isWishlisted = false;
  int _addCount = 0;

  static const String heartIcon = 'assets/startup/top_buys/icons/heart_icon.svg';
  static const String clockIcon = 'assets/startup/top_buys/icons/clock_delivery.svg';
  static const String stockIcon = 'assets/startup/top_buys/icons/stock_indicator.svg';
  static const String chevronDiscoveryIcon = 'assets/startup/top_buys/icons/chevron_discovery.svg';
  static const String badgePercentIcon = 'assets/startup/deck_up_your_home/icons/badge_percent.svg';

  @override
  Widget build(BuildContext context) {
    final double s = widget.scale;
    final DeckUpProductModel p = widget.product;

    return GestureDetector(
      onTap: widget.onTap,
      child: SizedBox(
        width: DeckUpProductCard.cardWidth * s,
        height: DeckUpProductCard.cardHeight * s,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            // Media container (296 × 424)
            Positioned(
              left: 0,
              top: 0,
              width: 296 * s,
              height: 424 * s,
              child: _buildMedia(s, p),
            ),

            // Overlapping "ADD" button at x=166, y=320, w=140, h=112
            Positioned(
              left: 166 * s,
              top: 320 * s,
              width: 140 * s,
              height: 112 * s,
              child: _buildAddButton(s),
            ),

            // Product information below media at x=0, y=438, w=296
            Positioned(
              left: 0,
              top: 438 * s,
              width: 296 * s,
              child: _buildProductInfo(s, p),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMedia(double s, DeckUpProductModel p) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8FC),
        borderRadius: BorderRadius.circular(22 * s),
        border: Border.all(
          color: const Color(0xFFE6E7EE),
          width: 2 * s,
        ),
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: <Widget>[
          // Top photo (296 × 336)
          Positioned(
            left: 0,
            top: 0,
            width: 296 * s,
            height: 336 * s,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20 * s),
                topRight: Radius.circular(20 * s),
              ),
              child: Image.asset(
                p.imageAsset,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),

          // Image pagination dots at x=17, y=291
          Positioned(
            left: 17 * s,
            top: 291 * s,
            width: 115 * s,
            height: 28 * s,
            child: _buildPaginationDots(s),
          ),

          // Save / Wishlist heart icon at x=237, y=30
          Positioned(
            left: 237 * s,
            top: 30 * s,
            width: 31 * s,
            height: 30 * s,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isWishlisted = !_isWishlisted;
                });
                widget.onWishlistToggle?.call(_isWishlisted);
              },
              child: SvgPicture.asset(
                heartIcon,
                colorFilter: _isWishlisted
                    ? const ColorFilter.mode(Color(0xFFE53935), BlendMode.srcIn)
                    : null,
              ),
            ),
          ),

          // Pack quantity text at x=23, y=364
          Positioned(
            left: 23 * s,
            top: 364 * s,
            child: Text(
              p.packQuantity,
              style: TextStyle(
                fontFamily: 'Nunito Sans',
                fontWeight: FontWeight.w800,
                fontSize: 28 * s,
                color: const Color(0xFF383838),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaginationDots(double s) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: <Widget>[
        Positioned(
          left: 0,
          top: 1 * s,
          width: 26 * s,
          height: 26 * s,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF33363C),
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFACB0BC),
                width: 3 * s,
              ),
            ),
          ),
        ),
        Positioned(
          left: 33 * s,
          top: 6 * s,
          width: 17 * s,
          height: 17 * s,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0xFFBFC1C9),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          left: 66 * s,
          top: 9 * s,
          width: 11 * s,
          height: 11 * s,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0xFFD9DBE0),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          left: 95 * s,
          top: 9 * s,
          width: 11 * s,
          height: 11 * s,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0xFFD9DBE0),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddButton(double s) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24 * s),
      elevation: 0,
      child: InkWell(
        onTap: () {
          setState(() {
            _addCount++;
          });
          widget.onAdd?.call();
        },
        borderRadius: BorderRadius.circular(24 * s),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24 * s),
            border: Border.all(
              color: const Color(0xFF33831C),
              width: 2 * s,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            _addCount > 0 ? 'ADD ($_addCount)' : 'ADD',
            style: TextStyle(
              fontFamily: 'Nunito Sans',
              fontWeight: FontWeight.w800,
              fontSize: (_addCount > 0 ? 24 : 31) * s,
              color: const Color(0xFF33831C),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductInfo(double s, DeckUpProductModel p) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // 0. Unit price
        if (p.unitPrice != null)
          Text(
            p.unitPrice!,
            style: TextStyle(
              fontFamily: 'Nunito Sans',
              fontWeight: FontWeight.w600,
              fontSize: 27 * s,
              height: 38 / 27,
              color: const Color(0xFF626C7E),
            ),
          )
        else
          SizedBox(height: 33 * s),
        SizedBox(height: 8 * s),

        // 1. Price row
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              if (p.hasPriceDropTicket)
                DeckUpTicket(price: p.price, scale: s)
              else
                Text(
                  p.price,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w900,
                    fontSize: 48 * s,
                    height: 56 / 48,
                    color: const Color(0xFF363636),
                  ),
                ),
              SizedBox(width: 12 * s),
              Text(
                p.originalPrice,
                style: TextStyle(
                  fontFamily: 'Nunito Sans',
                  fontWeight: FontWeight.w400,
                  fontSize: 26 * s,
                  color: const Color(0xFF626C7E),
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8 * s),

        // 2. Offer & title
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              p.offerText,
              style: TextStyle(
                fontFamily: 'Nunito Sans',
                fontWeight: FontWeight.w800,
                fontSize: 26 * s,
                height: 34 / 26,
                color: const Color(0xFF2873DE),
              ),
            ),
            SizedBox(height: 1 * s),
            Text(
              p.title,
              style: TextStyle(
                fontFamily: 'Nunito Sans',
                fontWeight: FontWeight.w600,
                fontSize: 32 * s,
                height: 42 / 32,
                color: const Color(0xFF343438),
              ),
            ),
          ],
        ),
        SizedBox(height: 8 * s),

        // 3. Product feature tags
        if (p.featureTags.isNotEmpty) ...<Widget>[
          Wrap(
            spacing: 10 * s,
            runSpacing: 8 * s,
            children: p.featureTags.map((String tag) {
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10 * s,
                  vertical: 4 * s,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAF6E7),
                  borderRadius: BorderRadius.circular(8 * s),
                  border: Border.all(
                    color: const Color(0xFFDCD6C5),
                    width: 1 * s,
                  ),
                ),
                child: Text(
                  tag,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w700,
                    fontSize: 30 * s,
                    height: 41 / 30,
                    color: const Color(0xFF66541D),
                  ),
                ),
              );
            }).toList(),
          ),
          SizedBox(height: 8 * s),
        ],

        // 4. Promotion (e.g. "3% OFF" with badge percent)
        if (p.promotionText != null) ...<Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SvgPicture.asset(
                badgePercentIcon,
                width: 27 * s,
                height: 27 * s,
              ),
              SizedBox(width: 7 * s),
              Text(
                p.promotionText!,
                style: TextStyle(
                  fontFamily: 'Nunito Sans',
                  fontWeight: FontWeight.w400,
                  fontSize: 28 * s,
                  color: const Color(0xFF626C7E),
                ),
              ),
            ],
          ),
          SizedBox(height: 8 * s),
        ],

        // 5. Delivery and stock
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SvgPicture.asset(
                clockIcon,
                width: 21 * s,
                height: 23 * s,
              ),
              SizedBox(width: 5 * s),
              Text(
                p.deliveryTime,
                style: TextStyle(
                  fontFamily: 'Nunito Sans',
                  fontWeight: FontWeight.w800,
                  fontSize: 23 * s,
                  color: const Color(0xFF626C7E),
                ),
              ),
              if (p.stockCount != null) ...<Widget>[
                SizedBox(width: 20 * s),
                SvgPicture.asset(
                  stockIcon,
                  width: 40 * s,
                  height: 23 * s,
                ),
                SizedBox(width: 6 * s),
                Text(
                  p.stockCount!,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w800,
                    fontSize: 23 * s,
                    color: const Color(0xFF626C7E),
                  ),
                ),
              ],
            ],
          ),
        ),
        SizedBox(height: 12 * s),

        // 6. Discovery action button
        Container(
          padding: EdgeInsets.symmetric(horizontal: 11 * s),
          height: 51 * s,
          decoration: BoxDecoration(
            color: const Color(0xFFE9FFEF),
            borderRadius: BorderRadius.circular(12 * s),
            border: Border.all(
              color: const Color(0xFFB6E4C0),
              width: 1 * s,
            ),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Text(
                  p.discoveryActionLabel,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w600,
                    fontSize: 24 * s,
                    color: const Color(0xFF465263),
                  ),
                ),
                SizedBox(width: 13 * s),
                SvgPicture.asset(
                  chevronDiscoveryIcon,
                  width: 10 * s,
                  height: 16 * s,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
