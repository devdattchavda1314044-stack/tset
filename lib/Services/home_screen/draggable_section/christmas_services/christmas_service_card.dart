import 'package:flutter/material.dart';

import 'christmas_card_image_slider.dart';
import 'christmas_service_provider.dart';
import 'christmas_services_style.dart';

/// One service provider card in the Christmas Services carousel.
///
/// The 112 unit-wide card scales from the carousel width while keeping a white
/// production-card surface: full-bleed image, gallery controls, provider copy,
/// rating/location, divider and a compact price/action row.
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
  int _imageIndex = 0;

  @override
  bool get wantKeepAlive => true;

  @override
  void didUpdateWidget(covariant ChristmasServiceCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.provider.id != widget.provider.id) {
      _wishlisted = false;
      _imageIndex = 0;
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
              _buildGalleryControls(provider, scale),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    ChristmasServicesStyle.cardContentInset * scale,
                    4 * scale,
                    ChristmasServicesStyle.cardContentInset * scale,
                    7 * scale,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(
                        height: 22 * scale,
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
                        height: 20 * scale,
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
                      SizedBox(height: 5 * scale),
                      _buildRating(provider, scale),
                      SizedBox(height: 3 * scale),
                      _buildLocation(scale),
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
      child: ChristmasCardImageSlider(
        images: provider.imageAssets,
        width: ChristmasServicesStyle.cardWidth * scale,
        height: ChristmasServicesStyle.cardImageHeight * scale,
        scale: scale,
        showOverlayDots: false,
        onPageChanged: (int index) {
          if (index != _imageIndex) {
            setState(() => _imageIndex = index);
          }
        },
      ),
    );
  }

  Widget _buildGalleryControls(
    ChristmasServiceProvider provider,
    double scale,
  ) {
    final int imageCount = provider.imageAssets.length;
    final int activeIndex = imageCount == 0
        ? 0
        : _imageIndex.clamp(0, imageCount - 1);

    return SizedBox(
      height: 18 * scale,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ChristmasServicesStyle.cardContentInset * scale,
        ),
        child: Row(
          children: <Widget>[
            _PaginationDots(
              count: imageCount,
              currentIndex: activeIndex,
              scale: scale,
            ),
            const Spacer(),
            Semantics(
              button: true,
              label: _wishlisted
                  ? 'Remove ${provider.providerName} from wishlist'
                  : 'Add ${provider.providerName} to wishlist',
              child: GestureDetector(
                onTap: _toggleWishlist,
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  width: 20 * scale,
                  height: 18 * scale,
                  child: Icon(
                    _wishlisted
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: 11.8 * scale,
                    color: _wishlisted
                        ? const Color(0xFFE24A4A)
                        : ChristmasServicesStyle.cardMuted,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRating(ChristmasServiceProvider provider, double scale) {
    return SizedBox(
      height: 15 * scale,
      child: Row(
        children: <Widget>[
          Container(
            height: 14 * scale,
            padding: EdgeInsets.symmetric(horizontal: 3.2 * scale),
            decoration: BoxDecoration(
              color: ChristmasServicesStyle.bookingGreen,
              borderRadius: BorderRadius.circular(3.2 * scale),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  Icons.star_rounded,
                  size: 7.4 * scale,
                  color: Colors.white,
                ),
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
          ),
          SizedBox(width: 4 * scale),
          Flexible(
            child: Text(
              '(${provider.reviewCount})',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 7.2 * scale,
                fontWeight: FontWeight.w400,
                height: 1,
                color: ChristmasServicesStyle.cardMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocation(double scale) {
    return SizedBox(
      height: 13 * scale,
      child: Row(
        children: <Widget>[
          Icon(
            Icons.location_on_outlined,
            size: 8.6 * scale,
            color: ChristmasServicesStyle.cardMuted,
          ),
          SizedBox(width: 2 * scale),
          Text(
            'Near you',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 7.2 * scale,
              fontWeight: FontWeight.w400,
              height: 1,
              color: ChristmasServicesStyle.cardMuted,
            ),
          ),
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

class _PaginationDots extends StatelessWidget {
  const _PaginationDots({
    required this.count,
    required this.currentIndex,
    required this.scale,
  });

  final int count;
  final int currentIndex;
  final double scale;

  @override
  Widget build(BuildContext context) {
    if (count == 0) {
      return const SizedBox.shrink();
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int index = 0; index < count; index++)
          Padding(
            padding: EdgeInsets.only(
              right: index == count - 1 ? 0 : 2.6 * scale,
            ),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 170),
              curve: Curves.easeOutCubic,
              width: (index == currentIndex ? 5 : 3.8) * scale,
              height: (index == currentIndex ? 5 : 3.8) * scale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: index == currentIndex
                    ? ChristmasServicesStyle.bookingGreen
                    : ChristmasServicesStyle.cardDotInactive,
              ),
            ),
          ),
      ],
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
                color: ChristmasServicesStyle.bookingGreen,
                width: 0.9 * scale,
              ),
              borderRadius: BorderRadius.circular(5 * scale),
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
