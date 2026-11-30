import 'package:flutter/material.dart';

import '../services_section_title.dart';
import 'services_beauty_card.dart';
import 'services_beauty_data.dart';

/// Beauty and Grooming row: four image cards from the reference screenshot.
class ServicesBeautyAndGroomingSection extends StatelessWidget {
  const ServicesBeautyAndGroomingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : ServicesBeautyData.referenceWidth;
        final double scale = width / ServicesBeautyData.referenceWidth;
        final double cardWidth =
            (width -
                2 * ServicesBeautyData.horizontalInset * scale -
                (ServicesBeautyData.items.length - 1) *
                    ServicesBeautyData.cardGap *
                    scale) /
            ServicesBeautyData.items.length;
        final double cardHeight = ServicesBeautyData.cardHeight * scale;
        final MediaQueryData mq = MediaQuery.of(context);

        return MediaQuery(
          data: mq.copyWith(textScaler: TextScaler.noScaling),
          child: ColoredBox(
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.only(top: 24 * scale, bottom: 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  ServicesSectionTitle(
                    title: 'Beauty and Grooming',
                    scale: scale,
                  ),
                  SizedBox(height: ServicesBeautyData.titleToCards * scale),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: ServicesBeautyData.horizontalInset * scale,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        for (
                          int index = 0;
                          index < ServicesBeautyData.items.length;
                          index++
                        ) ...<Widget>[
                          if (index > 0)
                            SizedBox(width: ServicesBeautyData.cardGap * scale),
                          SizedBox(
                            width: cardWidth,
                            height: cardHeight,
                            child: ServicesBeautyCard(
                              item: ServicesBeautyData.items[index],
                              width: cardWidth,
                              height: cardHeight,
                              scale: scale,
                            ),
                          ),
                        ],
                      ],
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
