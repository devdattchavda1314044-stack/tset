import 'package:flutter/material.dart';

import 'christmas_card_image_slider.dart';
import 'christmas_service_provider.dart';
import 'christmas_services_style.dart';

/// One service provider card, replacing the product card from the reference.
///
/// The card is drawn on a 112 unit-wide canvas and receives its own scale from
/// the carousel, so the image, footer, typography and controls all grow together
/// on wider screens. A full-width white footer holds the outlined View button,
/// followed by provider details on the dark-green content surface.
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildMedia(provider, scale),
          SizedBox(height: 5 * scale),
          _buildPrice(provider, scale),
          SizedBox(height: 2 * scale),
          _buildProviderName(provider, scale),
          SizedBox(height: 2 * scale),
          _buildDescription(provider, scale),
          SizedBox(height: 4 * scale),
          _buildTags(provider, scale),
          SizedBox(height: 3 * scale),
          _buildRating(provider, scale),
          SizedBox(height: 2 * scale),
          _buildAvailability(provider, scale),
          const Spacer(),
          _buildRelatedButton(provider, scale),
          SizedBox(height: 2 * scale),
        ],
      ),
    );
  }

  Widget _buildMedia(ChristmasServiceProvider provider, double scale) {
    return SizedBox(
      width: ChristmasServicesStyle.cardWidth * scale,
      height: ChristmasServicesStyle.cardMediaHeight * scale,
      child: Column(
        children: <Widget>[
          SizedBox(
            width: ChristmasServicesStyle.cardWidth * scale,
            height: ChristmasServicesStyle.cardImageHeight * scale,
            child: Stack(
              children: <Widget>[
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(
                        ChristmasServicesStyle.cardImageRadius * scale,
                      ),
                    ),
                    child: ChristmasCardImageSlider(
                      images: provider.imageAssets,
                      width: ChristmasServicesStyle.cardWidth * scale,
                      height: ChristmasServicesStyle.cardImageHeight * scale,
                      scale: scale,
                    ),
                  ),
                ),
                Positioned(
                  top: 4 * scale,
                  right: 4 * scale,
                  child: Semantics(
                    button: true,
                    label: _wishlisted
                        ? 'Remove ${provider.providerName} from wishlist'
                        : 'Add ${provider.providerName} to wishlist',
                    child: GestureDetector(
                      onTap: _toggleWishlist,
                      behavior: HitTestBehavior.opaque,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 24 * scale,
                        height: 24 * scale,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF0A2620)
                              .withValues(alpha: 0.78),
                          border: Border.all(
                            color: ChristmasServicesStyle.gold.withValues(
                              alpha: 0.65,
                            ),
                            width: 0.7 * scale,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          _wishlisted
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 13.5 * scale,
                          color: _wishlisted
                              ? const Color(0xFFFF7E7E)
                              : ChristmasServicesStyle.cream,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: ChristmasServicesStyle.cardWidth * scale,
            height: ChristmasServicesStyle.cardFooterHeight * scale,
            padding: EdgeInsets.all(4 * scale),
            decoration: BoxDecoration(
              color: ChristmasServicesStyle.whiteSurface,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(
                  ChristmasServicesStyle.cardImageRadius * scale,
                ),
              ),
            ),
            child: _ViewButton(
              scale: scale,
              onTap: () => _showSampleMessage(
                'Sample listing. Booking will be enabled with live providers.',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrice(ChristmasServiceProvider provider, double scale) {
    final int? price = provider.startingPrice;
    return SizedBox(
      width: ChristmasServicesStyle.cardWidth * scale,
      height: 22 * scale,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: <Widget>[
            if (price != null) ...<Widget>[
              Text(
                'From ',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 8 * scale,
                  fontWeight: FontWeight.w500,
                  color: ChristmasServicesStyle.mutedGreen,
                ),
              ),
              Text(
                '₹${_formatPrice(price)}',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16 * scale,
                  fontWeight: FontWeight.w700,
                  color: ChristmasServicesStyle.goldLight,
                ),
              ),
            ] else
              Text(
                'On request',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 11 * scale,
                  fontWeight: FontWeight.w700,
                  color: ChristmasServicesStyle.goldLight,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildProviderName(ChristmasServiceProvider provider, double scale) {
    return SizedBox(
      width: ChristmasServicesStyle.cardWidth * scale,
      height: 33 * scale,
      child: Text(
        provider.providerName,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 12.5 * scale,
          height: 1.24,
          fontWeight: FontWeight.w600,
          color: ChristmasServicesStyle.cream,
        ),
      ),
    );
  }

  Widget _buildDescription(ChristmasServiceProvider provider, double scale) {
    return SizedBox(
      width: ChristmasServicesStyle.cardWidth * scale,
      height: 24 * scale,
      child: Text(
        provider.description,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 9 * scale,
          height: 1.28,
          fontWeight: FontWeight.w400,
          color: ChristmasServicesStyle.mutedGreen,
        ),
      ),
    );
  }

  Widget _buildTags(ChristmasServiceProvider provider, double scale) {
    if (provider.tags.isEmpty) {
      return SizedBox(height: 19 * scale);
    }

    return SizedBox(
      width: ChristmasServicesStyle.cardWidth * scale,
      height: 19 * scale,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            for (
              int index = 0;
              index < provider.tags.length;
              index++
            ) ...<Widget>[
              if (index > 0) SizedBox(width: 3.5 * scale),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 4.2 * scale,
                  vertical: 2.4 * scale,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: ChristmasServicesStyle.gold.withValues(alpha: 0.52),
                    width: 0.6 * scale,
                  ),
                  borderRadius: BorderRadius.circular(3 * scale),
                ),
                child: Text(
                  provider.tags[index],
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 7.9 * scale,
                    height: 1.16,
                    fontWeight: FontWeight.w500,
                    color: ChristmasServicesStyle.goldLight,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRating(ChristmasServiceProvider provider, double scale) {
    return SizedBox(
      width: ChristmasServicesStyle.cardWidth * scale,
      height: 17 * scale,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            for (int index = 0; index < 5; index++)
              Icon(
                _starFor(provider.rating, index),
                size: 10.5 * scale,
                color: ChristmasServicesStyle.goldLight,
              ),
            SizedBox(width: 3 * scale),
            Text(
              '${provider.rating.toStringAsFixed(1)} (${provider.reviewCount})',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 8 * scale,
                height: 1.1,
                fontWeight: FontWeight.w500,
                color: ChristmasServicesStyle.mutedCream,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailability(ChristmasServiceProvider provider, double scale) {
    return SizedBox(
      width: ChristmasServicesStyle.cardWidth * scale,
      height: 16 * scale,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.schedule_rounded,
              size: 10 * scale,
              color: ChristmasServicesStyle.mutedGreen,
            ),
            SizedBox(width: 2.5 * scale),
            Text(
              provider.availability,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 8 * scale,
                height: 1.1,
                fontWeight: FontWeight.w400,
                color: ChristmasServicesStyle.mutedGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRelatedButton(ChristmasServiceProvider provider, double scale) {
    return GestureDetector(
      onTap: () => _showSampleMessage(
        'Sample data. A full listing can be connected later.',
      ),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 22 * scale,
        padding: EdgeInsets.symmetric(horizontal: 5.5 * scale),
        decoration: BoxDecoration(
          color: ChristmasServicesStyle.relatedFill,
          border: Border.all(
            color: ChristmasServicesStyle.relatedBorder,
            width: 0.8 * scale,
          ),
          borderRadius: BorderRadius.circular(3.6 * scale),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Flexible(
              child: Text(
                provider.relatedLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 7.6 * scale,
                  height: 1.1,
                  fontWeight: FontWeight.w500,
                  color: ChristmasServicesStyle.cream,
                ),
              ),
            ),
            SizedBox(width: 2 * scale),
            Icon(
              Icons.chevron_right_rounded,
              size: 11.5 * scale,
              color: ChristmasServicesStyle.goldLight,
            ),
          ],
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
                fontSize: 8.6 * scale,
                height: 1,
                letterSpacing: 0.7 * scale,
                fontWeight: FontWeight.w700,
                color: ChristmasServicesStyle.bookingGreen,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

IconData _starFor(double rating, int index) {
  final double value = rating - index;
  if (value >= 1) {
    return Icons.star_rounded;
  }
  if (value >= 0.5) {
    return Icons.star_half_rounded;
  }
  return Icons.star_outline_rounded;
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
