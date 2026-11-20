import 'package:flutter/material.dart';

import 'advertisement_media_widget.dart';

/// Festive "Grand Diwali Sale" advertisement band that sits directly beneath
/// the Shop header.
///
/// Source of truth: Figma file `sub-part`, page `Page 1`, frame `2:2`
/// ("01 · Grand Diwali sale — editable").
///
/// The band is exported from the frame at x=0, y=0, w=400, h=68 and contains
/// all six header elements in their original arrangement:
/// - 2:6 scalloped arch top border (400x19 @ 0,0)
/// - 2:7 left arch and diya illustration (94x55 @ 0,19)
/// - 2:8 right arch and diya illustration (91x55 @ 309,19)
/// - 2:9 gold diamond divider (65x8 @ 166,44)
/// - 2:10 "GRAND DIWALI SALE" heading (212x36 @ 94,14)
/// - 2:11 "YOUR ESSENTIAL FESTIVE PICKS" subtitle (188x12 @ 106,54.2)
///
/// Nothing here rebuilds or restyles the design: the exported crop is shown
/// as one responsive image at its native 400:68 aspect ratio.
class AdvertisementSection extends StatelessWidget {
  const AdvertisementSection({
    super.key,
    this.type = AdvertisementMediaType.image,
    this.assetPath = defaultAssetPath,
    this.videoUrl,
    this.semanticLabel = 'Grand Diwali Sale advertisement',
  });

  /// 1x asset exported from Figma frame 2:2 (400x68 band).
  static const String defaultAssetPath =
      'assets/shop/festive/advertisement/grand_diwali_advertisement.png';

  final AdvertisementMediaType type;
  final String assetPath;
  final String? videoUrl;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return AdvertisementMediaWidget(
      type: type,
      assetPath: assetPath,
      videoUrl: videoUrl,
      semanticLabel: semanticLabel,
      fit: BoxFit.cover,
      alignment: Alignment.center,
    );
  }
}
