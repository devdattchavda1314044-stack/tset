import 'package:flutter/material.dart';

import 'christmas_card_image_slider.dart';
import 'christmas_service_provider.dart';
import 'christmas_services_data.dart';
import 'christmas_services_style.dart';

/// One service provider card in the Christmas Services carousel.
///
/// The 112 unit-wide card scales from the carousel width while keeping a white
/// production-card surface: a full-bleed image with overlay gallery controls and
/// wishlist, a category/rating row, provider copy, divider and a compact
/// price/action row.
class ChristmasServiceCard extends StatefulWidget {
  const ChristmasServiceCard({
    super.key,
    required this.provider,
    required this.scale,
  });

  final ChristmasServiceProvider provider;
  final double scale;

  static const double cardWidth = ChristmasServicesStyle.cardWidth;
  static const double cardHeight = ChristmasServicesStyle.cardHeight;

  @override
  State<ChristmasServiceCard> createState() => _ChristmasServiceCardState();
}

class _ChristmasServiceCardState extends State<ChristmasServiceCard>
    with AutomaticKeepAliveClientMixin<ChristmasServiceCard> {
  bool _wishlisted = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void didUpdateWidget(covariant ChristmasServiceCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.provider.id != widget.provider.id) {
      _wishlisted = false;
    }
  }

  void _showSampleMessage(String message) {
    final ScaffoldMessengerState? messenger = ScaffoldMessenger.maybeOf(
      context,
    );
    if (messenger == null) {
      return;
    }
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(milliseconds: 1700),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _toggleWishlist() {
    setState(() => _wishlisted = !_wishlisted);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final double scale = widget.scale;
    final ChristmasServiceProvider provider = widget.provider;

    return SizedBox(
      width: ChristmasServicesStyle.cardWidth * scale,
      height: ChristmasServicesStyle.cardHeight * scale,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ChristmasServicesStyle.cardSurface,
          borderRadius: BorderRadius.circular(
            ChristmasServicesStyle.cardCornerRadius * scale,
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: ChristmasServicesStyle.cardShadow,
              blurRadius: 8 * scale,
              offset: Offset(0, 3 * scale),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(
            ChristmasServicesStyle.cardCornerRadius * scale,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _buildMedia(provider, scale),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    ChristmasServicesStyle.cardContentInset * scale,
                    7 * scale,
                    ChristmasServicesStyle.cardContentInset * scale,
                    7 * scale,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      _buildCategoryRow(provider, scale),
                      SizedBox(height: 3 * scale),
                      SizedBox(
                        height: 20 * scale,
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            provider.providerName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 8.4 * scale,
                              fontWeight: FontWeight.w600,
                              height: 1.18,
                              color: ChristmasServicesStyle.cardTitle,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 2 * scale),
                      SizedBox(
                        height: 18 * scale,
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            provider.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 7.2 * scale,
                              fontWeight: FontWeight.w400,
                              height: 1.25,
                              color: ChristmasServicesStyle.cardMuted,
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: 0.8 * scale,
                        color: ChristmasServicesStyle.cardDivider,
                      ),
                      SizedBox(height: 6 * scale),
                      _buildFooter(provider, scale),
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

  Widget _buildMedia(ChristmasServiceProvider provider, double scale) {
    return SizedBox(
      width: ChristmasServicesStyle.cardWidth * scale,
      height: ChristmasServicesStyle.cardImageHeight * scale,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          ChristmasCardImageSlider(
            images: provider.imageAssets,
            width: ChristmasServicesStyle.cardWidth * scale,
            height: ChristmasServicesStyle.cardImageHeight * scale,
            scale: scale,
          ),
          Positioned(
            top: 5 * scale,
            right: 5 * scale,
            child: _WishlistButton(
              scale: scale,
              providerName: provider.providerName,
              active: _wishlisted,
              onTap: _toggleWishlist,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryRow(ChristmasServiceProvider provider, double scale) {
    final String categoryName = ChristmasServicesData.categoryNameFor(
      provider.categoryId,
    );

    return SizedBox(
      height: 14 * scale,
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              categoryName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 7.0 * scale,
                fontWeight: FontWeight.w500,
                height: 1.1,
                letterSpacing: 0.2 * scale,
                color: ChristmasServicesStyle.cardMuted,
              ),
            ),
          ),
          SizedBox(width: 4 * scale),
          _RatingBadge(provider: provider, scale: scale),
        ],
      ),
    );
  }

  Widget _buildFooter(ChristmasServiceProvider provider, double scale) {
    final int? price = provider.startingPrice;

    return SizedBox(
      height: 28 * scale,
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Starts from',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 6.7 * scale,
                    fontWeight: FontWeight.w400,
                    height: 1,
                    color: ChristmasServicesStyle.cardMuted,
                  ),
                ),
                SizedBox(height: 1.6 * scale),
                Text(
                  price == null ? 'On request' : '₹${_formatPrice(price)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 9.8 * scale,
                    fontWeight: FontWeight.w600,
                    height: 1,
                    color: ChristmasServicesStyle.cardTitle,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 4 * scale),
          _ViewButton(
            scale: scale,
            onTap: () => _showSampleMessage(
              'Sample listing. Booking will be enabled with live providers.',
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge({required this.provider, required this.scale});

  final ChristmasServiceProvider provider;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 14 * scale,
      padding: EdgeInsets.symmetric(horizontal: 3.2 * scale),
      decoration: BoxDecoration(
        color: ChristmasServicesStyle.bookingGreen,
        borderRadius: BorderRadius.circular(3.2 * scale),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(Icons.star_rounded, size: 7.4 * scale, color: Colors.white),
          SizedBox(width: 1.2 * scale),
          Text(
            provider.rating.toStringAsFixed(1),
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 7.2 * scale,
              fontWeight: FontWeight.w600,
              height: 1,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _WishlistButton extends StatelessWidget {
  const _WishlistButton({
    required this.scale,
    required this.providerName,
    required this.active,
    required this.onTap,
  });

  final double scale;
  final String providerName;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: active
          ? 'Remove $providerName from wishlist'
          : 'Add $providerName to wishlist',
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: 24 * scale,
          height: 24 * scale,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.94),
            shape: BoxShape.circle,
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 4 * scale,
                offset: Offset(0, 1 * scale),
              ),
            ],
          ),
          child: Icon(
            active ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            size: 12.5 * scale,
            color: active
                ? const Color(0xFFE24A4A)
                : ChristmasServicesStyle.cardTitle,
          ),
        ),
      ),
    );
  }
}

class _ViewButton extends StatelessWidget {
  const _ViewButton({required this.scale, required this.onTap});

  final double scale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'View provider',
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: 35 * scale,
          height: 18 * scale,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: ChristmasServicesStyle.bookingGreen.withValues(
                  alpha: 0.45,
                ),
                width: 0.6 * scale,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Center(
              child: Text(
                'VIEW',
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 7.8 * scale,
                  height: 1,
                  letterSpacing: 0.25 * scale,
                  fontWeight: FontWeight.w600,
                  color: ChristmasServicesStyle.bookingGreen,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _formatPrice(int value) {
  final String digits = value.toString();
  if (digits.length <= 3) {
    return digits;
  }

  final String lastThree = digits.substring(digits.length - 3);
  final String leading = digits.substring(0, digits.length - 3);
  final StringBuffer buffer = StringBuffer();
  for (int index = 0; index < leading.length; index++) {
    if (index > 0 && (leading.length - index) % 2 == 0) {
      buffer.write(',');
    }
    buffer.write(leading[index]);
  }
  return '$buffer,$lastThree';
}
