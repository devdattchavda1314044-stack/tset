import 'package:flutter/material.dart';

import '../services_section_title.dart';
import 'services_trending_card.dart';
import 'services_trending_data.dart';

/// Horizontally scrolling "Trending Categories near you" row.
class ServicesTrendingCategoriesSection extends StatelessWidget {
  const ServicesTrendingCategoriesSection({super.key});

  /// Gap between the previous section's labels and this title in the reference.
  static const double topGap = 93;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : ServicesTrendingData.referenceWidth;
        final double scale = width / ServicesTrendingData.referenceWidth;
        final double cardWidth = ServicesTrendingData.cardWidth * scale;
        final double cardHeight = ServicesTrendingData.cardHeight * scale;
        final double listHeight =
            (ServicesTrendingData.cardHeight + // image
                ServicesTrendingData.imageToName +
                36 +
                ServicesTrendingData.nameToCount +
                28 +
                72) *
            scale;
        final MediaQueryData mq = MediaQuery.of(context);

        return MediaQuery(
          data: mq.copyWith(textScaler: TextScaler.noScaling),
          child: ColoredBox(
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.only(top: topGap * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  ServicesSectionTitle(
                    title: 'Trending Categories near you',
                    scale: scale,
                    showArrow: false,
                  ),
                  SizedBox(height: 46 * scale),
                  SizedBox(
                    height: listHeight,
                    child: ListView.separated(
                      primary: false,
                      scrollDirection: Axis.horizontal,
                      physics: const ClampingScrollPhysics(),
                      padding: EdgeInsets.symmetric(
                        horizontal:
                            ServicesTrendingData.horizontalInset * scale,
                      ),
                      itemCount: ServicesTrendingData.items.length,
                      separatorBuilder: (BuildContext context, int index) =>
                          SizedBox(width: ServicesTrendingData.cardGap * scale),
                      itemBuilder: (BuildContext context, int index) {
                        return ServicesTrendingCard(
                          item: ServicesTrendingData.items[index],
                          width: cardWidth,
                          height: cardHeight,
                          scale: scale,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
