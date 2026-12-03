import 'package:flutter/material.dart';

import 'christmas_service_card.dart';
import 'christmas_service_provider.dart';
import 'christmas_services_style.dart';

/// Lazy horizontal list of service provider cards.
///
/// The card width is derived from the live viewport width so exactly two cards
/// fit and a small slice of the third peeks in from the right. Every card then
/// scales its own contents from that width, keeping the 43% card-to-screen
/// ratio consistent across device widths.
class ChristmasServicesCarousel extends StatelessWidget {
  const ChristmasServicesCarousel({
    super.key,
    required this.providers,
    required this.scale,
  });

  final List<ChristmasServiceProvider> providers;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double viewportWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : ChristmasServicesStyle.referenceWidth * scale;
        final double cardScale = ChristmasServicesStyle.cardScaleFor(
          viewportWidth,
          scale,
        );

        return SizedBox(
          width: double.infinity,
          height: ChristmasServicesStyle.carouselHeightFor(cardScale, scale),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.only(
              left: ChristmasServicesStyle.horizontalInset * scale,
              right: ChristmasServicesStyle.horizontalInset * scale,
              top: ChristmasServicesStyle.carouselTopPadding * scale,
              bottom: ChristmasServicesStyle.carouselBottomPadding * scale,
            ),
            itemCount: providers.length,
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(width: ChristmasServicesStyle.cardGap * scale);
            },
            itemBuilder: (BuildContext context, int index) {
              return RepaintBoundary(
                child: ChristmasServiceCard(
                  provider: providers[index],
                  scale: cardScale,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
