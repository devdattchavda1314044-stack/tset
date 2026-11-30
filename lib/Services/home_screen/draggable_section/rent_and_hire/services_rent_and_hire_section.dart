import 'package:flutter/material.dart';

import '../services_section_title.dart';
import 'services_rent_card.dart';
import 'services_rent_data.dart';

/// Rent & Hire row: four reference images with Flutter-rendered labels.
class ServicesRentAndHireSection extends StatelessWidget {
  const ServicesRentAndHireSection({super.key});

  /// Gap between the previous section's cards and this title in the reference.
  static const double topGap = 93;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : ServicesRentData.referenceWidth;
        final double scale = width / ServicesRentData.referenceWidth;
        final double cardWidth =
            (width -
                2 * ServicesRentData.horizontalInset * scale -
                (ServicesRentData.items.length - 1) *
                    ServicesRentData.cardGap *
                    scale) /
            ServicesRentData.items.length;
        final double cardHeight = ServicesRentData.cardHeight * scale;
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
                  ServicesSectionTitle(title: 'Rent & Hire', scale: scale),
                  SizedBox(height: 57 * scale),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: ServicesRentData.horizontalInset * scale,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        for (
                          int index = 0;
                          index < ServicesRentData.items.length;
                          index++
                        ) ...<Widget>[
                          if (index > 0)
                            SizedBox(width: ServicesRentData.cardGap * scale),
                          ServicesRentCard(
                            item: ServicesRentData.items[index],
                            width: cardWidth,
                            height: cardHeight,
                            scale: scale,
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
